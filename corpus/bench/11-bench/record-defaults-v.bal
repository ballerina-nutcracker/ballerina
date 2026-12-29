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


type Options0 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended0 record {|
    *Options0;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err0 distinct error;

type SubErr0 distinct Err0;

type Shape0 distinct object {
    function area() returns int;
};

class Square0 {
    *Shape0;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure0(*Options0 opts) returns int => opts.retries;

function extend0(int base, *Extended0 opts) returns int => base + opts.total;

function fail0(boolean b) returns int|Err0 {
    if b {
        return error SubErr0("x");
    }
    return 1;
}

function run0() returns int {
    Options0 o = {};
    Extended0 e = {retries: 4};
    Shape0 s = new Square0();
    int|Err0 r = fail0(true);
    int k = r is SubErr0 ? 1 : 0;
    return configure0(retries = 5) + configure0(name = "x") + o.retries + extend0(1, total = 2)
        + e.retries + s.area() + k;
}

type Options1 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended1 record {|
    *Options1;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err1 distinct error;

type SubErr1 distinct Err1;

type Shape1 distinct object {
    function area() returns int;
};

class Square1 {
    *Shape1;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure1(*Options1 opts) returns int => opts.retries;

function extend1(int base, *Extended1 opts) returns int => base + opts.total;

function fail1(boolean b) returns int|Err1 {
    if b {
        return error SubErr1("x");
    }
    return 1;
}

function run1() returns int {
    Options1 o = {};
    Extended1 e = {retries: 4};
    Shape1 s = new Square1();
    int|Err1 r = fail1(true);
    int k = r is SubErr1 ? 1 : 0;
    return configure1(retries = 5) + configure1(name = "x") + o.retries + extend1(1, total = 2)
        + e.retries + s.area() + k;
}

type Options2 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended2 record {|
    *Options2;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err2 distinct error;

type SubErr2 distinct Err2;

type Shape2 distinct object {
    function area() returns int;
};

class Square2 {
    *Shape2;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure2(*Options2 opts) returns int => opts.retries;

function extend2(int base, *Extended2 opts) returns int => base + opts.total;

function fail2(boolean b) returns int|Err2 {
    if b {
        return error SubErr2("x");
    }
    return 1;
}

function run2() returns int {
    Options2 o = {};
    Extended2 e = {retries: 4};
    Shape2 s = new Square2();
    int|Err2 r = fail2(true);
    int k = r is SubErr2 ? 1 : 0;
    return configure2(retries = 5) + configure2(name = "x") + o.retries + extend2(1, total = 2)
        + e.retries + s.area() + k;
}

type Options3 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended3 record {|
    *Options3;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err3 distinct error;

type SubErr3 distinct Err3;

type Shape3 distinct object {
    function area() returns int;
};

class Square3 {
    *Shape3;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure3(*Options3 opts) returns int => opts.retries;

function extend3(int base, *Extended3 opts) returns int => base + opts.total;

function fail3(boolean b) returns int|Err3 {
    if b {
        return error SubErr3("x");
    }
    return 1;
}

function run3() returns int {
    Options3 o = {};
    Extended3 e = {retries: 4};
    Shape3 s = new Square3();
    int|Err3 r = fail3(true);
    int k = r is SubErr3 ? 1 : 0;
    return configure3(retries = 5) + configure3(name = "x") + o.retries + extend3(1, total = 2)
        + e.retries + s.area() + k;
}

type Options4 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended4 record {|
    *Options4;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err4 distinct error;

type SubErr4 distinct Err4;

type Shape4 distinct object {
    function area() returns int;
};

class Square4 {
    *Shape4;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure4(*Options4 opts) returns int => opts.retries;

function extend4(int base, *Extended4 opts) returns int => base + opts.total;

function fail4(boolean b) returns int|Err4 {
    if b {
        return error SubErr4("x");
    }
    return 1;
}

function run4() returns int {
    Options4 o = {};
    Extended4 e = {retries: 4};
    Shape4 s = new Square4();
    int|Err4 r = fail4(true);
    int k = r is SubErr4 ? 1 : 0;
    return configure4(retries = 5) + configure4(name = "x") + o.retries + extend4(1, total = 2)
        + e.retries + s.area() + k;
}

type Options5 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended5 record {|
    *Options5;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err5 distinct error;

type SubErr5 distinct Err5;

type Shape5 distinct object {
    function area() returns int;
};

class Square5 {
    *Shape5;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure5(*Options5 opts) returns int => opts.retries;

function extend5(int base, *Extended5 opts) returns int => base + opts.total;

function fail5(boolean b) returns int|Err5 {
    if b {
        return error SubErr5("x");
    }
    return 1;
}

function run5() returns int {
    Options5 o = {};
    Extended5 e = {retries: 4};
    Shape5 s = new Square5();
    int|Err5 r = fail5(true);
    int k = r is SubErr5 ? 1 : 0;
    return configure5(retries = 5) + configure5(name = "x") + o.retries + extend5(1, total = 2)
        + e.retries + s.area() + k;
}

type Options6 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended6 record {|
    *Options6;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err6 distinct error;

type SubErr6 distinct Err6;

type Shape6 distinct object {
    function area() returns int;
};

class Square6 {
    *Shape6;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure6(*Options6 opts) returns int => opts.retries;

function extend6(int base, *Extended6 opts) returns int => base + opts.total;

function fail6(boolean b) returns int|Err6 {
    if b {
        return error SubErr6("x");
    }
    return 1;
}

function run6() returns int {
    Options6 o = {};
    Extended6 e = {retries: 4};
    Shape6 s = new Square6();
    int|Err6 r = fail6(true);
    int k = r is SubErr6 ? 1 : 0;
    return configure6(retries = 5) + configure6(name = "x") + o.retries + extend6(1, total = 2)
        + e.retries + s.area() + k;
}

type Options7 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended7 record {|
    *Options7;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err7 distinct error;

type SubErr7 distinct Err7;

type Shape7 distinct object {
    function area() returns int;
};

class Square7 {
    *Shape7;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure7(*Options7 opts) returns int => opts.retries;

function extend7(int base, *Extended7 opts) returns int => base + opts.total;

function fail7(boolean b) returns int|Err7 {
    if b {
        return error SubErr7("x");
    }
    return 1;
}

function run7() returns int {
    Options7 o = {};
    Extended7 e = {retries: 4};
    Shape7 s = new Square7();
    int|Err7 r = fail7(true);
    int k = r is SubErr7 ? 1 : 0;
    return configure7(retries = 5) + configure7(name = "x") + o.retries + extend7(1, total = 2)
        + e.retries + s.area() + k;
}

type Options8 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended8 record {|
    *Options8;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err8 distinct error;

type SubErr8 distinct Err8;

type Shape8 distinct object {
    function area() returns int;
};

class Square8 {
    *Shape8;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure8(*Options8 opts) returns int => opts.retries;

function extend8(int base, *Extended8 opts) returns int => base + opts.total;

function fail8(boolean b) returns int|Err8 {
    if b {
        return error SubErr8("x");
    }
    return 1;
}

function run8() returns int {
    Options8 o = {};
    Extended8 e = {retries: 4};
    Shape8 s = new Square8();
    int|Err8 r = fail8(true);
    int k = r is SubErr8 ? 1 : 0;
    return configure8(retries = 5) + configure8(name = "x") + o.retries + extend8(1, total = 2)
        + e.retries + s.area() + k;
}

type Options9 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended9 record {|
    *Options9;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err9 distinct error;

type SubErr9 distinct Err9;

type Shape9 distinct object {
    function area() returns int;
};

class Square9 {
    *Shape9;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure9(*Options9 opts) returns int => opts.retries;

function extend9(int base, *Extended9 opts) returns int => base + opts.total;

function fail9(boolean b) returns int|Err9 {
    if b {
        return error SubErr9("x");
    }
    return 1;
}

function run9() returns int {
    Options9 o = {};
    Extended9 e = {retries: 4};
    Shape9 s = new Square9();
    int|Err9 r = fail9(true);
    int k = r is SubErr9 ? 1 : 0;
    return configure9(retries = 5) + configure9(name = "x") + o.retries + extend9(1, total = 2)
        + e.retries + s.area() + k;
}

type Options10 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended10 record {|
    *Options10;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err10 distinct error;

type SubErr10 distinct Err10;

type Shape10 distinct object {
    function area() returns int;
};

class Square10 {
    *Shape10;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure10(*Options10 opts) returns int => opts.retries;

function extend10(int base, *Extended10 opts) returns int => base + opts.total;

function fail10(boolean b) returns int|Err10 {
    if b {
        return error SubErr10("x");
    }
    return 1;
}

function run10() returns int {
    Options10 o = {};
    Extended10 e = {retries: 4};
    Shape10 s = new Square10();
    int|Err10 r = fail10(true);
    int k = r is SubErr10 ? 1 : 0;
    return configure10(retries = 5) + configure10(name = "x") + o.retries + extend10(1, total = 2)
        + e.retries + s.area() + k;
}

type Options11 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended11 record {|
    *Options11;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err11 distinct error;

type SubErr11 distinct Err11;

type Shape11 distinct object {
    function area() returns int;
};

class Square11 {
    *Shape11;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure11(*Options11 opts) returns int => opts.retries;

function extend11(int base, *Extended11 opts) returns int => base + opts.total;

function fail11(boolean b) returns int|Err11 {
    if b {
        return error SubErr11("x");
    }
    return 1;
}

function run11() returns int {
    Options11 o = {};
    Extended11 e = {retries: 4};
    Shape11 s = new Square11();
    int|Err11 r = fail11(true);
    int k = r is SubErr11 ? 1 : 0;
    return configure11(retries = 5) + configure11(name = "x") + o.retries + extend11(1, total = 2)
        + e.retries + s.area() + k;
}

type Options12 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended12 record {|
    *Options12;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err12 distinct error;

type SubErr12 distinct Err12;

type Shape12 distinct object {
    function area() returns int;
};

class Square12 {
    *Shape12;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure12(*Options12 opts) returns int => opts.retries;

function extend12(int base, *Extended12 opts) returns int => base + opts.total;

function fail12(boolean b) returns int|Err12 {
    if b {
        return error SubErr12("x");
    }
    return 1;
}

function run12() returns int {
    Options12 o = {};
    Extended12 e = {retries: 4};
    Shape12 s = new Square12();
    int|Err12 r = fail12(true);
    int k = r is SubErr12 ? 1 : 0;
    return configure12(retries = 5) + configure12(name = "x") + o.retries + extend12(1, total = 2)
        + e.retries + s.area() + k;
}

type Options13 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended13 record {|
    *Options13;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err13 distinct error;

type SubErr13 distinct Err13;

type Shape13 distinct object {
    function area() returns int;
};

class Square13 {
    *Shape13;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure13(*Options13 opts) returns int => opts.retries;

function extend13(int base, *Extended13 opts) returns int => base + opts.total;

function fail13(boolean b) returns int|Err13 {
    if b {
        return error SubErr13("x");
    }
    return 1;
}

function run13() returns int {
    Options13 o = {};
    Extended13 e = {retries: 4};
    Shape13 s = new Square13();
    int|Err13 r = fail13(true);
    int k = r is SubErr13 ? 1 : 0;
    return configure13(retries = 5) + configure13(name = "x") + o.retries + extend13(1, total = 2)
        + e.retries + s.area() + k;
}

type Options14 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended14 record {|
    *Options14;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err14 distinct error;

type SubErr14 distinct Err14;

type Shape14 distinct object {
    function area() returns int;
};

class Square14 {
    *Shape14;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure14(*Options14 opts) returns int => opts.retries;

function extend14(int base, *Extended14 opts) returns int => base + opts.total;

function fail14(boolean b) returns int|Err14 {
    if b {
        return error SubErr14("x");
    }
    return 1;
}

function run14() returns int {
    Options14 o = {};
    Extended14 e = {retries: 4};
    Shape14 s = new Square14();
    int|Err14 r = fail14(true);
    int k = r is SubErr14 ? 1 : 0;
    return configure14(retries = 5) + configure14(name = "x") + o.retries + extend14(1, total = 2)
        + e.retries + s.area() + k;
}

type Options15 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended15 record {|
    *Options15;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err15 distinct error;

type SubErr15 distinct Err15;

type Shape15 distinct object {
    function area() returns int;
};

class Square15 {
    *Shape15;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure15(*Options15 opts) returns int => opts.retries;

function extend15(int base, *Extended15 opts) returns int => base + opts.total;

function fail15(boolean b) returns int|Err15 {
    if b {
        return error SubErr15("x");
    }
    return 1;
}

function run15() returns int {
    Options15 o = {};
    Extended15 e = {retries: 4};
    Shape15 s = new Square15();
    int|Err15 r = fail15(true);
    int k = r is SubErr15 ? 1 : 0;
    return configure15(retries = 5) + configure15(name = "x") + o.retries + extend15(1, total = 2)
        + e.retries + s.area() + k;
}

type Options16 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended16 record {|
    *Options16;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err16 distinct error;

type SubErr16 distinct Err16;

type Shape16 distinct object {
    function area() returns int;
};

class Square16 {
    *Shape16;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure16(*Options16 opts) returns int => opts.retries;

function extend16(int base, *Extended16 opts) returns int => base + opts.total;

function fail16(boolean b) returns int|Err16 {
    if b {
        return error SubErr16("x");
    }
    return 1;
}

function run16() returns int {
    Options16 o = {};
    Extended16 e = {retries: 4};
    Shape16 s = new Square16();
    int|Err16 r = fail16(true);
    int k = r is SubErr16 ? 1 : 0;
    return configure16(retries = 5) + configure16(name = "x") + o.retries + extend16(1, total = 2)
        + e.retries + s.area() + k;
}

type Options17 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended17 record {|
    *Options17;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err17 distinct error;

type SubErr17 distinct Err17;

type Shape17 distinct object {
    function area() returns int;
};

class Square17 {
    *Shape17;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure17(*Options17 opts) returns int => opts.retries;

function extend17(int base, *Extended17 opts) returns int => base + opts.total;

function fail17(boolean b) returns int|Err17 {
    if b {
        return error SubErr17("x");
    }
    return 1;
}

function run17() returns int {
    Options17 o = {};
    Extended17 e = {retries: 4};
    Shape17 s = new Square17();
    int|Err17 r = fail17(true);
    int k = r is SubErr17 ? 1 : 0;
    return configure17(retries = 5) + configure17(name = "x") + o.retries + extend17(1, total = 2)
        + e.retries + s.area() + k;
}

type Options18 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended18 record {|
    *Options18;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err18 distinct error;

type SubErr18 distinct Err18;

type Shape18 distinct object {
    function area() returns int;
};

class Square18 {
    *Shape18;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure18(*Options18 opts) returns int => opts.retries;

function extend18(int base, *Extended18 opts) returns int => base + opts.total;

function fail18(boolean b) returns int|Err18 {
    if b {
        return error SubErr18("x");
    }
    return 1;
}

function run18() returns int {
    Options18 o = {};
    Extended18 e = {retries: 4};
    Shape18 s = new Square18();
    int|Err18 r = fail18(true);
    int k = r is SubErr18 ? 1 : 0;
    return configure18(retries = 5) + configure18(name = "x") + o.retries + extend18(1, total = 2)
        + e.retries + s.area() + k;
}

type Options19 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended19 record {|
    *Options19;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err19 distinct error;

type SubErr19 distinct Err19;

type Shape19 distinct object {
    function area() returns int;
};

class Square19 {
    *Shape19;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure19(*Options19 opts) returns int => opts.retries;

function extend19(int base, *Extended19 opts) returns int => base + opts.total;

function fail19(boolean b) returns int|Err19 {
    if b {
        return error SubErr19("x");
    }
    return 1;
}

function run19() returns int {
    Options19 o = {};
    Extended19 e = {retries: 4};
    Shape19 s = new Square19();
    int|Err19 r = fail19(true);
    int k = r is SubErr19 ? 1 : 0;
    return configure19(retries = 5) + configure19(name = "x") + o.retries + extend19(1, total = 2)
        + e.retries + s.area() + k;
}

type Options20 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended20 record {|
    *Options20;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err20 distinct error;

type SubErr20 distinct Err20;

type Shape20 distinct object {
    function area() returns int;
};

class Square20 {
    *Shape20;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure20(*Options20 opts) returns int => opts.retries;

function extend20(int base, *Extended20 opts) returns int => base + opts.total;

function fail20(boolean b) returns int|Err20 {
    if b {
        return error SubErr20("x");
    }
    return 1;
}

function run20() returns int {
    Options20 o = {};
    Extended20 e = {retries: 4};
    Shape20 s = new Square20();
    int|Err20 r = fail20(true);
    int k = r is SubErr20 ? 1 : 0;
    return configure20(retries = 5) + configure20(name = "x") + o.retries + extend20(1, total = 2)
        + e.retries + s.area() + k;
}

type Options21 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended21 record {|
    *Options21;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err21 distinct error;

type SubErr21 distinct Err21;

type Shape21 distinct object {
    function area() returns int;
};

class Square21 {
    *Shape21;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure21(*Options21 opts) returns int => opts.retries;

function extend21(int base, *Extended21 opts) returns int => base + opts.total;

function fail21(boolean b) returns int|Err21 {
    if b {
        return error SubErr21("x");
    }
    return 1;
}

function run21() returns int {
    Options21 o = {};
    Extended21 e = {retries: 4};
    Shape21 s = new Square21();
    int|Err21 r = fail21(true);
    int k = r is SubErr21 ? 1 : 0;
    return configure21(retries = 5) + configure21(name = "x") + o.retries + extend21(1, total = 2)
        + e.retries + s.area() + k;
}

type Options22 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended22 record {|
    *Options22;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err22 distinct error;

type SubErr22 distinct Err22;

type Shape22 distinct object {
    function area() returns int;
};

class Square22 {
    *Shape22;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure22(*Options22 opts) returns int => opts.retries;

function extend22(int base, *Extended22 opts) returns int => base + opts.total;

function fail22(boolean b) returns int|Err22 {
    if b {
        return error SubErr22("x");
    }
    return 1;
}

function run22() returns int {
    Options22 o = {};
    Extended22 e = {retries: 4};
    Shape22 s = new Square22();
    int|Err22 r = fail22(true);
    int k = r is SubErr22 ? 1 : 0;
    return configure22(retries = 5) + configure22(name = "x") + o.retries + extend22(1, total = 2)
        + e.retries + s.area() + k;
}

type Options23 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended23 record {|
    *Options23;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err23 distinct error;

type SubErr23 distinct Err23;

type Shape23 distinct object {
    function area() returns int;
};

class Square23 {
    *Shape23;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure23(*Options23 opts) returns int => opts.retries;

function extend23(int base, *Extended23 opts) returns int => base + opts.total;

function fail23(boolean b) returns int|Err23 {
    if b {
        return error SubErr23("x");
    }
    return 1;
}

function run23() returns int {
    Options23 o = {};
    Extended23 e = {retries: 4};
    Shape23 s = new Square23();
    int|Err23 r = fail23(true);
    int k = r is SubErr23 ? 1 : 0;
    return configure23(retries = 5) + configure23(name = "x") + o.retries + extend23(1, total = 2)
        + e.retries + s.area() + k;
}

type Options24 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended24 record {|
    *Options24;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err24 distinct error;

type SubErr24 distinct Err24;

type Shape24 distinct object {
    function area() returns int;
};

class Square24 {
    *Shape24;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure24(*Options24 opts) returns int => opts.retries;

function extend24(int base, *Extended24 opts) returns int => base + opts.total;

function fail24(boolean b) returns int|Err24 {
    if b {
        return error SubErr24("x");
    }
    return 1;
}

function run24() returns int {
    Options24 o = {};
    Extended24 e = {retries: 4};
    Shape24 s = new Square24();
    int|Err24 r = fail24(true);
    int k = r is SubErr24 ? 1 : 0;
    return configure24(retries = 5) + configure24(name = "x") + o.retries + extend24(1, total = 2)
        + e.retries + s.area() + k;
}

type Options25 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended25 record {|
    *Options25;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err25 distinct error;

type SubErr25 distinct Err25;

type Shape25 distinct object {
    function area() returns int;
};

class Square25 {
    *Shape25;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure25(*Options25 opts) returns int => opts.retries;

function extend25(int base, *Extended25 opts) returns int => base + opts.total;

function fail25(boolean b) returns int|Err25 {
    if b {
        return error SubErr25("x");
    }
    return 1;
}

function run25() returns int {
    Options25 o = {};
    Extended25 e = {retries: 4};
    Shape25 s = new Square25();
    int|Err25 r = fail25(true);
    int k = r is SubErr25 ? 1 : 0;
    return configure25(retries = 5) + configure25(name = "x") + o.retries + extend25(1, total = 2)
        + e.retries + s.area() + k;
}

type Options26 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended26 record {|
    *Options26;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err26 distinct error;

type SubErr26 distinct Err26;

type Shape26 distinct object {
    function area() returns int;
};

class Square26 {
    *Shape26;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure26(*Options26 opts) returns int => opts.retries;

function extend26(int base, *Extended26 opts) returns int => base + opts.total;

function fail26(boolean b) returns int|Err26 {
    if b {
        return error SubErr26("x");
    }
    return 1;
}

function run26() returns int {
    Options26 o = {};
    Extended26 e = {retries: 4};
    Shape26 s = new Square26();
    int|Err26 r = fail26(true);
    int k = r is SubErr26 ? 1 : 0;
    return configure26(retries = 5) + configure26(name = "x") + o.retries + extend26(1, total = 2)
        + e.retries + s.area() + k;
}

type Options27 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended27 record {|
    *Options27;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err27 distinct error;

type SubErr27 distinct Err27;

type Shape27 distinct object {
    function area() returns int;
};

class Square27 {
    *Shape27;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure27(*Options27 opts) returns int => opts.retries;

function extend27(int base, *Extended27 opts) returns int => base + opts.total;

function fail27(boolean b) returns int|Err27 {
    if b {
        return error SubErr27("x");
    }
    return 1;
}

function run27() returns int {
    Options27 o = {};
    Extended27 e = {retries: 4};
    Shape27 s = new Square27();
    int|Err27 r = fail27(true);
    int k = r is SubErr27 ? 1 : 0;
    return configure27(retries = 5) + configure27(name = "x") + o.retries + extend27(1, total = 2)
        + e.retries + s.area() + k;
}

type Options28 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended28 record {|
    *Options28;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err28 distinct error;

type SubErr28 distinct Err28;

type Shape28 distinct object {
    function area() returns int;
};

class Square28 {
    *Shape28;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure28(*Options28 opts) returns int => opts.retries;

function extend28(int base, *Extended28 opts) returns int => base + opts.total;

function fail28(boolean b) returns int|Err28 {
    if b {
        return error SubErr28("x");
    }
    return 1;
}

function run28() returns int {
    Options28 o = {};
    Extended28 e = {retries: 4};
    Shape28 s = new Square28();
    int|Err28 r = fail28(true);
    int k = r is SubErr28 ? 1 : 0;
    return configure28(retries = 5) + configure28(name = "x") + o.retries + extend28(1, total = 2)
        + e.retries + s.area() + k;
}

type Options29 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended29 record {|
    *Options29;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err29 distinct error;

type SubErr29 distinct Err29;

type Shape29 distinct object {
    function area() returns int;
};

class Square29 {
    *Shape29;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure29(*Options29 opts) returns int => opts.retries;

function extend29(int base, *Extended29 opts) returns int => base + opts.total;

function fail29(boolean b) returns int|Err29 {
    if b {
        return error SubErr29("x");
    }
    return 1;
}

function run29() returns int {
    Options29 o = {};
    Extended29 e = {retries: 4};
    Shape29 s = new Square29();
    int|Err29 r = fail29(true);
    int k = r is SubErr29 ? 1 : 0;
    return configure29(retries = 5) + configure29(name = "x") + o.retries + extend29(1, total = 2)
        + e.retries + s.area() + k;
}

type Options30 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended30 record {|
    *Options30;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err30 distinct error;

type SubErr30 distinct Err30;

type Shape30 distinct object {
    function area() returns int;
};

class Square30 {
    *Shape30;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure30(*Options30 opts) returns int => opts.retries;

function extend30(int base, *Extended30 opts) returns int => base + opts.total;

function fail30(boolean b) returns int|Err30 {
    if b {
        return error SubErr30("x");
    }
    return 1;
}

function run30() returns int {
    Options30 o = {};
    Extended30 e = {retries: 4};
    Shape30 s = new Square30();
    int|Err30 r = fail30(true);
    int k = r is SubErr30 ? 1 : 0;
    return configure30(retries = 5) + configure30(name = "x") + o.retries + extend30(1, total = 2)
        + e.retries + s.area() + k;
}

type Options31 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended31 record {|
    *Options31;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err31 distinct error;

type SubErr31 distinct Err31;

type Shape31 distinct object {
    function area() returns int;
};

class Square31 {
    *Shape31;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure31(*Options31 opts) returns int => opts.retries;

function extend31(int base, *Extended31 opts) returns int => base + opts.total;

function fail31(boolean b) returns int|Err31 {
    if b {
        return error SubErr31("x");
    }
    return 1;
}

function run31() returns int {
    Options31 o = {};
    Extended31 e = {retries: 4};
    Shape31 s = new Square31();
    int|Err31 r = fail31(true);
    int k = r is SubErr31 ? 1 : 0;
    return configure31(retries = 5) + configure31(name = "x") + o.retries + extend31(1, total = 2)
        + e.retries + s.area() + k;
}

type Options32 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended32 record {|
    *Options32;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err32 distinct error;

type SubErr32 distinct Err32;

type Shape32 distinct object {
    function area() returns int;
};

class Square32 {
    *Shape32;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure32(*Options32 opts) returns int => opts.retries;

function extend32(int base, *Extended32 opts) returns int => base + opts.total;

function fail32(boolean b) returns int|Err32 {
    if b {
        return error SubErr32("x");
    }
    return 1;
}

function run32() returns int {
    Options32 o = {};
    Extended32 e = {retries: 4};
    Shape32 s = new Square32();
    int|Err32 r = fail32(true);
    int k = r is SubErr32 ? 1 : 0;
    return configure32(retries = 5) + configure32(name = "x") + o.retries + extend32(1, total = 2)
        + e.retries + s.area() + k;
}

type Options33 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended33 record {|
    *Options33;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err33 distinct error;

type SubErr33 distinct Err33;

type Shape33 distinct object {
    function area() returns int;
};

class Square33 {
    *Shape33;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure33(*Options33 opts) returns int => opts.retries;

function extend33(int base, *Extended33 opts) returns int => base + opts.total;

function fail33(boolean b) returns int|Err33 {
    if b {
        return error SubErr33("x");
    }
    return 1;
}

function run33() returns int {
    Options33 o = {};
    Extended33 e = {retries: 4};
    Shape33 s = new Square33();
    int|Err33 r = fail33(true);
    int k = r is SubErr33 ? 1 : 0;
    return configure33(retries = 5) + configure33(name = "x") + o.retries + extend33(1, total = 2)
        + e.retries + s.area() + k;
}

type Options34 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended34 record {|
    *Options34;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err34 distinct error;

type SubErr34 distinct Err34;

type Shape34 distinct object {
    function area() returns int;
};

class Square34 {
    *Shape34;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure34(*Options34 opts) returns int => opts.retries;

function extend34(int base, *Extended34 opts) returns int => base + opts.total;

function fail34(boolean b) returns int|Err34 {
    if b {
        return error SubErr34("x");
    }
    return 1;
}

function run34() returns int {
    Options34 o = {};
    Extended34 e = {retries: 4};
    Shape34 s = new Square34();
    int|Err34 r = fail34(true);
    int k = r is SubErr34 ? 1 : 0;
    return configure34(retries = 5) + configure34(name = "x") + o.retries + extend34(1, total = 2)
        + e.retries + s.area() + k;
}

type Options35 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended35 record {|
    *Options35;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err35 distinct error;

type SubErr35 distinct Err35;

type Shape35 distinct object {
    function area() returns int;
};

class Square35 {
    *Shape35;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure35(*Options35 opts) returns int => opts.retries;

function extend35(int base, *Extended35 opts) returns int => base + opts.total;

function fail35(boolean b) returns int|Err35 {
    if b {
        return error SubErr35("x");
    }
    return 1;
}

function run35() returns int {
    Options35 o = {};
    Extended35 e = {retries: 4};
    Shape35 s = new Square35();
    int|Err35 r = fail35(true);
    int k = r is SubErr35 ? 1 : 0;
    return configure35(retries = 5) + configure35(name = "x") + o.retries + extend35(1, total = 2)
        + e.retries + s.area() + k;
}

type Options36 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended36 record {|
    *Options36;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err36 distinct error;

type SubErr36 distinct Err36;

type Shape36 distinct object {
    function area() returns int;
};

class Square36 {
    *Shape36;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure36(*Options36 opts) returns int => opts.retries;

function extend36(int base, *Extended36 opts) returns int => base + opts.total;

function fail36(boolean b) returns int|Err36 {
    if b {
        return error SubErr36("x");
    }
    return 1;
}

function run36() returns int {
    Options36 o = {};
    Extended36 e = {retries: 4};
    Shape36 s = new Square36();
    int|Err36 r = fail36(true);
    int k = r is SubErr36 ? 1 : 0;
    return configure36(retries = 5) + configure36(name = "x") + o.retries + extend36(1, total = 2)
        + e.retries + s.area() + k;
}

type Options37 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended37 record {|
    *Options37;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err37 distinct error;

type SubErr37 distinct Err37;

type Shape37 distinct object {
    function area() returns int;
};

class Square37 {
    *Shape37;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure37(*Options37 opts) returns int => opts.retries;

function extend37(int base, *Extended37 opts) returns int => base + opts.total;

function fail37(boolean b) returns int|Err37 {
    if b {
        return error SubErr37("x");
    }
    return 1;
}

function run37() returns int {
    Options37 o = {};
    Extended37 e = {retries: 4};
    Shape37 s = new Square37();
    int|Err37 r = fail37(true);
    int k = r is SubErr37 ? 1 : 0;
    return configure37(retries = 5) + configure37(name = "x") + o.retries + extend37(1, total = 2)
        + e.retries + s.area() + k;
}

type Options38 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended38 record {|
    *Options38;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err38 distinct error;

type SubErr38 distinct Err38;

type Shape38 distinct object {
    function area() returns int;
};

class Square38 {
    *Shape38;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure38(*Options38 opts) returns int => opts.retries;

function extend38(int base, *Extended38 opts) returns int => base + opts.total;

function fail38(boolean b) returns int|Err38 {
    if b {
        return error SubErr38("x");
    }
    return 1;
}

function run38() returns int {
    Options38 o = {};
    Extended38 e = {retries: 4};
    Shape38 s = new Square38();
    int|Err38 r = fail38(true);
    int k = r is SubErr38 ? 1 : 0;
    return configure38(retries = 5) + configure38(name = "x") + o.retries + extend38(1, total = 2)
        + e.retries + s.area() + k;
}

type Options39 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended39 record {|
    *Options39;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err39 distinct error;

type SubErr39 distinct Err39;

type Shape39 distinct object {
    function area() returns int;
};

class Square39 {
    *Shape39;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure39(*Options39 opts) returns int => opts.retries;

function extend39(int base, *Extended39 opts) returns int => base + opts.total;

function fail39(boolean b) returns int|Err39 {
    if b {
        return error SubErr39("x");
    }
    return 1;
}

function run39() returns int {
    Options39 o = {};
    Extended39 e = {retries: 4};
    Shape39 s = new Square39();
    int|Err39 r = fail39(true);
    int k = r is SubErr39 ? 1 : 0;
    return configure39(retries = 5) + configure39(name = "x") + o.retries + extend39(1, total = 2)
        + e.retries + s.area() + k;
}

type Options40 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended40 record {|
    *Options40;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err40 distinct error;

type SubErr40 distinct Err40;

type Shape40 distinct object {
    function area() returns int;
};

class Square40 {
    *Shape40;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure40(*Options40 opts) returns int => opts.retries;

function extend40(int base, *Extended40 opts) returns int => base + opts.total;

function fail40(boolean b) returns int|Err40 {
    if b {
        return error SubErr40("x");
    }
    return 1;
}

function run40() returns int {
    Options40 o = {};
    Extended40 e = {retries: 4};
    Shape40 s = new Square40();
    int|Err40 r = fail40(true);
    int k = r is SubErr40 ? 1 : 0;
    return configure40(retries = 5) + configure40(name = "x") + o.retries + extend40(1, total = 2)
        + e.retries + s.area() + k;
}

type Options41 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended41 record {|
    *Options41;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err41 distinct error;

type SubErr41 distinct Err41;

type Shape41 distinct object {
    function area() returns int;
};

class Square41 {
    *Shape41;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure41(*Options41 opts) returns int => opts.retries;

function extend41(int base, *Extended41 opts) returns int => base + opts.total;

function fail41(boolean b) returns int|Err41 {
    if b {
        return error SubErr41("x");
    }
    return 1;
}

function run41() returns int {
    Options41 o = {};
    Extended41 e = {retries: 4};
    Shape41 s = new Square41();
    int|Err41 r = fail41(true);
    int k = r is SubErr41 ? 1 : 0;
    return configure41(retries = 5) + configure41(name = "x") + o.retries + extend41(1, total = 2)
        + e.retries + s.area() + k;
}

type Options42 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended42 record {|
    *Options42;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err42 distinct error;

type SubErr42 distinct Err42;

type Shape42 distinct object {
    function area() returns int;
};

class Square42 {
    *Shape42;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure42(*Options42 opts) returns int => opts.retries;

function extend42(int base, *Extended42 opts) returns int => base + opts.total;

function fail42(boolean b) returns int|Err42 {
    if b {
        return error SubErr42("x");
    }
    return 1;
}

function run42() returns int {
    Options42 o = {};
    Extended42 e = {retries: 4};
    Shape42 s = new Square42();
    int|Err42 r = fail42(true);
    int k = r is SubErr42 ? 1 : 0;
    return configure42(retries = 5) + configure42(name = "x") + o.retries + extend42(1, total = 2)
        + e.retries + s.area() + k;
}

type Options43 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended43 record {|
    *Options43;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err43 distinct error;

type SubErr43 distinct Err43;

type Shape43 distinct object {
    function area() returns int;
};

class Square43 {
    *Shape43;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure43(*Options43 opts) returns int => opts.retries;

function extend43(int base, *Extended43 opts) returns int => base + opts.total;

function fail43(boolean b) returns int|Err43 {
    if b {
        return error SubErr43("x");
    }
    return 1;
}

function run43() returns int {
    Options43 o = {};
    Extended43 e = {retries: 4};
    Shape43 s = new Square43();
    int|Err43 r = fail43(true);
    int k = r is SubErr43 ? 1 : 0;
    return configure43(retries = 5) + configure43(name = "x") + o.retries + extend43(1, total = 2)
        + e.retries + s.area() + k;
}

type Options44 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended44 record {|
    *Options44;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err44 distinct error;

type SubErr44 distinct Err44;

type Shape44 distinct object {
    function area() returns int;
};

class Square44 {
    *Shape44;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure44(*Options44 opts) returns int => opts.retries;

function extend44(int base, *Extended44 opts) returns int => base + opts.total;

function fail44(boolean b) returns int|Err44 {
    if b {
        return error SubErr44("x");
    }
    return 1;
}

function run44() returns int {
    Options44 o = {};
    Extended44 e = {retries: 4};
    Shape44 s = new Square44();
    int|Err44 r = fail44(true);
    int k = r is SubErr44 ? 1 : 0;
    return configure44(retries = 5) + configure44(name = "x") + o.retries + extend44(1, total = 2)
        + e.retries + s.area() + k;
}

type Options45 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended45 record {|
    *Options45;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err45 distinct error;

type SubErr45 distinct Err45;

type Shape45 distinct object {
    function area() returns int;
};

class Square45 {
    *Shape45;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure45(*Options45 opts) returns int => opts.retries;

function extend45(int base, *Extended45 opts) returns int => base + opts.total;

function fail45(boolean b) returns int|Err45 {
    if b {
        return error SubErr45("x");
    }
    return 1;
}

function run45() returns int {
    Options45 o = {};
    Extended45 e = {retries: 4};
    Shape45 s = new Square45();
    int|Err45 r = fail45(true);
    int k = r is SubErr45 ? 1 : 0;
    return configure45(retries = 5) + configure45(name = "x") + o.retries + extend45(1, total = 2)
        + e.retries + s.area() + k;
}

type Options46 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended46 record {|
    *Options46;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err46 distinct error;

type SubErr46 distinct Err46;

type Shape46 distinct object {
    function area() returns int;
};

class Square46 {
    *Shape46;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure46(*Options46 opts) returns int => opts.retries;

function extend46(int base, *Extended46 opts) returns int => base + opts.total;

function fail46(boolean b) returns int|Err46 {
    if b {
        return error SubErr46("x");
    }
    return 1;
}

function run46() returns int {
    Options46 o = {};
    Extended46 e = {retries: 4};
    Shape46 s = new Square46();
    int|Err46 r = fail46(true);
    int k = r is SubErr46 ? 1 : 0;
    return configure46(retries = 5) + configure46(name = "x") + o.retries + extend46(1, total = 2)
        + e.retries + s.area() + k;
}

type Options47 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended47 record {|
    *Options47;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err47 distinct error;

type SubErr47 distinct Err47;

type Shape47 distinct object {
    function area() returns int;
};

class Square47 {
    *Shape47;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure47(*Options47 opts) returns int => opts.retries;

function extend47(int base, *Extended47 opts) returns int => base + opts.total;

function fail47(boolean b) returns int|Err47 {
    if b {
        return error SubErr47("x");
    }
    return 1;
}

function run47() returns int {
    Options47 o = {};
    Extended47 e = {retries: 4};
    Shape47 s = new Square47();
    int|Err47 r = fail47(true);
    int k = r is SubErr47 ? 1 : 0;
    return configure47(retries = 5) + configure47(name = "x") + o.retries + extend47(1, total = 2)
        + e.retries + s.area() + k;
}

type Options48 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended48 record {|
    *Options48;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err48 distinct error;

type SubErr48 distinct Err48;

type Shape48 distinct object {
    function area() returns int;
};

class Square48 {
    *Shape48;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure48(*Options48 opts) returns int => opts.retries;

function extend48(int base, *Extended48 opts) returns int => base + opts.total;

function fail48(boolean b) returns int|Err48 {
    if b {
        return error SubErr48("x");
    }
    return 1;
}

function run48() returns int {
    Options48 o = {};
    Extended48 e = {retries: 4};
    Shape48 s = new Square48();
    int|Err48 r = fail48(true);
    int k = r is SubErr48 ? 1 : 0;
    return configure48(retries = 5) + configure48(name = "x") + o.retries + extend48(1, total = 2)
        + e.retries + s.area() + k;
}

type Options49 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended49 record {|
    *Options49;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err49 distinct error;

type SubErr49 distinct Err49;

type Shape49 distinct object {
    function area() returns int;
};

class Square49 {
    *Shape49;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure49(*Options49 opts) returns int => opts.retries;

function extend49(int base, *Extended49 opts) returns int => base + opts.total;

function fail49(boolean b) returns int|Err49 {
    if b {
        return error SubErr49("x");
    }
    return 1;
}

function run49() returns int {
    Options49 o = {};
    Extended49 e = {retries: 4};
    Shape49 s = new Square49();
    int|Err49 r = fail49(true);
    int k = r is SubErr49 ? 1 : 0;
    return configure49(retries = 5) + configure49(name = "x") + o.retries + extend49(1, total = 2)
        + e.retries + s.area() + k;
}

type Options50 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended50 record {|
    *Options50;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err50 distinct error;

type SubErr50 distinct Err50;

type Shape50 distinct object {
    function area() returns int;
};

class Square50 {
    *Shape50;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure50(*Options50 opts) returns int => opts.retries;

function extend50(int base, *Extended50 opts) returns int => base + opts.total;

function fail50(boolean b) returns int|Err50 {
    if b {
        return error SubErr50("x");
    }
    return 1;
}

function run50() returns int {
    Options50 o = {};
    Extended50 e = {retries: 4};
    Shape50 s = new Square50();
    int|Err50 r = fail50(true);
    int k = r is SubErr50 ? 1 : 0;
    return configure50(retries = 5) + configure50(name = "x") + o.retries + extend50(1, total = 2)
        + e.retries + s.area() + k;
}

type Options51 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended51 record {|
    *Options51;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err51 distinct error;

type SubErr51 distinct Err51;

type Shape51 distinct object {
    function area() returns int;
};

class Square51 {
    *Shape51;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure51(*Options51 opts) returns int => opts.retries;

function extend51(int base, *Extended51 opts) returns int => base + opts.total;

function fail51(boolean b) returns int|Err51 {
    if b {
        return error SubErr51("x");
    }
    return 1;
}

function run51() returns int {
    Options51 o = {};
    Extended51 e = {retries: 4};
    Shape51 s = new Square51();
    int|Err51 r = fail51(true);
    int k = r is SubErr51 ? 1 : 0;
    return configure51(retries = 5) + configure51(name = "x") + o.retries + extend51(1, total = 2)
        + e.retries + s.area() + k;
}

type Options52 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended52 record {|
    *Options52;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err52 distinct error;

type SubErr52 distinct Err52;

type Shape52 distinct object {
    function area() returns int;
};

class Square52 {
    *Shape52;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure52(*Options52 opts) returns int => opts.retries;

function extend52(int base, *Extended52 opts) returns int => base + opts.total;

function fail52(boolean b) returns int|Err52 {
    if b {
        return error SubErr52("x");
    }
    return 1;
}

function run52() returns int {
    Options52 o = {};
    Extended52 e = {retries: 4};
    Shape52 s = new Square52();
    int|Err52 r = fail52(true);
    int k = r is SubErr52 ? 1 : 0;
    return configure52(retries = 5) + configure52(name = "x") + o.retries + extend52(1, total = 2)
        + e.retries + s.area() + k;
}

type Options53 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended53 record {|
    *Options53;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err53 distinct error;

type SubErr53 distinct Err53;

type Shape53 distinct object {
    function area() returns int;
};

class Square53 {
    *Shape53;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure53(*Options53 opts) returns int => opts.retries;

function extend53(int base, *Extended53 opts) returns int => base + opts.total;

function fail53(boolean b) returns int|Err53 {
    if b {
        return error SubErr53("x");
    }
    return 1;
}

function run53() returns int {
    Options53 o = {};
    Extended53 e = {retries: 4};
    Shape53 s = new Square53();
    int|Err53 r = fail53(true);
    int k = r is SubErr53 ? 1 : 0;
    return configure53(retries = 5) + configure53(name = "x") + o.retries + extend53(1, total = 2)
        + e.retries + s.area() + k;
}

type Options54 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended54 record {|
    *Options54;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err54 distinct error;

type SubErr54 distinct Err54;

type Shape54 distinct object {
    function area() returns int;
};

class Square54 {
    *Shape54;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure54(*Options54 opts) returns int => opts.retries;

function extend54(int base, *Extended54 opts) returns int => base + opts.total;

function fail54(boolean b) returns int|Err54 {
    if b {
        return error SubErr54("x");
    }
    return 1;
}

function run54() returns int {
    Options54 o = {};
    Extended54 e = {retries: 4};
    Shape54 s = new Square54();
    int|Err54 r = fail54(true);
    int k = r is SubErr54 ? 1 : 0;
    return configure54(retries = 5) + configure54(name = "x") + o.retries + extend54(1, total = 2)
        + e.retries + s.area() + k;
}

type Options55 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended55 record {|
    *Options55;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err55 distinct error;

type SubErr55 distinct Err55;

type Shape55 distinct object {
    function area() returns int;
};

class Square55 {
    *Shape55;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure55(*Options55 opts) returns int => opts.retries;

function extend55(int base, *Extended55 opts) returns int => base + opts.total;

function fail55(boolean b) returns int|Err55 {
    if b {
        return error SubErr55("x");
    }
    return 1;
}

function run55() returns int {
    Options55 o = {};
    Extended55 e = {retries: 4};
    Shape55 s = new Square55();
    int|Err55 r = fail55(true);
    int k = r is SubErr55 ? 1 : 0;
    return configure55(retries = 5) + configure55(name = "x") + o.retries + extend55(1, total = 2)
        + e.retries + s.area() + k;
}

type Options56 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended56 record {|
    *Options56;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err56 distinct error;

type SubErr56 distinct Err56;

type Shape56 distinct object {
    function area() returns int;
};

class Square56 {
    *Shape56;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure56(*Options56 opts) returns int => opts.retries;

function extend56(int base, *Extended56 opts) returns int => base + opts.total;

function fail56(boolean b) returns int|Err56 {
    if b {
        return error SubErr56("x");
    }
    return 1;
}

function run56() returns int {
    Options56 o = {};
    Extended56 e = {retries: 4};
    Shape56 s = new Square56();
    int|Err56 r = fail56(true);
    int k = r is SubErr56 ? 1 : 0;
    return configure56(retries = 5) + configure56(name = "x") + o.retries + extend56(1, total = 2)
        + e.retries + s.area() + k;
}

type Options57 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended57 record {|
    *Options57;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err57 distinct error;

type SubErr57 distinct Err57;

type Shape57 distinct object {
    function area() returns int;
};

class Square57 {
    *Shape57;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure57(*Options57 opts) returns int => opts.retries;

function extend57(int base, *Extended57 opts) returns int => base + opts.total;

function fail57(boolean b) returns int|Err57 {
    if b {
        return error SubErr57("x");
    }
    return 1;
}

function run57() returns int {
    Options57 o = {};
    Extended57 e = {retries: 4};
    Shape57 s = new Square57();
    int|Err57 r = fail57(true);
    int k = r is SubErr57 ? 1 : 0;
    return configure57(retries = 5) + configure57(name = "x") + o.retries + extend57(1, total = 2)
        + e.retries + s.area() + k;
}

type Options58 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended58 record {|
    *Options58;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err58 distinct error;

type SubErr58 distinct Err58;

type Shape58 distinct object {
    function area() returns int;
};

class Square58 {
    *Shape58;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure58(*Options58 opts) returns int => opts.retries;

function extend58(int base, *Extended58 opts) returns int => base + opts.total;

function fail58(boolean b) returns int|Err58 {
    if b {
        return error SubErr58("x");
    }
    return 1;
}

function run58() returns int {
    Options58 o = {};
    Extended58 e = {retries: 4};
    Shape58 s = new Square58();
    int|Err58 r = fail58(true);
    int k = r is SubErr58 ? 1 : 0;
    return configure58(retries = 5) + configure58(name = "x") + o.retries + extend58(1, total = 2)
        + e.retries + s.area() + k;
}

type Options59 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended59 record {|
    *Options59;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err59 distinct error;

type SubErr59 distinct Err59;

type Shape59 distinct object {
    function area() returns int;
};

class Square59 {
    *Shape59;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure59(*Options59 opts) returns int => opts.retries;

function extend59(int base, *Extended59 opts) returns int => base + opts.total;

function fail59(boolean b) returns int|Err59 {
    if b {
        return error SubErr59("x");
    }
    return 1;
}

function run59() returns int {
    Options59 o = {};
    Extended59 e = {retries: 4};
    Shape59 s = new Square59();
    int|Err59 r = fail59(true);
    int k = r is SubErr59 ? 1 : 0;
    return configure59(retries = 5) + configure59(name = "x") + o.retries + extend59(1, total = 2)
        + e.retries + s.area() + k;
}

type Options60 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended60 record {|
    *Options60;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err60 distinct error;

type SubErr60 distinct Err60;

type Shape60 distinct object {
    function area() returns int;
};

class Square60 {
    *Shape60;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure60(*Options60 opts) returns int => opts.retries;

function extend60(int base, *Extended60 opts) returns int => base + opts.total;

function fail60(boolean b) returns int|Err60 {
    if b {
        return error SubErr60("x");
    }
    return 1;
}

function run60() returns int {
    Options60 o = {};
    Extended60 e = {retries: 4};
    Shape60 s = new Square60();
    int|Err60 r = fail60(true);
    int k = r is SubErr60 ? 1 : 0;
    return configure60(retries = 5) + configure60(name = "x") + o.retries + extend60(1, total = 2)
        + e.retries + s.area() + k;
}

type Options61 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended61 record {|
    *Options61;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err61 distinct error;

type SubErr61 distinct Err61;

type Shape61 distinct object {
    function area() returns int;
};

class Square61 {
    *Shape61;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure61(*Options61 opts) returns int => opts.retries;

function extend61(int base, *Extended61 opts) returns int => base + opts.total;

function fail61(boolean b) returns int|Err61 {
    if b {
        return error SubErr61("x");
    }
    return 1;
}

function run61() returns int {
    Options61 o = {};
    Extended61 e = {retries: 4};
    Shape61 s = new Square61();
    int|Err61 r = fail61(true);
    int k = r is SubErr61 ? 1 : 0;
    return configure61(retries = 5) + configure61(name = "x") + o.retries + extend61(1, total = 2)
        + e.retries + s.area() + k;
}

type Options62 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended62 record {|
    *Options62;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err62 distinct error;

type SubErr62 distinct Err62;

type Shape62 distinct object {
    function area() returns int;
};

class Square62 {
    *Shape62;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure62(*Options62 opts) returns int => opts.retries;

function extend62(int base, *Extended62 opts) returns int => base + opts.total;

function fail62(boolean b) returns int|Err62 {
    if b {
        return error SubErr62("x");
    }
    return 1;
}

function run62() returns int {
    Options62 o = {};
    Extended62 e = {retries: 4};
    Shape62 s = new Square62();
    int|Err62 r = fail62(true);
    int k = r is SubErr62 ? 1 : 0;
    return configure62(retries = 5) + configure62(name = "x") + o.retries + extend62(1, total = 2)
        + e.retries + s.area() + k;
}

type Options63 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended63 record {|
    *Options63;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err63 distinct error;

type SubErr63 distinct Err63;

type Shape63 distinct object {
    function area() returns int;
};

class Square63 {
    *Shape63;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure63(*Options63 opts) returns int => opts.retries;

function extend63(int base, *Extended63 opts) returns int => base + opts.total;

function fail63(boolean b) returns int|Err63 {
    if b {
        return error SubErr63("x");
    }
    return 1;
}

function run63() returns int {
    Options63 o = {};
    Extended63 e = {retries: 4};
    Shape63 s = new Square63();
    int|Err63 r = fail63(true);
    int k = r is SubErr63 ? 1 : 0;
    return configure63(retries = 5) + configure63(name = "x") + o.retries + extend63(1, total = 2)
        + e.retries + s.area() + k;
}

type Options64 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended64 record {|
    *Options64;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err64 distinct error;

type SubErr64 distinct Err64;

type Shape64 distinct object {
    function area() returns int;
};

class Square64 {
    *Shape64;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure64(*Options64 opts) returns int => opts.retries;

function extend64(int base, *Extended64 opts) returns int => base + opts.total;

function fail64(boolean b) returns int|Err64 {
    if b {
        return error SubErr64("x");
    }
    return 1;
}

function run64() returns int {
    Options64 o = {};
    Extended64 e = {retries: 4};
    Shape64 s = new Square64();
    int|Err64 r = fail64(true);
    int k = r is SubErr64 ? 1 : 0;
    return configure64(retries = 5) + configure64(name = "x") + o.retries + extend64(1, total = 2)
        + e.retries + s.area() + k;
}

type Options65 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended65 record {|
    *Options65;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err65 distinct error;

type SubErr65 distinct Err65;

type Shape65 distinct object {
    function area() returns int;
};

class Square65 {
    *Shape65;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure65(*Options65 opts) returns int => opts.retries;

function extend65(int base, *Extended65 opts) returns int => base + opts.total;

function fail65(boolean b) returns int|Err65 {
    if b {
        return error SubErr65("x");
    }
    return 1;
}

function run65() returns int {
    Options65 o = {};
    Extended65 e = {retries: 4};
    Shape65 s = new Square65();
    int|Err65 r = fail65(true);
    int k = r is SubErr65 ? 1 : 0;
    return configure65(retries = 5) + configure65(name = "x") + o.retries + extend65(1, total = 2)
        + e.retries + s.area() + k;
}

type Options66 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended66 record {|
    *Options66;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err66 distinct error;

type SubErr66 distinct Err66;

type Shape66 distinct object {
    function area() returns int;
};

class Square66 {
    *Shape66;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure66(*Options66 opts) returns int => opts.retries;

function extend66(int base, *Extended66 opts) returns int => base + opts.total;

function fail66(boolean b) returns int|Err66 {
    if b {
        return error SubErr66("x");
    }
    return 1;
}

function run66() returns int {
    Options66 o = {};
    Extended66 e = {retries: 4};
    Shape66 s = new Square66();
    int|Err66 r = fail66(true);
    int k = r is SubErr66 ? 1 : 0;
    return configure66(retries = 5) + configure66(name = "x") + o.retries + extend66(1, total = 2)
        + e.retries + s.area() + k;
}

type Options67 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended67 record {|
    *Options67;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err67 distinct error;

type SubErr67 distinct Err67;

type Shape67 distinct object {
    function area() returns int;
};

class Square67 {
    *Shape67;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure67(*Options67 opts) returns int => opts.retries;

function extend67(int base, *Extended67 opts) returns int => base + opts.total;

function fail67(boolean b) returns int|Err67 {
    if b {
        return error SubErr67("x");
    }
    return 1;
}

function run67() returns int {
    Options67 o = {};
    Extended67 e = {retries: 4};
    Shape67 s = new Square67();
    int|Err67 r = fail67(true);
    int k = r is SubErr67 ? 1 : 0;
    return configure67(retries = 5) + configure67(name = "x") + o.retries + extend67(1, total = 2)
        + e.retries + s.area() + k;
}

type Options68 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended68 record {|
    *Options68;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err68 distinct error;

type SubErr68 distinct Err68;

type Shape68 distinct object {
    function area() returns int;
};

class Square68 {
    *Shape68;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure68(*Options68 opts) returns int => opts.retries;

function extend68(int base, *Extended68 opts) returns int => base + opts.total;

function fail68(boolean b) returns int|Err68 {
    if b {
        return error SubErr68("x");
    }
    return 1;
}

function run68() returns int {
    Options68 o = {};
    Extended68 e = {retries: 4};
    Shape68 s = new Square68();
    int|Err68 r = fail68(true);
    int k = r is SubErr68 ? 1 : 0;
    return configure68(retries = 5) + configure68(name = "x") + o.retries + extend68(1, total = 2)
        + e.retries + s.area() + k;
}

type Options69 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended69 record {|
    *Options69;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err69 distinct error;

type SubErr69 distinct Err69;

type Shape69 distinct object {
    function area() returns int;
};

class Square69 {
    *Shape69;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure69(*Options69 opts) returns int => opts.retries;

function extend69(int base, *Extended69 opts) returns int => base + opts.total;

function fail69(boolean b) returns int|Err69 {
    if b {
        return error SubErr69("x");
    }
    return 1;
}

function run69() returns int {
    Options69 o = {};
    Extended69 e = {retries: 4};
    Shape69 s = new Square69();
    int|Err69 r = fail69(true);
    int k = r is SubErr69 ? 1 : 0;
    return configure69(retries = 5) + configure69(name = "x") + o.retries + extend69(1, total = 2)
        + e.retries + s.area() + k;
}

type Options70 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended70 record {|
    *Options70;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err70 distinct error;

type SubErr70 distinct Err70;

type Shape70 distinct object {
    function area() returns int;
};

class Square70 {
    *Shape70;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure70(*Options70 opts) returns int => opts.retries;

function extend70(int base, *Extended70 opts) returns int => base + opts.total;

function fail70(boolean b) returns int|Err70 {
    if b {
        return error SubErr70("x");
    }
    return 1;
}

function run70() returns int {
    Options70 o = {};
    Extended70 e = {retries: 4};
    Shape70 s = new Square70();
    int|Err70 r = fail70(true);
    int k = r is SubErr70 ? 1 : 0;
    return configure70(retries = 5) + configure70(name = "x") + o.retries + extend70(1, total = 2)
        + e.retries + s.area() + k;
}

type Options71 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended71 record {|
    *Options71;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err71 distinct error;

type SubErr71 distinct Err71;

type Shape71 distinct object {
    function area() returns int;
};

class Square71 {
    *Shape71;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure71(*Options71 opts) returns int => opts.retries;

function extend71(int base, *Extended71 opts) returns int => base + opts.total;

function fail71(boolean b) returns int|Err71 {
    if b {
        return error SubErr71("x");
    }
    return 1;
}

function run71() returns int {
    Options71 o = {};
    Extended71 e = {retries: 4};
    Shape71 s = new Square71();
    int|Err71 r = fail71(true);
    int k = r is SubErr71 ? 1 : 0;
    return configure71(retries = 5) + configure71(name = "x") + o.retries + extend71(1, total = 2)
        + e.retries + s.area() + k;
}

type Options72 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended72 record {|
    *Options72;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err72 distinct error;

type SubErr72 distinct Err72;

type Shape72 distinct object {
    function area() returns int;
};

class Square72 {
    *Shape72;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure72(*Options72 opts) returns int => opts.retries;

function extend72(int base, *Extended72 opts) returns int => base + opts.total;

function fail72(boolean b) returns int|Err72 {
    if b {
        return error SubErr72("x");
    }
    return 1;
}

function run72() returns int {
    Options72 o = {};
    Extended72 e = {retries: 4};
    Shape72 s = new Square72();
    int|Err72 r = fail72(true);
    int k = r is SubErr72 ? 1 : 0;
    return configure72(retries = 5) + configure72(name = "x") + o.retries + extend72(1, total = 2)
        + e.retries + s.area() + k;
}

type Options73 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended73 record {|
    *Options73;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err73 distinct error;

type SubErr73 distinct Err73;

type Shape73 distinct object {
    function area() returns int;
};

class Square73 {
    *Shape73;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure73(*Options73 opts) returns int => opts.retries;

function extend73(int base, *Extended73 opts) returns int => base + opts.total;

function fail73(boolean b) returns int|Err73 {
    if b {
        return error SubErr73("x");
    }
    return 1;
}

function run73() returns int {
    Options73 o = {};
    Extended73 e = {retries: 4};
    Shape73 s = new Square73();
    int|Err73 r = fail73(true);
    int k = r is SubErr73 ? 1 : 0;
    return configure73(retries = 5) + configure73(name = "x") + o.retries + extend73(1, total = 2)
        + e.retries + s.area() + k;
}

type Options74 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended74 record {|
    *Options74;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err74 distinct error;

type SubErr74 distinct Err74;

type Shape74 distinct object {
    function area() returns int;
};

class Square74 {
    *Shape74;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure74(*Options74 opts) returns int => opts.retries;

function extend74(int base, *Extended74 opts) returns int => base + opts.total;

function fail74(boolean b) returns int|Err74 {
    if b {
        return error SubErr74("x");
    }
    return 1;
}

function run74() returns int {
    Options74 o = {};
    Extended74 e = {retries: 4};
    Shape74 s = new Square74();
    int|Err74 r = fail74(true);
    int k = r is SubErr74 ? 1 : 0;
    return configure74(retries = 5) + configure74(name = "x") + o.retries + extend74(1, total = 2)
        + e.retries + s.area() + k;
}

type Options75 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended75 record {|
    *Options75;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err75 distinct error;

type SubErr75 distinct Err75;

type Shape75 distinct object {
    function area() returns int;
};

class Square75 {
    *Shape75;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure75(*Options75 opts) returns int => opts.retries;

function extend75(int base, *Extended75 opts) returns int => base + opts.total;

function fail75(boolean b) returns int|Err75 {
    if b {
        return error SubErr75("x");
    }
    return 1;
}

function run75() returns int {
    Options75 o = {};
    Extended75 e = {retries: 4};
    Shape75 s = new Square75();
    int|Err75 r = fail75(true);
    int k = r is SubErr75 ? 1 : 0;
    return configure75(retries = 5) + configure75(name = "x") + o.retries + extend75(1, total = 2)
        + e.retries + s.area() + k;
}

type Options76 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended76 record {|
    *Options76;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err76 distinct error;

type SubErr76 distinct Err76;

type Shape76 distinct object {
    function area() returns int;
};

class Square76 {
    *Shape76;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure76(*Options76 opts) returns int => opts.retries;

function extend76(int base, *Extended76 opts) returns int => base + opts.total;

function fail76(boolean b) returns int|Err76 {
    if b {
        return error SubErr76("x");
    }
    return 1;
}

function run76() returns int {
    Options76 o = {};
    Extended76 e = {retries: 4};
    Shape76 s = new Square76();
    int|Err76 r = fail76(true);
    int k = r is SubErr76 ? 1 : 0;
    return configure76(retries = 5) + configure76(name = "x") + o.retries + extend76(1, total = 2)
        + e.retries + s.area() + k;
}

type Options77 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended77 record {|
    *Options77;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err77 distinct error;

type SubErr77 distinct Err77;

type Shape77 distinct object {
    function area() returns int;
};

class Square77 {
    *Shape77;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure77(*Options77 opts) returns int => opts.retries;

function extend77(int base, *Extended77 opts) returns int => base + opts.total;

function fail77(boolean b) returns int|Err77 {
    if b {
        return error SubErr77("x");
    }
    return 1;
}

function run77() returns int {
    Options77 o = {};
    Extended77 e = {retries: 4};
    Shape77 s = new Square77();
    int|Err77 r = fail77(true);
    int k = r is SubErr77 ? 1 : 0;
    return configure77(retries = 5) + configure77(name = "x") + o.retries + extend77(1, total = 2)
        + e.retries + s.area() + k;
}

type Options78 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended78 record {|
    *Options78;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err78 distinct error;

type SubErr78 distinct Err78;

type Shape78 distinct object {
    function area() returns int;
};

class Square78 {
    *Shape78;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure78(*Options78 opts) returns int => opts.retries;

function extend78(int base, *Extended78 opts) returns int => base + opts.total;

function fail78(boolean b) returns int|Err78 {
    if b {
        return error SubErr78("x");
    }
    return 1;
}

function run78() returns int {
    Options78 o = {};
    Extended78 e = {retries: 4};
    Shape78 s = new Square78();
    int|Err78 r = fail78(true);
    int k = r is SubErr78 ? 1 : 0;
    return configure78(retries = 5) + configure78(name = "x") + o.retries + extend78(1, total = 2)
        + e.retries + s.area() + k;
}

type Options79 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended79 record {|
    *Options79;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err79 distinct error;

type SubErr79 distinct Err79;

type Shape79 distinct object {
    function area() returns int;
};

class Square79 {
    *Shape79;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure79(*Options79 opts) returns int => opts.retries;

function extend79(int base, *Extended79 opts) returns int => base + opts.total;

function fail79(boolean b) returns int|Err79 {
    if b {
        return error SubErr79("x");
    }
    return 1;
}

function run79() returns int {
    Options79 o = {};
    Extended79 e = {retries: 4};
    Shape79 s = new Square79();
    int|Err79 r = fail79(true);
    int k = r is SubErr79 ? 1 : 0;
    return configure79(retries = 5) + configure79(name = "x") + o.retries + extend79(1, total = 2)
        + e.retries + s.area() + k;
}

type Options80 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended80 record {|
    *Options80;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err80 distinct error;

type SubErr80 distinct Err80;

type Shape80 distinct object {
    function area() returns int;
};

class Square80 {
    *Shape80;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure80(*Options80 opts) returns int => opts.retries;

function extend80(int base, *Extended80 opts) returns int => base + opts.total;

function fail80(boolean b) returns int|Err80 {
    if b {
        return error SubErr80("x");
    }
    return 1;
}

function run80() returns int {
    Options80 o = {};
    Extended80 e = {retries: 4};
    Shape80 s = new Square80();
    int|Err80 r = fail80(true);
    int k = r is SubErr80 ? 1 : 0;
    return configure80(retries = 5) + configure80(name = "x") + o.retries + extend80(1, total = 2)
        + e.retries + s.area() + k;
}

type Options81 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended81 record {|
    *Options81;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err81 distinct error;

type SubErr81 distinct Err81;

type Shape81 distinct object {
    function area() returns int;
};

class Square81 {
    *Shape81;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure81(*Options81 opts) returns int => opts.retries;

function extend81(int base, *Extended81 opts) returns int => base + opts.total;

function fail81(boolean b) returns int|Err81 {
    if b {
        return error SubErr81("x");
    }
    return 1;
}

function run81() returns int {
    Options81 o = {};
    Extended81 e = {retries: 4};
    Shape81 s = new Square81();
    int|Err81 r = fail81(true);
    int k = r is SubErr81 ? 1 : 0;
    return configure81(retries = 5) + configure81(name = "x") + o.retries + extend81(1, total = 2)
        + e.retries + s.area() + k;
}

type Options82 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended82 record {|
    *Options82;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err82 distinct error;

type SubErr82 distinct Err82;

type Shape82 distinct object {
    function area() returns int;
};

class Square82 {
    *Shape82;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure82(*Options82 opts) returns int => opts.retries;

function extend82(int base, *Extended82 opts) returns int => base + opts.total;

function fail82(boolean b) returns int|Err82 {
    if b {
        return error SubErr82("x");
    }
    return 1;
}

function run82() returns int {
    Options82 o = {};
    Extended82 e = {retries: 4};
    Shape82 s = new Square82();
    int|Err82 r = fail82(true);
    int k = r is SubErr82 ? 1 : 0;
    return configure82(retries = 5) + configure82(name = "x") + o.retries + extend82(1, total = 2)
        + e.retries + s.area() + k;
}

type Options83 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended83 record {|
    *Options83;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err83 distinct error;

type SubErr83 distinct Err83;

type Shape83 distinct object {
    function area() returns int;
};

class Square83 {
    *Shape83;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure83(*Options83 opts) returns int => opts.retries;

function extend83(int base, *Extended83 opts) returns int => base + opts.total;

function fail83(boolean b) returns int|Err83 {
    if b {
        return error SubErr83("x");
    }
    return 1;
}

function run83() returns int {
    Options83 o = {};
    Extended83 e = {retries: 4};
    Shape83 s = new Square83();
    int|Err83 r = fail83(true);
    int k = r is SubErr83 ? 1 : 0;
    return configure83(retries = 5) + configure83(name = "x") + o.retries + extend83(1, total = 2)
        + e.retries + s.area() + k;
}

type Options84 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended84 record {|
    *Options84;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err84 distinct error;

type SubErr84 distinct Err84;

type Shape84 distinct object {
    function area() returns int;
};

class Square84 {
    *Shape84;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure84(*Options84 opts) returns int => opts.retries;

function extend84(int base, *Extended84 opts) returns int => base + opts.total;

function fail84(boolean b) returns int|Err84 {
    if b {
        return error SubErr84("x");
    }
    return 1;
}

function run84() returns int {
    Options84 o = {};
    Extended84 e = {retries: 4};
    Shape84 s = new Square84();
    int|Err84 r = fail84(true);
    int k = r is SubErr84 ? 1 : 0;
    return configure84(retries = 5) + configure84(name = "x") + o.retries + extend84(1, total = 2)
        + e.retries + s.area() + k;
}

type Options85 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended85 record {|
    *Options85;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err85 distinct error;

type SubErr85 distinct Err85;

type Shape85 distinct object {
    function area() returns int;
};

class Square85 {
    *Shape85;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure85(*Options85 opts) returns int => opts.retries;

function extend85(int base, *Extended85 opts) returns int => base + opts.total;

function fail85(boolean b) returns int|Err85 {
    if b {
        return error SubErr85("x");
    }
    return 1;
}

function run85() returns int {
    Options85 o = {};
    Extended85 e = {retries: 4};
    Shape85 s = new Square85();
    int|Err85 r = fail85(true);
    int k = r is SubErr85 ? 1 : 0;
    return configure85(retries = 5) + configure85(name = "x") + o.retries + extend85(1, total = 2)
        + e.retries + s.area() + k;
}

type Options86 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended86 record {|
    *Options86;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err86 distinct error;

type SubErr86 distinct Err86;

type Shape86 distinct object {
    function area() returns int;
};

class Square86 {
    *Shape86;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure86(*Options86 opts) returns int => opts.retries;

function extend86(int base, *Extended86 opts) returns int => base + opts.total;

function fail86(boolean b) returns int|Err86 {
    if b {
        return error SubErr86("x");
    }
    return 1;
}

function run86() returns int {
    Options86 o = {};
    Extended86 e = {retries: 4};
    Shape86 s = new Square86();
    int|Err86 r = fail86(true);
    int k = r is SubErr86 ? 1 : 0;
    return configure86(retries = 5) + configure86(name = "x") + o.retries + extend86(1, total = 2)
        + e.retries + s.area() + k;
}

type Options87 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended87 record {|
    *Options87;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err87 distinct error;

type SubErr87 distinct Err87;

type Shape87 distinct object {
    function area() returns int;
};

class Square87 {
    *Shape87;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure87(*Options87 opts) returns int => opts.retries;

function extend87(int base, *Extended87 opts) returns int => base + opts.total;

function fail87(boolean b) returns int|Err87 {
    if b {
        return error SubErr87("x");
    }
    return 1;
}

function run87() returns int {
    Options87 o = {};
    Extended87 e = {retries: 4};
    Shape87 s = new Square87();
    int|Err87 r = fail87(true);
    int k = r is SubErr87 ? 1 : 0;
    return configure87(retries = 5) + configure87(name = "x") + o.retries + extend87(1, total = 2)
        + e.retries + s.area() + k;
}

type Options88 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended88 record {|
    *Options88;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err88 distinct error;

type SubErr88 distinct Err88;

type Shape88 distinct object {
    function area() returns int;
};

class Square88 {
    *Shape88;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure88(*Options88 opts) returns int => opts.retries;

function extend88(int base, *Extended88 opts) returns int => base + opts.total;

function fail88(boolean b) returns int|Err88 {
    if b {
        return error SubErr88("x");
    }
    return 1;
}

function run88() returns int {
    Options88 o = {};
    Extended88 e = {retries: 4};
    Shape88 s = new Square88();
    int|Err88 r = fail88(true);
    int k = r is SubErr88 ? 1 : 0;
    return configure88(retries = 5) + configure88(name = "x") + o.retries + extend88(1, total = 2)
        + e.retries + s.area() + k;
}

type Options89 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended89 record {|
    *Options89;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err89 distinct error;

type SubErr89 distinct Err89;

type Shape89 distinct object {
    function area() returns int;
};

class Square89 {
    *Shape89;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure89(*Options89 opts) returns int => opts.retries;

function extend89(int base, *Extended89 opts) returns int => base + opts.total;

function fail89(boolean b) returns int|Err89 {
    if b {
        return error SubErr89("x");
    }
    return 1;
}

function run89() returns int {
    Options89 o = {};
    Extended89 e = {retries: 4};
    Shape89 s = new Square89();
    int|Err89 r = fail89(true);
    int k = r is SubErr89 ? 1 : 0;
    return configure89(retries = 5) + configure89(name = "x") + o.retries + extend89(1, total = 2)
        + e.retries + s.area() + k;
}

type Options90 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended90 record {|
    *Options90;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err90 distinct error;

type SubErr90 distinct Err90;

type Shape90 distinct object {
    function area() returns int;
};

class Square90 {
    *Shape90;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure90(*Options90 opts) returns int => opts.retries;

function extend90(int base, *Extended90 opts) returns int => base + opts.total;

function fail90(boolean b) returns int|Err90 {
    if b {
        return error SubErr90("x");
    }
    return 1;
}

function run90() returns int {
    Options90 o = {};
    Extended90 e = {retries: 4};
    Shape90 s = new Square90();
    int|Err90 r = fail90(true);
    int k = r is SubErr90 ? 1 : 0;
    return configure90(retries = 5) + configure90(name = "x") + o.retries + extend90(1, total = 2)
        + e.retries + s.area() + k;
}

type Options91 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended91 record {|
    *Options91;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err91 distinct error;

type SubErr91 distinct Err91;

type Shape91 distinct object {
    function area() returns int;
};

class Square91 {
    *Shape91;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure91(*Options91 opts) returns int => opts.retries;

function extend91(int base, *Extended91 opts) returns int => base + opts.total;

function fail91(boolean b) returns int|Err91 {
    if b {
        return error SubErr91("x");
    }
    return 1;
}

function run91() returns int {
    Options91 o = {};
    Extended91 e = {retries: 4};
    Shape91 s = new Square91();
    int|Err91 r = fail91(true);
    int k = r is SubErr91 ? 1 : 0;
    return configure91(retries = 5) + configure91(name = "x") + o.retries + extend91(1, total = 2)
        + e.retries + s.area() + k;
}

type Options92 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended92 record {|
    *Options92;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err92 distinct error;

type SubErr92 distinct Err92;

type Shape92 distinct object {
    function area() returns int;
};

class Square92 {
    *Shape92;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure92(*Options92 opts) returns int => opts.retries;

function extend92(int base, *Extended92 opts) returns int => base + opts.total;

function fail92(boolean b) returns int|Err92 {
    if b {
        return error SubErr92("x");
    }
    return 1;
}

function run92() returns int {
    Options92 o = {};
    Extended92 e = {retries: 4};
    Shape92 s = new Square92();
    int|Err92 r = fail92(true);
    int k = r is SubErr92 ? 1 : 0;
    return configure92(retries = 5) + configure92(name = "x") + o.retries + extend92(1, total = 2)
        + e.retries + s.area() + k;
}

type Options93 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended93 record {|
    *Options93;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err93 distinct error;

type SubErr93 distinct Err93;

type Shape93 distinct object {
    function area() returns int;
};

class Square93 {
    *Shape93;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure93(*Options93 opts) returns int => opts.retries;

function extend93(int base, *Extended93 opts) returns int => base + opts.total;

function fail93(boolean b) returns int|Err93 {
    if b {
        return error SubErr93("x");
    }
    return 1;
}

function run93() returns int {
    Options93 o = {};
    Extended93 e = {retries: 4};
    Shape93 s = new Square93();
    int|Err93 r = fail93(true);
    int k = r is SubErr93 ? 1 : 0;
    return configure93(retries = 5) + configure93(name = "x") + o.retries + extend93(1, total = 2)
        + e.retries + s.area() + k;
}

type Options94 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended94 record {|
    *Options94;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err94 distinct error;

type SubErr94 distinct Err94;

type Shape94 distinct object {
    function area() returns int;
};

class Square94 {
    *Shape94;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure94(*Options94 opts) returns int => opts.retries;

function extend94(int base, *Extended94 opts) returns int => base + opts.total;

function fail94(boolean b) returns int|Err94 {
    if b {
        return error SubErr94("x");
    }
    return 1;
}

function run94() returns int {
    Options94 o = {};
    Extended94 e = {retries: 4};
    Shape94 s = new Square94();
    int|Err94 r = fail94(true);
    int k = r is SubErr94 ? 1 : 0;
    return configure94(retries = 5) + configure94(name = "x") + o.retries + extend94(1, total = 2)
        + e.retries + s.area() + k;
}

type Options95 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended95 record {|
    *Options95;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err95 distinct error;

type SubErr95 distinct Err95;

type Shape95 distinct object {
    function area() returns int;
};

class Square95 {
    *Shape95;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure95(*Options95 opts) returns int => opts.retries;

function extend95(int base, *Extended95 opts) returns int => base + opts.total;

function fail95(boolean b) returns int|Err95 {
    if b {
        return error SubErr95("x");
    }
    return 1;
}

function run95() returns int {
    Options95 o = {};
    Extended95 e = {retries: 4};
    Shape95 s = new Square95();
    int|Err95 r = fail95(true);
    int k = r is SubErr95 ? 1 : 0;
    return configure95(retries = 5) + configure95(name = "x") + o.retries + extend95(1, total = 2)
        + e.retries + s.area() + k;
}

type Options96 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended96 record {|
    *Options96;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err96 distinct error;

type SubErr96 distinct Err96;

type Shape96 distinct object {
    function area() returns int;
};

class Square96 {
    *Shape96;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure96(*Options96 opts) returns int => opts.retries;

function extend96(int base, *Extended96 opts) returns int => base + opts.total;

function fail96(boolean b) returns int|Err96 {
    if b {
        return error SubErr96("x");
    }
    return 1;
}

function run96() returns int {
    Options96 o = {};
    Extended96 e = {retries: 4};
    Shape96 s = new Square96();
    int|Err96 r = fail96(true);
    int k = r is SubErr96 ? 1 : 0;
    return configure96(retries = 5) + configure96(name = "x") + o.retries + extend96(1, total = 2)
        + e.retries + s.area() + k;
}

type Options97 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended97 record {|
    *Options97;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err97 distinct error;

type SubErr97 distinct Err97;

type Shape97 distinct object {
    function area() returns int;
};

class Square97 {
    *Shape97;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure97(*Options97 opts) returns int => opts.retries;

function extend97(int base, *Extended97 opts) returns int => base + opts.total;

function fail97(boolean b) returns int|Err97 {
    if b {
        return error SubErr97("x");
    }
    return 1;
}

function run97() returns int {
    Options97 o = {};
    Extended97 e = {retries: 4};
    Shape97 s = new Square97();
    int|Err97 r = fail97(true);
    int k = r is SubErr97 ? 1 : 0;
    return configure97(retries = 5) + configure97(name = "x") + o.retries + extend97(1, total = 2)
        + e.retries + s.area() + k;
}

type Options98 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended98 record {|
    *Options98;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err98 distinct error;

type SubErr98 distinct Err98;

type Shape98 distinct object {
    function area() returns int;
};

class Square98 {
    *Shape98;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure98(*Options98 opts) returns int => opts.retries;

function extend98(int base, *Extended98 opts) returns int => base + opts.total;

function fail98(boolean b) returns int|Err98 {
    if b {
        return error SubErr98("x");
    }
    return 1;
}

function run98() returns int {
    Options98 o = {};
    Extended98 e = {retries: 4};
    Shape98 s = new Square98();
    int|Err98 r = fail98(true);
    int k = r is SubErr98 ? 1 : 0;
    return configure98(retries = 5) + configure98(name = "x") + o.retries + extend98(1, total = 2)
        + e.retries + s.area() + k;
}

type Options99 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended99 record {|
    *Options99;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err99 distinct error;

type SubErr99 distinct Err99;

type Shape99 distinct object {
    function area() returns int;
};

class Square99 {
    *Shape99;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure99(*Options99 opts) returns int => opts.retries;

function extend99(int base, *Extended99 opts) returns int => base + opts.total;

function fail99(boolean b) returns int|Err99 {
    if b {
        return error SubErr99("x");
    }
    return 1;
}

function run99() returns int {
    Options99 o = {};
    Extended99 e = {retries: 4};
    Shape99 s = new Square99();
    int|Err99 r = fail99(true);
    int k = r is SubErr99 ? 1 : 0;
    return configure99(retries = 5) + configure99(name = "x") + o.retries + extend99(1, total = 2)
        + e.retries + s.area() + k;
}

type Options100 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended100 record {|
    *Options100;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err100 distinct error;

type SubErr100 distinct Err100;

type Shape100 distinct object {
    function area() returns int;
};

class Square100 {
    *Shape100;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure100(*Options100 opts) returns int => opts.retries;

function extend100(int base, *Extended100 opts) returns int => base + opts.total;

function fail100(boolean b) returns int|Err100 {
    if b {
        return error SubErr100("x");
    }
    return 1;
}

function run100() returns int {
    Options100 o = {};
    Extended100 e = {retries: 4};
    Shape100 s = new Square100();
    int|Err100 r = fail100(true);
    int k = r is SubErr100 ? 1 : 0;
    return configure100(retries = 5) + configure100(name = "x") + o.retries + extend100(1, total = 2)
        + e.retries + s.area() + k;
}

type Options101 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended101 record {|
    *Options101;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err101 distinct error;

type SubErr101 distinct Err101;

type Shape101 distinct object {
    function area() returns int;
};

class Square101 {
    *Shape101;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure101(*Options101 opts) returns int => opts.retries;

function extend101(int base, *Extended101 opts) returns int => base + opts.total;

function fail101(boolean b) returns int|Err101 {
    if b {
        return error SubErr101("x");
    }
    return 1;
}

function run101() returns int {
    Options101 o = {};
    Extended101 e = {retries: 4};
    Shape101 s = new Square101();
    int|Err101 r = fail101(true);
    int k = r is SubErr101 ? 1 : 0;
    return configure101(retries = 5) + configure101(name = "x") + o.retries + extend101(1, total = 2)
        + e.retries + s.area() + k;
}

type Options102 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended102 record {|
    *Options102;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err102 distinct error;

type SubErr102 distinct Err102;

type Shape102 distinct object {
    function area() returns int;
};

class Square102 {
    *Shape102;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure102(*Options102 opts) returns int => opts.retries;

function extend102(int base, *Extended102 opts) returns int => base + opts.total;

function fail102(boolean b) returns int|Err102 {
    if b {
        return error SubErr102("x");
    }
    return 1;
}

function run102() returns int {
    Options102 o = {};
    Extended102 e = {retries: 4};
    Shape102 s = new Square102();
    int|Err102 r = fail102(true);
    int k = r is SubErr102 ? 1 : 0;
    return configure102(retries = 5) + configure102(name = "x") + o.retries + extend102(1, total = 2)
        + e.retries + s.area() + k;
}

type Options103 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended103 record {|
    *Options103;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err103 distinct error;

type SubErr103 distinct Err103;

type Shape103 distinct object {
    function area() returns int;
};

class Square103 {
    *Shape103;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure103(*Options103 opts) returns int => opts.retries;

function extend103(int base, *Extended103 opts) returns int => base + opts.total;

function fail103(boolean b) returns int|Err103 {
    if b {
        return error SubErr103("x");
    }
    return 1;
}

function run103() returns int {
    Options103 o = {};
    Extended103 e = {retries: 4};
    Shape103 s = new Square103();
    int|Err103 r = fail103(true);
    int k = r is SubErr103 ? 1 : 0;
    return configure103(retries = 5) + configure103(name = "x") + o.retries + extend103(1, total = 2)
        + e.retries + s.area() + k;
}

type Options104 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended104 record {|
    *Options104;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err104 distinct error;

type SubErr104 distinct Err104;

type Shape104 distinct object {
    function area() returns int;
};

class Square104 {
    *Shape104;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure104(*Options104 opts) returns int => opts.retries;

function extend104(int base, *Extended104 opts) returns int => base + opts.total;

function fail104(boolean b) returns int|Err104 {
    if b {
        return error SubErr104("x");
    }
    return 1;
}

function run104() returns int {
    Options104 o = {};
    Extended104 e = {retries: 4};
    Shape104 s = new Square104();
    int|Err104 r = fail104(true);
    int k = r is SubErr104 ? 1 : 0;
    return configure104(retries = 5) + configure104(name = "x") + o.retries + extend104(1, total = 2)
        + e.retries + s.area() + k;
}

type Options105 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended105 record {|
    *Options105;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err105 distinct error;

type SubErr105 distinct Err105;

type Shape105 distinct object {
    function area() returns int;
};

class Square105 {
    *Shape105;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure105(*Options105 opts) returns int => opts.retries;

function extend105(int base, *Extended105 opts) returns int => base + opts.total;

function fail105(boolean b) returns int|Err105 {
    if b {
        return error SubErr105("x");
    }
    return 1;
}

function run105() returns int {
    Options105 o = {};
    Extended105 e = {retries: 4};
    Shape105 s = new Square105();
    int|Err105 r = fail105(true);
    int k = r is SubErr105 ? 1 : 0;
    return configure105(retries = 5) + configure105(name = "x") + o.retries + extend105(1, total = 2)
        + e.retries + s.area() + k;
}

type Options106 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended106 record {|
    *Options106;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err106 distinct error;

type SubErr106 distinct Err106;

type Shape106 distinct object {
    function area() returns int;
};

class Square106 {
    *Shape106;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure106(*Options106 opts) returns int => opts.retries;

function extend106(int base, *Extended106 opts) returns int => base + opts.total;

function fail106(boolean b) returns int|Err106 {
    if b {
        return error SubErr106("x");
    }
    return 1;
}

function run106() returns int {
    Options106 o = {};
    Extended106 e = {retries: 4};
    Shape106 s = new Square106();
    int|Err106 r = fail106(true);
    int k = r is SubErr106 ? 1 : 0;
    return configure106(retries = 5) + configure106(name = "x") + o.retries + extend106(1, total = 2)
        + e.retries + s.area() + k;
}

type Options107 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended107 record {|
    *Options107;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err107 distinct error;

type SubErr107 distinct Err107;

type Shape107 distinct object {
    function area() returns int;
};

class Square107 {
    *Shape107;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure107(*Options107 opts) returns int => opts.retries;

function extend107(int base, *Extended107 opts) returns int => base + opts.total;

function fail107(boolean b) returns int|Err107 {
    if b {
        return error SubErr107("x");
    }
    return 1;
}

function run107() returns int {
    Options107 o = {};
    Extended107 e = {retries: 4};
    Shape107 s = new Square107();
    int|Err107 r = fail107(true);
    int k = r is SubErr107 ? 1 : 0;
    return configure107(retries = 5) + configure107(name = "x") + o.retries + extend107(1, total = 2)
        + e.retries + s.area() + k;
}

type Options108 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended108 record {|
    *Options108;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err108 distinct error;

type SubErr108 distinct Err108;

type Shape108 distinct object {
    function area() returns int;
};

class Square108 {
    *Shape108;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure108(*Options108 opts) returns int => opts.retries;

function extend108(int base, *Extended108 opts) returns int => base + opts.total;

function fail108(boolean b) returns int|Err108 {
    if b {
        return error SubErr108("x");
    }
    return 1;
}

function run108() returns int {
    Options108 o = {};
    Extended108 e = {retries: 4};
    Shape108 s = new Square108();
    int|Err108 r = fail108(true);
    int k = r is SubErr108 ? 1 : 0;
    return configure108(retries = 5) + configure108(name = "x") + o.retries + extend108(1, total = 2)
        + e.retries + s.area() + k;
}

type Options109 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended109 record {|
    *Options109;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err109 distinct error;

type SubErr109 distinct Err109;

type Shape109 distinct object {
    function area() returns int;
};

class Square109 {
    *Shape109;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure109(*Options109 opts) returns int => opts.retries;

function extend109(int base, *Extended109 opts) returns int => base + opts.total;

function fail109(boolean b) returns int|Err109 {
    if b {
        return error SubErr109("x");
    }
    return 1;
}

function run109() returns int {
    Options109 o = {};
    Extended109 e = {retries: 4};
    Shape109 s = new Square109();
    int|Err109 r = fail109(true);
    int k = r is SubErr109 ? 1 : 0;
    return configure109(retries = 5) + configure109(name = "x") + o.retries + extend109(1, total = 2)
        + e.retries + s.area() + k;
}

type Options110 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended110 record {|
    *Options110;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err110 distinct error;

type SubErr110 distinct Err110;

type Shape110 distinct object {
    function area() returns int;
};

class Square110 {
    *Shape110;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure110(*Options110 opts) returns int => opts.retries;

function extend110(int base, *Extended110 opts) returns int => base + opts.total;

function fail110(boolean b) returns int|Err110 {
    if b {
        return error SubErr110("x");
    }
    return 1;
}

function run110() returns int {
    Options110 o = {};
    Extended110 e = {retries: 4};
    Shape110 s = new Square110();
    int|Err110 r = fail110(true);
    int k = r is SubErr110 ? 1 : 0;
    return configure110(retries = 5) + configure110(name = "x") + o.retries + extend110(1, total = 2)
        + e.retries + s.area() + k;
}

type Options111 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended111 record {|
    *Options111;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err111 distinct error;

type SubErr111 distinct Err111;

type Shape111 distinct object {
    function area() returns int;
};

class Square111 {
    *Shape111;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure111(*Options111 opts) returns int => opts.retries;

function extend111(int base, *Extended111 opts) returns int => base + opts.total;

function fail111(boolean b) returns int|Err111 {
    if b {
        return error SubErr111("x");
    }
    return 1;
}

function run111() returns int {
    Options111 o = {};
    Extended111 e = {retries: 4};
    Shape111 s = new Square111();
    int|Err111 r = fail111(true);
    int k = r is SubErr111 ? 1 : 0;
    return configure111(retries = 5) + configure111(name = "x") + o.retries + extend111(1, total = 2)
        + e.retries + s.area() + k;
}

type Options112 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended112 record {|
    *Options112;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err112 distinct error;

type SubErr112 distinct Err112;

type Shape112 distinct object {
    function area() returns int;
};

class Square112 {
    *Shape112;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure112(*Options112 opts) returns int => opts.retries;

function extend112(int base, *Extended112 opts) returns int => base + opts.total;

function fail112(boolean b) returns int|Err112 {
    if b {
        return error SubErr112("x");
    }
    return 1;
}

function run112() returns int {
    Options112 o = {};
    Extended112 e = {retries: 4};
    Shape112 s = new Square112();
    int|Err112 r = fail112(true);
    int k = r is SubErr112 ? 1 : 0;
    return configure112(retries = 5) + configure112(name = "x") + o.retries + extend112(1, total = 2)
        + e.retries + s.area() + k;
}

type Options113 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended113 record {|
    *Options113;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err113 distinct error;

type SubErr113 distinct Err113;

type Shape113 distinct object {
    function area() returns int;
};

class Square113 {
    *Shape113;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure113(*Options113 opts) returns int => opts.retries;

function extend113(int base, *Extended113 opts) returns int => base + opts.total;

function fail113(boolean b) returns int|Err113 {
    if b {
        return error SubErr113("x");
    }
    return 1;
}

function run113() returns int {
    Options113 o = {};
    Extended113 e = {retries: 4};
    Shape113 s = new Square113();
    int|Err113 r = fail113(true);
    int k = r is SubErr113 ? 1 : 0;
    return configure113(retries = 5) + configure113(name = "x") + o.retries + extend113(1, total = 2)
        + e.retries + s.area() + k;
}

type Options114 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended114 record {|
    *Options114;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err114 distinct error;

type SubErr114 distinct Err114;

type Shape114 distinct object {
    function area() returns int;
};

class Square114 {
    *Shape114;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure114(*Options114 opts) returns int => opts.retries;

function extend114(int base, *Extended114 opts) returns int => base + opts.total;

function fail114(boolean b) returns int|Err114 {
    if b {
        return error SubErr114("x");
    }
    return 1;
}

function run114() returns int {
    Options114 o = {};
    Extended114 e = {retries: 4};
    Shape114 s = new Square114();
    int|Err114 r = fail114(true);
    int k = r is SubErr114 ? 1 : 0;
    return configure114(retries = 5) + configure114(name = "x") + o.retries + extend114(1, total = 2)
        + e.retries + s.area() + k;
}

type Options115 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended115 record {|
    *Options115;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err115 distinct error;

type SubErr115 distinct Err115;

type Shape115 distinct object {
    function area() returns int;
};

class Square115 {
    *Shape115;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure115(*Options115 opts) returns int => opts.retries;

function extend115(int base, *Extended115 opts) returns int => base + opts.total;

function fail115(boolean b) returns int|Err115 {
    if b {
        return error SubErr115("x");
    }
    return 1;
}

function run115() returns int {
    Options115 o = {};
    Extended115 e = {retries: 4};
    Shape115 s = new Square115();
    int|Err115 r = fail115(true);
    int k = r is SubErr115 ? 1 : 0;
    return configure115(retries = 5) + configure115(name = "x") + o.retries + extend115(1, total = 2)
        + e.retries + s.area() + k;
}

type Options116 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended116 record {|
    *Options116;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err116 distinct error;

type SubErr116 distinct Err116;

type Shape116 distinct object {
    function area() returns int;
};

class Square116 {
    *Shape116;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure116(*Options116 opts) returns int => opts.retries;

function extend116(int base, *Extended116 opts) returns int => base + opts.total;

function fail116(boolean b) returns int|Err116 {
    if b {
        return error SubErr116("x");
    }
    return 1;
}

function run116() returns int {
    Options116 o = {};
    Extended116 e = {retries: 4};
    Shape116 s = new Square116();
    int|Err116 r = fail116(true);
    int k = r is SubErr116 ? 1 : 0;
    return configure116(retries = 5) + configure116(name = "x") + o.retries + extend116(1, total = 2)
        + e.retries + s.area() + k;
}

type Options117 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended117 record {|
    *Options117;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err117 distinct error;

type SubErr117 distinct Err117;

type Shape117 distinct object {
    function area() returns int;
};

class Square117 {
    *Shape117;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure117(*Options117 opts) returns int => opts.retries;

function extend117(int base, *Extended117 opts) returns int => base + opts.total;

function fail117(boolean b) returns int|Err117 {
    if b {
        return error SubErr117("x");
    }
    return 1;
}

function run117() returns int {
    Options117 o = {};
    Extended117 e = {retries: 4};
    Shape117 s = new Square117();
    int|Err117 r = fail117(true);
    int k = r is SubErr117 ? 1 : 0;
    return configure117(retries = 5) + configure117(name = "x") + o.retries + extend117(1, total = 2)
        + e.retries + s.area() + k;
}

type Options118 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended118 record {|
    *Options118;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err118 distinct error;

type SubErr118 distinct Err118;

type Shape118 distinct object {
    function area() returns int;
};

class Square118 {
    *Shape118;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure118(*Options118 opts) returns int => opts.retries;

function extend118(int base, *Extended118 opts) returns int => base + opts.total;

function fail118(boolean b) returns int|Err118 {
    if b {
        return error SubErr118("x");
    }
    return 1;
}

function run118() returns int {
    Options118 o = {};
    Extended118 e = {retries: 4};
    Shape118 s = new Square118();
    int|Err118 r = fail118(true);
    int k = r is SubErr118 ? 1 : 0;
    return configure118(retries = 5) + configure118(name = "x") + o.retries + extend118(1, total = 2)
        + e.retries + s.area() + k;
}

type Options119 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended119 record {|
    *Options119;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err119 distinct error;

type SubErr119 distinct Err119;

type Shape119 distinct object {
    function area() returns int;
};

class Square119 {
    *Shape119;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure119(*Options119 opts) returns int => opts.retries;

function extend119(int base, *Extended119 opts) returns int => base + opts.total;

function fail119(boolean b) returns int|Err119 {
    if b {
        return error SubErr119("x");
    }
    return 1;
}

function run119() returns int {
    Options119 o = {};
    Extended119 e = {retries: 4};
    Shape119 s = new Square119();
    int|Err119 r = fail119(true);
    int k = r is SubErr119 ? 1 : 0;
    return configure119(retries = 5) + configure119(name = "x") + o.retries + extend119(1, total = 2)
        + e.retries + s.area() + k;
}

type Options120 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended120 record {|
    *Options120;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err120 distinct error;

type SubErr120 distinct Err120;

type Shape120 distinct object {
    function area() returns int;
};

class Square120 {
    *Shape120;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure120(*Options120 opts) returns int => opts.retries;

function extend120(int base, *Extended120 opts) returns int => base + opts.total;

function fail120(boolean b) returns int|Err120 {
    if b {
        return error SubErr120("x");
    }
    return 1;
}

function run120() returns int {
    Options120 o = {};
    Extended120 e = {retries: 4};
    Shape120 s = new Square120();
    int|Err120 r = fail120(true);
    int k = r is SubErr120 ? 1 : 0;
    return configure120(retries = 5) + configure120(name = "x") + o.retries + extend120(1, total = 2)
        + e.retries + s.area() + k;
}

type Options121 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended121 record {|
    *Options121;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err121 distinct error;

type SubErr121 distinct Err121;

type Shape121 distinct object {
    function area() returns int;
};

class Square121 {
    *Shape121;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure121(*Options121 opts) returns int => opts.retries;

function extend121(int base, *Extended121 opts) returns int => base + opts.total;

function fail121(boolean b) returns int|Err121 {
    if b {
        return error SubErr121("x");
    }
    return 1;
}

function run121() returns int {
    Options121 o = {};
    Extended121 e = {retries: 4};
    Shape121 s = new Square121();
    int|Err121 r = fail121(true);
    int k = r is SubErr121 ? 1 : 0;
    return configure121(retries = 5) + configure121(name = "x") + o.retries + extend121(1, total = 2)
        + e.retries + s.area() + k;
}

type Options122 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended122 record {|
    *Options122;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err122 distinct error;

type SubErr122 distinct Err122;

type Shape122 distinct object {
    function area() returns int;
};

class Square122 {
    *Shape122;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure122(*Options122 opts) returns int => opts.retries;

function extend122(int base, *Extended122 opts) returns int => base + opts.total;

function fail122(boolean b) returns int|Err122 {
    if b {
        return error SubErr122("x");
    }
    return 1;
}

function run122() returns int {
    Options122 o = {};
    Extended122 e = {retries: 4};
    Shape122 s = new Square122();
    int|Err122 r = fail122(true);
    int k = r is SubErr122 ? 1 : 0;
    return configure122(retries = 5) + configure122(name = "x") + o.retries + extend122(1, total = 2)
        + e.retries + s.area() + k;
}

type Options123 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended123 record {|
    *Options123;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err123 distinct error;

type SubErr123 distinct Err123;

type Shape123 distinct object {
    function area() returns int;
};

class Square123 {
    *Shape123;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure123(*Options123 opts) returns int => opts.retries;

function extend123(int base, *Extended123 opts) returns int => base + opts.total;

function fail123(boolean b) returns int|Err123 {
    if b {
        return error SubErr123("x");
    }
    return 1;
}

function run123() returns int {
    Options123 o = {};
    Extended123 e = {retries: 4};
    Shape123 s = new Square123();
    int|Err123 r = fail123(true);
    int k = r is SubErr123 ? 1 : 0;
    return configure123(retries = 5) + configure123(name = "x") + o.retries + extend123(1, total = 2)
        + e.retries + s.area() + k;
}

type Options124 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended124 record {|
    *Options124;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err124 distinct error;

type SubErr124 distinct Err124;

type Shape124 distinct object {
    function area() returns int;
};

class Square124 {
    *Shape124;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure124(*Options124 opts) returns int => opts.retries;

function extend124(int base, *Extended124 opts) returns int => base + opts.total;

function fail124(boolean b) returns int|Err124 {
    if b {
        return error SubErr124("x");
    }
    return 1;
}

function run124() returns int {
    Options124 o = {};
    Extended124 e = {retries: 4};
    Shape124 s = new Square124();
    int|Err124 r = fail124(true);
    int k = r is SubErr124 ? 1 : 0;
    return configure124(retries = 5) + configure124(name = "x") + o.retries + extend124(1, total = 2)
        + e.retries + s.area() + k;
}

type Options125 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended125 record {|
    *Options125;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err125 distinct error;

type SubErr125 distinct Err125;

type Shape125 distinct object {
    function area() returns int;
};

class Square125 {
    *Shape125;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure125(*Options125 opts) returns int => opts.retries;

function extend125(int base, *Extended125 opts) returns int => base + opts.total;

function fail125(boolean b) returns int|Err125 {
    if b {
        return error SubErr125("x");
    }
    return 1;
}

function run125() returns int {
    Options125 o = {};
    Extended125 e = {retries: 4};
    Shape125 s = new Square125();
    int|Err125 r = fail125(true);
    int k = r is SubErr125 ? 1 : 0;
    return configure125(retries = 5) + configure125(name = "x") + o.retries + extend125(1, total = 2)
        + e.retries + s.area() + k;
}

type Options126 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended126 record {|
    *Options126;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err126 distinct error;

type SubErr126 distinct Err126;

type Shape126 distinct object {
    function area() returns int;
};

class Square126 {
    *Shape126;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure126(*Options126 opts) returns int => opts.retries;

function extend126(int base, *Extended126 opts) returns int => base + opts.total;

function fail126(boolean b) returns int|Err126 {
    if b {
        return error SubErr126("x");
    }
    return 1;
}

function run126() returns int {
    Options126 o = {};
    Extended126 e = {retries: 4};
    Shape126 s = new Square126();
    int|Err126 r = fail126(true);
    int k = r is SubErr126 ? 1 : 0;
    return configure126(retries = 5) + configure126(name = "x") + o.retries + extend126(1, total = 2)
        + e.retries + s.area() + k;
}

type Options127 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended127 record {|
    *Options127;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err127 distinct error;

type SubErr127 distinct Err127;

type Shape127 distinct object {
    function area() returns int;
};

class Square127 {
    *Shape127;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure127(*Options127 opts) returns int => opts.retries;

function extend127(int base, *Extended127 opts) returns int => base + opts.total;

function fail127(boolean b) returns int|Err127 {
    if b {
        return error SubErr127("x");
    }
    return 1;
}

function run127() returns int {
    Options127 o = {};
    Extended127 e = {retries: 4};
    Shape127 s = new Square127();
    int|Err127 r = fail127(true);
    int k = r is SubErr127 ? 1 : 0;
    return configure127(retries = 5) + configure127(name = "x") + o.retries + extend127(1, total = 2)
        + e.retries + s.area() + k;
}

type Options128 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended128 record {|
    *Options128;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err128 distinct error;

type SubErr128 distinct Err128;

type Shape128 distinct object {
    function area() returns int;
};

class Square128 {
    *Shape128;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure128(*Options128 opts) returns int => opts.retries;

function extend128(int base, *Extended128 opts) returns int => base + opts.total;

function fail128(boolean b) returns int|Err128 {
    if b {
        return error SubErr128("x");
    }
    return 1;
}

function run128() returns int {
    Options128 o = {};
    Extended128 e = {retries: 4};
    Shape128 s = new Square128();
    int|Err128 r = fail128(true);
    int k = r is SubErr128 ? 1 : 0;
    return configure128(retries = 5) + configure128(name = "x") + o.retries + extend128(1, total = 2)
        + e.retries + s.area() + k;
}

type Options129 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended129 record {|
    *Options129;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err129 distinct error;

type SubErr129 distinct Err129;

type Shape129 distinct object {
    function area() returns int;
};

class Square129 {
    *Shape129;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure129(*Options129 opts) returns int => opts.retries;

function extend129(int base, *Extended129 opts) returns int => base + opts.total;

function fail129(boolean b) returns int|Err129 {
    if b {
        return error SubErr129("x");
    }
    return 1;
}

function run129() returns int {
    Options129 o = {};
    Extended129 e = {retries: 4};
    Shape129 s = new Square129();
    int|Err129 r = fail129(true);
    int k = r is SubErr129 ? 1 : 0;
    return configure129(retries = 5) + configure129(name = "x") + o.retries + extend129(1, total = 2)
        + e.retries + s.area() + k;
}

type Options130 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended130 record {|
    *Options130;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err130 distinct error;

type SubErr130 distinct Err130;

type Shape130 distinct object {
    function area() returns int;
};

class Square130 {
    *Shape130;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure130(*Options130 opts) returns int => opts.retries;

function extend130(int base, *Extended130 opts) returns int => base + opts.total;

function fail130(boolean b) returns int|Err130 {
    if b {
        return error SubErr130("x");
    }
    return 1;
}

function run130() returns int {
    Options130 o = {};
    Extended130 e = {retries: 4};
    Shape130 s = new Square130();
    int|Err130 r = fail130(true);
    int k = r is SubErr130 ? 1 : 0;
    return configure130(retries = 5) + configure130(name = "x") + o.retries + extend130(1, total = 2)
        + e.retries + s.area() + k;
}

type Options131 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended131 record {|
    *Options131;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err131 distinct error;

type SubErr131 distinct Err131;

type Shape131 distinct object {
    function area() returns int;
};

class Square131 {
    *Shape131;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure131(*Options131 opts) returns int => opts.retries;

function extend131(int base, *Extended131 opts) returns int => base + opts.total;

function fail131(boolean b) returns int|Err131 {
    if b {
        return error SubErr131("x");
    }
    return 1;
}

function run131() returns int {
    Options131 o = {};
    Extended131 e = {retries: 4};
    Shape131 s = new Square131();
    int|Err131 r = fail131(true);
    int k = r is SubErr131 ? 1 : 0;
    return configure131(retries = 5) + configure131(name = "x") + o.retries + extend131(1, total = 2)
        + e.retries + s.area() + k;
}

type Options132 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended132 record {|
    *Options132;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err132 distinct error;

type SubErr132 distinct Err132;

type Shape132 distinct object {
    function area() returns int;
};

class Square132 {
    *Shape132;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure132(*Options132 opts) returns int => opts.retries;

function extend132(int base, *Extended132 opts) returns int => base + opts.total;

function fail132(boolean b) returns int|Err132 {
    if b {
        return error SubErr132("x");
    }
    return 1;
}

function run132() returns int {
    Options132 o = {};
    Extended132 e = {retries: 4};
    Shape132 s = new Square132();
    int|Err132 r = fail132(true);
    int k = r is SubErr132 ? 1 : 0;
    return configure132(retries = 5) + configure132(name = "x") + o.retries + extend132(1, total = 2)
        + e.retries + s.area() + k;
}

type Options133 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended133 record {|
    *Options133;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err133 distinct error;

type SubErr133 distinct Err133;

type Shape133 distinct object {
    function area() returns int;
};

class Square133 {
    *Shape133;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure133(*Options133 opts) returns int => opts.retries;

function extend133(int base, *Extended133 opts) returns int => base + opts.total;

function fail133(boolean b) returns int|Err133 {
    if b {
        return error SubErr133("x");
    }
    return 1;
}

function run133() returns int {
    Options133 o = {};
    Extended133 e = {retries: 4};
    Shape133 s = new Square133();
    int|Err133 r = fail133(true);
    int k = r is SubErr133 ? 1 : 0;
    return configure133(retries = 5) + configure133(name = "x") + o.retries + extend133(1, total = 2)
        + e.retries + s.area() + k;
}

type Options134 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended134 record {|
    *Options134;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err134 distinct error;

type SubErr134 distinct Err134;

type Shape134 distinct object {
    function area() returns int;
};

class Square134 {
    *Shape134;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure134(*Options134 opts) returns int => opts.retries;

function extend134(int base, *Extended134 opts) returns int => base + opts.total;

function fail134(boolean b) returns int|Err134 {
    if b {
        return error SubErr134("x");
    }
    return 1;
}

function run134() returns int {
    Options134 o = {};
    Extended134 e = {retries: 4};
    Shape134 s = new Square134();
    int|Err134 r = fail134(true);
    int k = r is SubErr134 ? 1 : 0;
    return configure134(retries = 5) + configure134(name = "x") + o.retries + extend134(1, total = 2)
        + e.retries + s.area() + k;
}

type Options135 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended135 record {|
    *Options135;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err135 distinct error;

type SubErr135 distinct Err135;

type Shape135 distinct object {
    function area() returns int;
};

class Square135 {
    *Shape135;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure135(*Options135 opts) returns int => opts.retries;

function extend135(int base, *Extended135 opts) returns int => base + opts.total;

function fail135(boolean b) returns int|Err135 {
    if b {
        return error SubErr135("x");
    }
    return 1;
}

function run135() returns int {
    Options135 o = {};
    Extended135 e = {retries: 4};
    Shape135 s = new Square135();
    int|Err135 r = fail135(true);
    int k = r is SubErr135 ? 1 : 0;
    return configure135(retries = 5) + configure135(name = "x") + o.retries + extend135(1, total = 2)
        + e.retries + s.area() + k;
}

type Options136 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended136 record {|
    *Options136;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err136 distinct error;

type SubErr136 distinct Err136;

type Shape136 distinct object {
    function area() returns int;
};

class Square136 {
    *Shape136;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure136(*Options136 opts) returns int => opts.retries;

function extend136(int base, *Extended136 opts) returns int => base + opts.total;

function fail136(boolean b) returns int|Err136 {
    if b {
        return error SubErr136("x");
    }
    return 1;
}

function run136() returns int {
    Options136 o = {};
    Extended136 e = {retries: 4};
    Shape136 s = new Square136();
    int|Err136 r = fail136(true);
    int k = r is SubErr136 ? 1 : 0;
    return configure136(retries = 5) + configure136(name = "x") + o.retries + extend136(1, total = 2)
        + e.retries + s.area() + k;
}

type Options137 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended137 record {|
    *Options137;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err137 distinct error;

type SubErr137 distinct Err137;

type Shape137 distinct object {
    function area() returns int;
};

class Square137 {
    *Shape137;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure137(*Options137 opts) returns int => opts.retries;

function extend137(int base, *Extended137 opts) returns int => base + opts.total;

function fail137(boolean b) returns int|Err137 {
    if b {
        return error SubErr137("x");
    }
    return 1;
}

function run137() returns int {
    Options137 o = {};
    Extended137 e = {retries: 4};
    Shape137 s = new Square137();
    int|Err137 r = fail137(true);
    int k = r is SubErr137 ? 1 : 0;
    return configure137(retries = 5) + configure137(name = "x") + o.retries + extend137(1, total = 2)
        + e.retries + s.area() + k;
}

type Options138 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended138 record {|
    *Options138;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err138 distinct error;

type SubErr138 distinct Err138;

type Shape138 distinct object {
    function area() returns int;
};

class Square138 {
    *Shape138;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure138(*Options138 opts) returns int => opts.retries;

function extend138(int base, *Extended138 opts) returns int => base + opts.total;

function fail138(boolean b) returns int|Err138 {
    if b {
        return error SubErr138("x");
    }
    return 1;
}

function run138() returns int {
    Options138 o = {};
    Extended138 e = {retries: 4};
    Shape138 s = new Square138();
    int|Err138 r = fail138(true);
    int k = r is SubErr138 ? 1 : 0;
    return configure138(retries = 5) + configure138(name = "x") + o.retries + extend138(1, total = 2)
        + e.retries + s.area() + k;
}

type Options139 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended139 record {|
    *Options139;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err139 distinct error;

type SubErr139 distinct Err139;

type Shape139 distinct object {
    function area() returns int;
};

class Square139 {
    *Shape139;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure139(*Options139 opts) returns int => opts.retries;

function extend139(int base, *Extended139 opts) returns int => base + opts.total;

function fail139(boolean b) returns int|Err139 {
    if b {
        return error SubErr139("x");
    }
    return 1;
}

function run139() returns int {
    Options139 o = {};
    Extended139 e = {retries: 4};
    Shape139 s = new Square139();
    int|Err139 r = fail139(true);
    int k = r is SubErr139 ? 1 : 0;
    return configure139(retries = 5) + configure139(name = "x") + o.retries + extend139(1, total = 2)
        + e.retries + s.area() + k;
}

type Options140 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended140 record {|
    *Options140;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err140 distinct error;

type SubErr140 distinct Err140;

type Shape140 distinct object {
    function area() returns int;
};

class Square140 {
    *Shape140;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure140(*Options140 opts) returns int => opts.retries;

function extend140(int base, *Extended140 opts) returns int => base + opts.total;

function fail140(boolean b) returns int|Err140 {
    if b {
        return error SubErr140("x");
    }
    return 1;
}

function run140() returns int {
    Options140 o = {};
    Extended140 e = {retries: 4};
    Shape140 s = new Square140();
    int|Err140 r = fail140(true);
    int k = r is SubErr140 ? 1 : 0;
    return configure140(retries = 5) + configure140(name = "x") + o.retries + extend140(1, total = 2)
        + e.retries + s.area() + k;
}

type Options141 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended141 record {|
    *Options141;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err141 distinct error;

type SubErr141 distinct Err141;

type Shape141 distinct object {
    function area() returns int;
};

class Square141 {
    *Shape141;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure141(*Options141 opts) returns int => opts.retries;

function extend141(int base, *Extended141 opts) returns int => base + opts.total;

function fail141(boolean b) returns int|Err141 {
    if b {
        return error SubErr141("x");
    }
    return 1;
}

function run141() returns int {
    Options141 o = {};
    Extended141 e = {retries: 4};
    Shape141 s = new Square141();
    int|Err141 r = fail141(true);
    int k = r is SubErr141 ? 1 : 0;
    return configure141(retries = 5) + configure141(name = "x") + o.retries + extend141(1, total = 2)
        + e.retries + s.area() + k;
}

type Options142 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended142 record {|
    *Options142;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err142 distinct error;

type SubErr142 distinct Err142;

type Shape142 distinct object {
    function area() returns int;
};

class Square142 {
    *Shape142;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure142(*Options142 opts) returns int => opts.retries;

function extend142(int base, *Extended142 opts) returns int => base + opts.total;

function fail142(boolean b) returns int|Err142 {
    if b {
        return error SubErr142("x");
    }
    return 1;
}

function run142() returns int {
    Options142 o = {};
    Extended142 e = {retries: 4};
    Shape142 s = new Square142();
    int|Err142 r = fail142(true);
    int k = r is SubErr142 ? 1 : 0;
    return configure142(retries = 5) + configure142(name = "x") + o.retries + extend142(1, total = 2)
        + e.retries + s.area() + k;
}

type Options143 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended143 record {|
    *Options143;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err143 distinct error;

type SubErr143 distinct Err143;

type Shape143 distinct object {
    function area() returns int;
};

class Square143 {
    *Shape143;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure143(*Options143 opts) returns int => opts.retries;

function extend143(int base, *Extended143 opts) returns int => base + opts.total;

function fail143(boolean b) returns int|Err143 {
    if b {
        return error SubErr143("x");
    }
    return 1;
}

function run143() returns int {
    Options143 o = {};
    Extended143 e = {retries: 4};
    Shape143 s = new Square143();
    int|Err143 r = fail143(true);
    int k = r is SubErr143 ? 1 : 0;
    return configure143(retries = 5) + configure143(name = "x") + o.retries + extend143(1, total = 2)
        + e.retries + s.area() + k;
}

type Options144 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended144 record {|
    *Options144;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err144 distinct error;

type SubErr144 distinct Err144;

type Shape144 distinct object {
    function area() returns int;
};

class Square144 {
    *Shape144;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure144(*Options144 opts) returns int => opts.retries;

function extend144(int base, *Extended144 opts) returns int => base + opts.total;

function fail144(boolean b) returns int|Err144 {
    if b {
        return error SubErr144("x");
    }
    return 1;
}

function run144() returns int {
    Options144 o = {};
    Extended144 e = {retries: 4};
    Shape144 s = new Square144();
    int|Err144 r = fail144(true);
    int k = r is SubErr144 ? 1 : 0;
    return configure144(retries = 5) + configure144(name = "x") + o.retries + extend144(1, total = 2)
        + e.retries + s.area() + k;
}

type Options145 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended145 record {|
    *Options145;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err145 distinct error;

type SubErr145 distinct Err145;

type Shape145 distinct object {
    function area() returns int;
};

class Square145 {
    *Shape145;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure145(*Options145 opts) returns int => opts.retries;

function extend145(int base, *Extended145 opts) returns int => base + opts.total;

function fail145(boolean b) returns int|Err145 {
    if b {
        return error SubErr145("x");
    }
    return 1;
}

function run145() returns int {
    Options145 o = {};
    Extended145 e = {retries: 4};
    Shape145 s = new Square145();
    int|Err145 r = fail145(true);
    int k = r is SubErr145 ? 1 : 0;
    return configure145(retries = 5) + configure145(name = "x") + o.retries + extend145(1, total = 2)
        + e.retries + s.area() + k;
}

type Options146 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended146 record {|
    *Options146;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err146 distinct error;

type SubErr146 distinct Err146;

type Shape146 distinct object {
    function area() returns int;
};

class Square146 {
    *Shape146;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure146(*Options146 opts) returns int => opts.retries;

function extend146(int base, *Extended146 opts) returns int => base + opts.total;

function fail146(boolean b) returns int|Err146 {
    if b {
        return error SubErr146("x");
    }
    return 1;
}

function run146() returns int {
    Options146 o = {};
    Extended146 e = {retries: 4};
    Shape146 s = new Square146();
    int|Err146 r = fail146(true);
    int k = r is SubErr146 ? 1 : 0;
    return configure146(retries = 5) + configure146(name = "x") + o.retries + extend146(1, total = 2)
        + e.retries + s.area() + k;
}

type Options147 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended147 record {|
    *Options147;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err147 distinct error;

type SubErr147 distinct Err147;

type Shape147 distinct object {
    function area() returns int;
};

class Square147 {
    *Shape147;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure147(*Options147 opts) returns int => opts.retries;

function extend147(int base, *Extended147 opts) returns int => base + opts.total;

function fail147(boolean b) returns int|Err147 {
    if b {
        return error SubErr147("x");
    }
    return 1;
}

function run147() returns int {
    Options147 o = {};
    Extended147 e = {retries: 4};
    Shape147 s = new Square147();
    int|Err147 r = fail147(true);
    int k = r is SubErr147 ? 1 : 0;
    return configure147(retries = 5) + configure147(name = "x") + o.retries + extend147(1, total = 2)
        + e.retries + s.area() + k;
}

type Options148 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended148 record {|
    *Options148;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err148 distinct error;

type SubErr148 distinct Err148;

type Shape148 distinct object {
    function area() returns int;
};

class Square148 {
    *Shape148;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure148(*Options148 opts) returns int => opts.retries;

function extend148(int base, *Extended148 opts) returns int => base + opts.total;

function fail148(boolean b) returns int|Err148 {
    if b {
        return error SubErr148("x");
    }
    return 1;
}

function run148() returns int {
    Options148 o = {};
    Extended148 e = {retries: 4};
    Shape148 s = new Square148();
    int|Err148 r = fail148(true);
    int k = r is SubErr148 ? 1 : 0;
    return configure148(retries = 5) + configure148(name = "x") + o.retries + extend148(1, total = 2)
        + e.retries + s.area() + k;
}

type Options149 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended149 record {|
    *Options149;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err149 distinct error;

type SubErr149 distinct Err149;

type Shape149 distinct object {
    function area() returns int;
};

class Square149 {
    *Shape149;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure149(*Options149 opts) returns int => opts.retries;

function extend149(int base, *Extended149 opts) returns int => base + opts.total;

function fail149(boolean b) returns int|Err149 {
    if b {
        return error SubErr149("x");
    }
    return 1;
}

function run149() returns int {
    Options149 o = {};
    Extended149 e = {retries: 4};
    Shape149 s = new Square149();
    int|Err149 r = fail149(true);
    int k = r is SubErr149 ? 1 : 0;
    return configure149(retries = 5) + configure149(name = "x") + o.retries + extend149(1, total = 2)
        + e.retries + s.area() + k;
}

type Options150 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended150 record {|
    *Options150;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err150 distinct error;

type SubErr150 distinct Err150;

type Shape150 distinct object {
    function area() returns int;
};

class Square150 {
    *Shape150;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure150(*Options150 opts) returns int => opts.retries;

function extend150(int base, *Extended150 opts) returns int => base + opts.total;

function fail150(boolean b) returns int|Err150 {
    if b {
        return error SubErr150("x");
    }
    return 1;
}

function run150() returns int {
    Options150 o = {};
    Extended150 e = {retries: 4};
    Shape150 s = new Square150();
    int|Err150 r = fail150(true);
    int k = r is SubErr150 ? 1 : 0;
    return configure150(retries = 5) + configure150(name = "x") + o.retries + extend150(1, total = 2)
        + e.retries + s.area() + k;
}

type Options151 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended151 record {|
    *Options151;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err151 distinct error;

type SubErr151 distinct Err151;

type Shape151 distinct object {
    function area() returns int;
};

class Square151 {
    *Shape151;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure151(*Options151 opts) returns int => opts.retries;

function extend151(int base, *Extended151 opts) returns int => base + opts.total;

function fail151(boolean b) returns int|Err151 {
    if b {
        return error SubErr151("x");
    }
    return 1;
}

function run151() returns int {
    Options151 o = {};
    Extended151 e = {retries: 4};
    Shape151 s = new Square151();
    int|Err151 r = fail151(true);
    int k = r is SubErr151 ? 1 : 0;
    return configure151(retries = 5) + configure151(name = "x") + o.retries + extend151(1, total = 2)
        + e.retries + s.area() + k;
}

type Options152 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended152 record {|
    *Options152;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err152 distinct error;

type SubErr152 distinct Err152;

type Shape152 distinct object {
    function area() returns int;
};

class Square152 {
    *Shape152;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure152(*Options152 opts) returns int => opts.retries;

function extend152(int base, *Extended152 opts) returns int => base + opts.total;

function fail152(boolean b) returns int|Err152 {
    if b {
        return error SubErr152("x");
    }
    return 1;
}

function run152() returns int {
    Options152 o = {};
    Extended152 e = {retries: 4};
    Shape152 s = new Square152();
    int|Err152 r = fail152(true);
    int k = r is SubErr152 ? 1 : 0;
    return configure152(retries = 5) + configure152(name = "x") + o.retries + extend152(1, total = 2)
        + e.retries + s.area() + k;
}

type Options153 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended153 record {|
    *Options153;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err153 distinct error;

type SubErr153 distinct Err153;

type Shape153 distinct object {
    function area() returns int;
};

class Square153 {
    *Shape153;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure153(*Options153 opts) returns int => opts.retries;

function extend153(int base, *Extended153 opts) returns int => base + opts.total;

function fail153(boolean b) returns int|Err153 {
    if b {
        return error SubErr153("x");
    }
    return 1;
}

function run153() returns int {
    Options153 o = {};
    Extended153 e = {retries: 4};
    Shape153 s = new Square153();
    int|Err153 r = fail153(true);
    int k = r is SubErr153 ? 1 : 0;
    return configure153(retries = 5) + configure153(name = "x") + o.retries + extend153(1, total = 2)
        + e.retries + s.area() + k;
}

type Options154 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended154 record {|
    *Options154;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err154 distinct error;

type SubErr154 distinct Err154;

type Shape154 distinct object {
    function area() returns int;
};

class Square154 {
    *Shape154;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure154(*Options154 opts) returns int => opts.retries;

function extend154(int base, *Extended154 opts) returns int => base + opts.total;

function fail154(boolean b) returns int|Err154 {
    if b {
        return error SubErr154("x");
    }
    return 1;
}

function run154() returns int {
    Options154 o = {};
    Extended154 e = {retries: 4};
    Shape154 s = new Square154();
    int|Err154 r = fail154(true);
    int k = r is SubErr154 ? 1 : 0;
    return configure154(retries = 5) + configure154(name = "x") + o.retries + extend154(1, total = 2)
        + e.retries + s.area() + k;
}

type Options155 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended155 record {|
    *Options155;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err155 distinct error;

type SubErr155 distinct Err155;

type Shape155 distinct object {
    function area() returns int;
};

class Square155 {
    *Shape155;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure155(*Options155 opts) returns int => opts.retries;

function extend155(int base, *Extended155 opts) returns int => base + opts.total;

function fail155(boolean b) returns int|Err155 {
    if b {
        return error SubErr155("x");
    }
    return 1;
}

function run155() returns int {
    Options155 o = {};
    Extended155 e = {retries: 4};
    Shape155 s = new Square155();
    int|Err155 r = fail155(true);
    int k = r is SubErr155 ? 1 : 0;
    return configure155(retries = 5) + configure155(name = "x") + o.retries + extend155(1, total = 2)
        + e.retries + s.area() + k;
}

type Options156 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended156 record {|
    *Options156;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err156 distinct error;

type SubErr156 distinct Err156;

type Shape156 distinct object {
    function area() returns int;
};

class Square156 {
    *Shape156;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure156(*Options156 opts) returns int => opts.retries;

function extend156(int base, *Extended156 opts) returns int => base + opts.total;

function fail156(boolean b) returns int|Err156 {
    if b {
        return error SubErr156("x");
    }
    return 1;
}

function run156() returns int {
    Options156 o = {};
    Extended156 e = {retries: 4};
    Shape156 s = new Square156();
    int|Err156 r = fail156(true);
    int k = r is SubErr156 ? 1 : 0;
    return configure156(retries = 5) + configure156(name = "x") + o.retries + extend156(1, total = 2)
        + e.retries + s.area() + k;
}

type Options157 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended157 record {|
    *Options157;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err157 distinct error;

type SubErr157 distinct Err157;

type Shape157 distinct object {
    function area() returns int;
};

class Square157 {
    *Shape157;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure157(*Options157 opts) returns int => opts.retries;

function extend157(int base, *Extended157 opts) returns int => base + opts.total;

function fail157(boolean b) returns int|Err157 {
    if b {
        return error SubErr157("x");
    }
    return 1;
}

function run157() returns int {
    Options157 o = {};
    Extended157 e = {retries: 4};
    Shape157 s = new Square157();
    int|Err157 r = fail157(true);
    int k = r is SubErr157 ? 1 : 0;
    return configure157(retries = 5) + configure157(name = "x") + o.retries + extend157(1, total = 2)
        + e.retries + s.area() + k;
}

type Options158 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended158 record {|
    *Options158;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err158 distinct error;

type SubErr158 distinct Err158;

type Shape158 distinct object {
    function area() returns int;
};

class Square158 {
    *Shape158;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure158(*Options158 opts) returns int => opts.retries;

function extend158(int base, *Extended158 opts) returns int => base + opts.total;

function fail158(boolean b) returns int|Err158 {
    if b {
        return error SubErr158("x");
    }
    return 1;
}

function run158() returns int {
    Options158 o = {};
    Extended158 e = {retries: 4};
    Shape158 s = new Square158();
    int|Err158 r = fail158(true);
    int k = r is SubErr158 ? 1 : 0;
    return configure158(retries = 5) + configure158(name = "x") + o.retries + extend158(1, total = 2)
        + e.retries + s.area() + k;
}

type Options159 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended159 record {|
    *Options159;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err159 distinct error;

type SubErr159 distinct Err159;

type Shape159 distinct object {
    function area() returns int;
};

class Square159 {
    *Shape159;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure159(*Options159 opts) returns int => opts.retries;

function extend159(int base, *Extended159 opts) returns int => base + opts.total;

function fail159(boolean b) returns int|Err159 {
    if b {
        return error SubErr159("x");
    }
    return 1;
}

function run159() returns int {
    Options159 o = {};
    Extended159 e = {retries: 4};
    Shape159 s = new Square159();
    int|Err159 r = fail159(true);
    int k = r is SubErr159 ? 1 : 0;
    return configure159(retries = 5) + configure159(name = "x") + o.retries + extend159(1, total = 2)
        + e.retries + s.area() + k;
}

type Options160 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended160 record {|
    *Options160;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err160 distinct error;

type SubErr160 distinct Err160;

type Shape160 distinct object {
    function area() returns int;
};

class Square160 {
    *Shape160;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure160(*Options160 opts) returns int => opts.retries;

function extend160(int base, *Extended160 opts) returns int => base + opts.total;

function fail160(boolean b) returns int|Err160 {
    if b {
        return error SubErr160("x");
    }
    return 1;
}

function run160() returns int {
    Options160 o = {};
    Extended160 e = {retries: 4};
    Shape160 s = new Square160();
    int|Err160 r = fail160(true);
    int k = r is SubErr160 ? 1 : 0;
    return configure160(retries = 5) + configure160(name = "x") + o.retries + extend160(1, total = 2)
        + e.retries + s.area() + k;
}

type Options161 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended161 record {|
    *Options161;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err161 distinct error;

type SubErr161 distinct Err161;

type Shape161 distinct object {
    function area() returns int;
};

class Square161 {
    *Shape161;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure161(*Options161 opts) returns int => opts.retries;

function extend161(int base, *Extended161 opts) returns int => base + opts.total;

function fail161(boolean b) returns int|Err161 {
    if b {
        return error SubErr161("x");
    }
    return 1;
}

function run161() returns int {
    Options161 o = {};
    Extended161 e = {retries: 4};
    Shape161 s = new Square161();
    int|Err161 r = fail161(true);
    int k = r is SubErr161 ? 1 : 0;
    return configure161(retries = 5) + configure161(name = "x") + o.retries + extend161(1, total = 2)
        + e.retries + s.area() + k;
}

type Options162 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended162 record {|
    *Options162;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err162 distinct error;

type SubErr162 distinct Err162;

type Shape162 distinct object {
    function area() returns int;
};

class Square162 {
    *Shape162;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure162(*Options162 opts) returns int => opts.retries;

function extend162(int base, *Extended162 opts) returns int => base + opts.total;

function fail162(boolean b) returns int|Err162 {
    if b {
        return error SubErr162("x");
    }
    return 1;
}

function run162() returns int {
    Options162 o = {};
    Extended162 e = {retries: 4};
    Shape162 s = new Square162();
    int|Err162 r = fail162(true);
    int k = r is SubErr162 ? 1 : 0;
    return configure162(retries = 5) + configure162(name = "x") + o.retries + extend162(1, total = 2)
        + e.retries + s.area() + k;
}

type Options163 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended163 record {|
    *Options163;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err163 distinct error;

type SubErr163 distinct Err163;

type Shape163 distinct object {
    function area() returns int;
};

class Square163 {
    *Shape163;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure163(*Options163 opts) returns int => opts.retries;

function extend163(int base, *Extended163 opts) returns int => base + opts.total;

function fail163(boolean b) returns int|Err163 {
    if b {
        return error SubErr163("x");
    }
    return 1;
}

function run163() returns int {
    Options163 o = {};
    Extended163 e = {retries: 4};
    Shape163 s = new Square163();
    int|Err163 r = fail163(true);
    int k = r is SubErr163 ? 1 : 0;
    return configure163(retries = 5) + configure163(name = "x") + o.retries + extend163(1, total = 2)
        + e.retries + s.area() + k;
}

type Options164 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended164 record {|
    *Options164;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err164 distinct error;

type SubErr164 distinct Err164;

type Shape164 distinct object {
    function area() returns int;
};

class Square164 {
    *Shape164;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure164(*Options164 opts) returns int => opts.retries;

function extend164(int base, *Extended164 opts) returns int => base + opts.total;

function fail164(boolean b) returns int|Err164 {
    if b {
        return error SubErr164("x");
    }
    return 1;
}

function run164() returns int {
    Options164 o = {};
    Extended164 e = {retries: 4};
    Shape164 s = new Square164();
    int|Err164 r = fail164(true);
    int k = r is SubErr164 ? 1 : 0;
    return configure164(retries = 5) + configure164(name = "x") + o.retries + extend164(1, total = 2)
        + e.retries + s.area() + k;
}

type Options165 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended165 record {|
    *Options165;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err165 distinct error;

type SubErr165 distinct Err165;

type Shape165 distinct object {
    function area() returns int;
};

class Square165 {
    *Shape165;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure165(*Options165 opts) returns int => opts.retries;

function extend165(int base, *Extended165 opts) returns int => base + opts.total;

function fail165(boolean b) returns int|Err165 {
    if b {
        return error SubErr165("x");
    }
    return 1;
}

function run165() returns int {
    Options165 o = {};
    Extended165 e = {retries: 4};
    Shape165 s = new Square165();
    int|Err165 r = fail165(true);
    int k = r is SubErr165 ? 1 : 0;
    return configure165(retries = 5) + configure165(name = "x") + o.retries + extend165(1, total = 2)
        + e.retries + s.area() + k;
}

type Options166 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended166 record {|
    *Options166;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err166 distinct error;

type SubErr166 distinct Err166;

type Shape166 distinct object {
    function area() returns int;
};

class Square166 {
    *Shape166;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure166(*Options166 opts) returns int => opts.retries;

function extend166(int base, *Extended166 opts) returns int => base + opts.total;

function fail166(boolean b) returns int|Err166 {
    if b {
        return error SubErr166("x");
    }
    return 1;
}

function run166() returns int {
    Options166 o = {};
    Extended166 e = {retries: 4};
    Shape166 s = new Square166();
    int|Err166 r = fail166(true);
    int k = r is SubErr166 ? 1 : 0;
    return configure166(retries = 5) + configure166(name = "x") + o.retries + extend166(1, total = 2)
        + e.retries + s.area() + k;
}

type Options167 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended167 record {|
    *Options167;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err167 distinct error;

type SubErr167 distinct Err167;

type Shape167 distinct object {
    function area() returns int;
};

class Square167 {
    *Shape167;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure167(*Options167 opts) returns int => opts.retries;

function extend167(int base, *Extended167 opts) returns int => base + opts.total;

function fail167(boolean b) returns int|Err167 {
    if b {
        return error SubErr167("x");
    }
    return 1;
}

function run167() returns int {
    Options167 o = {};
    Extended167 e = {retries: 4};
    Shape167 s = new Square167();
    int|Err167 r = fail167(true);
    int k = r is SubErr167 ? 1 : 0;
    return configure167(retries = 5) + configure167(name = "x") + o.retries + extend167(1, total = 2)
        + e.retries + s.area() + k;
}

type Options168 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended168 record {|
    *Options168;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err168 distinct error;

type SubErr168 distinct Err168;

type Shape168 distinct object {
    function area() returns int;
};

class Square168 {
    *Shape168;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure168(*Options168 opts) returns int => opts.retries;

function extend168(int base, *Extended168 opts) returns int => base + opts.total;

function fail168(boolean b) returns int|Err168 {
    if b {
        return error SubErr168("x");
    }
    return 1;
}

function run168() returns int {
    Options168 o = {};
    Extended168 e = {retries: 4};
    Shape168 s = new Square168();
    int|Err168 r = fail168(true);
    int k = r is SubErr168 ? 1 : 0;
    return configure168(retries = 5) + configure168(name = "x") + o.retries + extend168(1, total = 2)
        + e.retries + s.area() + k;
}

type Options169 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended169 record {|
    *Options169;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err169 distinct error;

type SubErr169 distinct Err169;

type Shape169 distinct object {
    function area() returns int;
};

class Square169 {
    *Shape169;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure169(*Options169 opts) returns int => opts.retries;

function extend169(int base, *Extended169 opts) returns int => base + opts.total;

function fail169(boolean b) returns int|Err169 {
    if b {
        return error SubErr169("x");
    }
    return 1;
}

function run169() returns int {
    Options169 o = {};
    Extended169 e = {retries: 4};
    Shape169 s = new Square169();
    int|Err169 r = fail169(true);
    int k = r is SubErr169 ? 1 : 0;
    return configure169(retries = 5) + configure169(name = "x") + o.retries + extend169(1, total = 2)
        + e.retries + s.area() + k;
}

type Options170 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended170 record {|
    *Options170;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err170 distinct error;

type SubErr170 distinct Err170;

type Shape170 distinct object {
    function area() returns int;
};

class Square170 {
    *Shape170;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure170(*Options170 opts) returns int => opts.retries;

function extend170(int base, *Extended170 opts) returns int => base + opts.total;

function fail170(boolean b) returns int|Err170 {
    if b {
        return error SubErr170("x");
    }
    return 1;
}

function run170() returns int {
    Options170 o = {};
    Extended170 e = {retries: 4};
    Shape170 s = new Square170();
    int|Err170 r = fail170(true);
    int k = r is SubErr170 ? 1 : 0;
    return configure170(retries = 5) + configure170(name = "x") + o.retries + extend170(1, total = 2)
        + e.retries + s.area() + k;
}

type Options171 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended171 record {|
    *Options171;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err171 distinct error;

type SubErr171 distinct Err171;

type Shape171 distinct object {
    function area() returns int;
};

class Square171 {
    *Shape171;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure171(*Options171 opts) returns int => opts.retries;

function extend171(int base, *Extended171 opts) returns int => base + opts.total;

function fail171(boolean b) returns int|Err171 {
    if b {
        return error SubErr171("x");
    }
    return 1;
}

function run171() returns int {
    Options171 o = {};
    Extended171 e = {retries: 4};
    Shape171 s = new Square171();
    int|Err171 r = fail171(true);
    int k = r is SubErr171 ? 1 : 0;
    return configure171(retries = 5) + configure171(name = "x") + o.retries + extend171(1, total = 2)
        + e.retries + s.area() + k;
}

type Options172 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended172 record {|
    *Options172;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err172 distinct error;

type SubErr172 distinct Err172;

type Shape172 distinct object {
    function area() returns int;
};

class Square172 {
    *Shape172;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure172(*Options172 opts) returns int => opts.retries;

function extend172(int base, *Extended172 opts) returns int => base + opts.total;

function fail172(boolean b) returns int|Err172 {
    if b {
        return error SubErr172("x");
    }
    return 1;
}

function run172() returns int {
    Options172 o = {};
    Extended172 e = {retries: 4};
    Shape172 s = new Square172();
    int|Err172 r = fail172(true);
    int k = r is SubErr172 ? 1 : 0;
    return configure172(retries = 5) + configure172(name = "x") + o.retries + extend172(1, total = 2)
        + e.retries + s.area() + k;
}

type Options173 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended173 record {|
    *Options173;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err173 distinct error;

type SubErr173 distinct Err173;

type Shape173 distinct object {
    function area() returns int;
};

class Square173 {
    *Shape173;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure173(*Options173 opts) returns int => opts.retries;

function extend173(int base, *Extended173 opts) returns int => base + opts.total;

function fail173(boolean b) returns int|Err173 {
    if b {
        return error SubErr173("x");
    }
    return 1;
}

function run173() returns int {
    Options173 o = {};
    Extended173 e = {retries: 4};
    Shape173 s = new Square173();
    int|Err173 r = fail173(true);
    int k = r is SubErr173 ? 1 : 0;
    return configure173(retries = 5) + configure173(name = "x") + o.retries + extend173(1, total = 2)
        + e.retries + s.area() + k;
}

type Options174 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended174 record {|
    *Options174;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err174 distinct error;

type SubErr174 distinct Err174;

type Shape174 distinct object {
    function area() returns int;
};

class Square174 {
    *Shape174;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure174(*Options174 opts) returns int => opts.retries;

function extend174(int base, *Extended174 opts) returns int => base + opts.total;

function fail174(boolean b) returns int|Err174 {
    if b {
        return error SubErr174("x");
    }
    return 1;
}

function run174() returns int {
    Options174 o = {};
    Extended174 e = {retries: 4};
    Shape174 s = new Square174();
    int|Err174 r = fail174(true);
    int k = r is SubErr174 ? 1 : 0;
    return configure174(retries = 5) + configure174(name = "x") + o.retries + extend174(1, total = 2)
        + e.retries + s.area() + k;
}

type Options175 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended175 record {|
    *Options175;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err175 distinct error;

type SubErr175 distinct Err175;

type Shape175 distinct object {
    function area() returns int;
};

class Square175 {
    *Shape175;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure175(*Options175 opts) returns int => opts.retries;

function extend175(int base, *Extended175 opts) returns int => base + opts.total;

function fail175(boolean b) returns int|Err175 {
    if b {
        return error SubErr175("x");
    }
    return 1;
}

function run175() returns int {
    Options175 o = {};
    Extended175 e = {retries: 4};
    Shape175 s = new Square175();
    int|Err175 r = fail175(true);
    int k = r is SubErr175 ? 1 : 0;
    return configure175(retries = 5) + configure175(name = "x") + o.retries + extend175(1, total = 2)
        + e.retries + s.area() + k;
}

type Options176 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended176 record {|
    *Options176;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err176 distinct error;

type SubErr176 distinct Err176;

type Shape176 distinct object {
    function area() returns int;
};

class Square176 {
    *Shape176;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure176(*Options176 opts) returns int => opts.retries;

function extend176(int base, *Extended176 opts) returns int => base + opts.total;

function fail176(boolean b) returns int|Err176 {
    if b {
        return error SubErr176("x");
    }
    return 1;
}

function run176() returns int {
    Options176 o = {};
    Extended176 e = {retries: 4};
    Shape176 s = new Square176();
    int|Err176 r = fail176(true);
    int k = r is SubErr176 ? 1 : 0;
    return configure176(retries = 5) + configure176(name = "x") + o.retries + extend176(1, total = 2)
        + e.retries + s.area() + k;
}

type Options177 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended177 record {|
    *Options177;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err177 distinct error;

type SubErr177 distinct Err177;

type Shape177 distinct object {
    function area() returns int;
};

class Square177 {
    *Shape177;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure177(*Options177 opts) returns int => opts.retries;

function extend177(int base, *Extended177 opts) returns int => base + opts.total;

function fail177(boolean b) returns int|Err177 {
    if b {
        return error SubErr177("x");
    }
    return 1;
}

function run177() returns int {
    Options177 o = {};
    Extended177 e = {retries: 4};
    Shape177 s = new Square177();
    int|Err177 r = fail177(true);
    int k = r is SubErr177 ? 1 : 0;
    return configure177(retries = 5) + configure177(name = "x") + o.retries + extend177(1, total = 2)
        + e.retries + s.area() + k;
}

type Options178 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended178 record {|
    *Options178;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err178 distinct error;

type SubErr178 distinct Err178;

type Shape178 distinct object {
    function area() returns int;
};

class Square178 {
    *Shape178;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure178(*Options178 opts) returns int => opts.retries;

function extend178(int base, *Extended178 opts) returns int => base + opts.total;

function fail178(boolean b) returns int|Err178 {
    if b {
        return error SubErr178("x");
    }
    return 1;
}

function run178() returns int {
    Options178 o = {};
    Extended178 e = {retries: 4};
    Shape178 s = new Square178();
    int|Err178 r = fail178(true);
    int k = r is SubErr178 ? 1 : 0;
    return configure178(retries = 5) + configure178(name = "x") + o.retries + extend178(1, total = 2)
        + e.retries + s.area() + k;
}

type Options179 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended179 record {|
    *Options179;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err179 distinct error;

type SubErr179 distinct Err179;

type Shape179 distinct object {
    function area() returns int;
};

class Square179 {
    *Shape179;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure179(*Options179 opts) returns int => opts.retries;

function extend179(int base, *Extended179 opts) returns int => base + opts.total;

function fail179(boolean b) returns int|Err179 {
    if b {
        return error SubErr179("x");
    }
    return 1;
}

function run179() returns int {
    Options179 o = {};
    Extended179 e = {retries: 4};
    Shape179 s = new Square179();
    int|Err179 r = fail179(true);
    int k = r is SubErr179 ? 1 : 0;
    return configure179(retries = 5) + configure179(name = "x") + o.retries + extend179(1, total = 2)
        + e.retries + s.area() + k;
}

type Options180 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended180 record {|
    *Options180;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err180 distinct error;

type SubErr180 distinct Err180;

type Shape180 distinct object {
    function area() returns int;
};

class Square180 {
    *Shape180;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure180(*Options180 opts) returns int => opts.retries;

function extend180(int base, *Extended180 opts) returns int => base + opts.total;

function fail180(boolean b) returns int|Err180 {
    if b {
        return error SubErr180("x");
    }
    return 1;
}

function run180() returns int {
    Options180 o = {};
    Extended180 e = {retries: 4};
    Shape180 s = new Square180();
    int|Err180 r = fail180(true);
    int k = r is SubErr180 ? 1 : 0;
    return configure180(retries = 5) + configure180(name = "x") + o.retries + extend180(1, total = 2)
        + e.retries + s.area() + k;
}

type Options181 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended181 record {|
    *Options181;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err181 distinct error;

type SubErr181 distinct Err181;

type Shape181 distinct object {
    function area() returns int;
};

class Square181 {
    *Shape181;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure181(*Options181 opts) returns int => opts.retries;

function extend181(int base, *Extended181 opts) returns int => base + opts.total;

function fail181(boolean b) returns int|Err181 {
    if b {
        return error SubErr181("x");
    }
    return 1;
}

function run181() returns int {
    Options181 o = {};
    Extended181 e = {retries: 4};
    Shape181 s = new Square181();
    int|Err181 r = fail181(true);
    int k = r is SubErr181 ? 1 : 0;
    return configure181(retries = 5) + configure181(name = "x") + o.retries + extend181(1, total = 2)
        + e.retries + s.area() + k;
}

type Options182 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended182 record {|
    *Options182;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err182 distinct error;

type SubErr182 distinct Err182;

type Shape182 distinct object {
    function area() returns int;
};

class Square182 {
    *Shape182;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure182(*Options182 opts) returns int => opts.retries;

function extend182(int base, *Extended182 opts) returns int => base + opts.total;

function fail182(boolean b) returns int|Err182 {
    if b {
        return error SubErr182("x");
    }
    return 1;
}

function run182() returns int {
    Options182 o = {};
    Extended182 e = {retries: 4};
    Shape182 s = new Square182();
    int|Err182 r = fail182(true);
    int k = r is SubErr182 ? 1 : 0;
    return configure182(retries = 5) + configure182(name = "x") + o.retries + extend182(1, total = 2)
        + e.retries + s.area() + k;
}

type Options183 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended183 record {|
    *Options183;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err183 distinct error;

type SubErr183 distinct Err183;

type Shape183 distinct object {
    function area() returns int;
};

class Square183 {
    *Shape183;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure183(*Options183 opts) returns int => opts.retries;

function extend183(int base, *Extended183 opts) returns int => base + opts.total;

function fail183(boolean b) returns int|Err183 {
    if b {
        return error SubErr183("x");
    }
    return 1;
}

function run183() returns int {
    Options183 o = {};
    Extended183 e = {retries: 4};
    Shape183 s = new Square183();
    int|Err183 r = fail183(true);
    int k = r is SubErr183 ? 1 : 0;
    return configure183(retries = 5) + configure183(name = "x") + o.retries + extend183(1, total = 2)
        + e.retries + s.area() + k;
}

type Options184 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended184 record {|
    *Options184;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err184 distinct error;

type SubErr184 distinct Err184;

type Shape184 distinct object {
    function area() returns int;
};

class Square184 {
    *Shape184;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure184(*Options184 opts) returns int => opts.retries;

function extend184(int base, *Extended184 opts) returns int => base + opts.total;

function fail184(boolean b) returns int|Err184 {
    if b {
        return error SubErr184("x");
    }
    return 1;
}

function run184() returns int {
    Options184 o = {};
    Extended184 e = {retries: 4};
    Shape184 s = new Square184();
    int|Err184 r = fail184(true);
    int k = r is SubErr184 ? 1 : 0;
    return configure184(retries = 5) + configure184(name = "x") + o.retries + extend184(1, total = 2)
        + e.retries + s.area() + k;
}

type Options185 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended185 record {|
    *Options185;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err185 distinct error;

type SubErr185 distinct Err185;

type Shape185 distinct object {
    function area() returns int;
};

class Square185 {
    *Shape185;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure185(*Options185 opts) returns int => opts.retries;

function extend185(int base, *Extended185 opts) returns int => base + opts.total;

function fail185(boolean b) returns int|Err185 {
    if b {
        return error SubErr185("x");
    }
    return 1;
}

function run185() returns int {
    Options185 o = {};
    Extended185 e = {retries: 4};
    Shape185 s = new Square185();
    int|Err185 r = fail185(true);
    int k = r is SubErr185 ? 1 : 0;
    return configure185(retries = 5) + configure185(name = "x") + o.retries + extend185(1, total = 2)
        + e.retries + s.area() + k;
}

type Options186 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended186 record {|
    *Options186;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err186 distinct error;

type SubErr186 distinct Err186;

type Shape186 distinct object {
    function area() returns int;
};

class Square186 {
    *Shape186;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure186(*Options186 opts) returns int => opts.retries;

function extend186(int base, *Extended186 opts) returns int => base + opts.total;

function fail186(boolean b) returns int|Err186 {
    if b {
        return error SubErr186("x");
    }
    return 1;
}

function run186() returns int {
    Options186 o = {};
    Extended186 e = {retries: 4};
    Shape186 s = new Square186();
    int|Err186 r = fail186(true);
    int k = r is SubErr186 ? 1 : 0;
    return configure186(retries = 5) + configure186(name = "x") + o.retries + extend186(1, total = 2)
        + e.retries + s.area() + k;
}

type Options187 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended187 record {|
    *Options187;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err187 distinct error;

type SubErr187 distinct Err187;

type Shape187 distinct object {
    function area() returns int;
};

class Square187 {
    *Shape187;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure187(*Options187 opts) returns int => opts.retries;

function extend187(int base, *Extended187 opts) returns int => base + opts.total;

function fail187(boolean b) returns int|Err187 {
    if b {
        return error SubErr187("x");
    }
    return 1;
}

function run187() returns int {
    Options187 o = {};
    Extended187 e = {retries: 4};
    Shape187 s = new Square187();
    int|Err187 r = fail187(true);
    int k = r is SubErr187 ? 1 : 0;
    return configure187(retries = 5) + configure187(name = "x") + o.retries + extend187(1, total = 2)
        + e.retries + s.area() + k;
}

type Options188 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended188 record {|
    *Options188;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err188 distinct error;

type SubErr188 distinct Err188;

type Shape188 distinct object {
    function area() returns int;
};

class Square188 {
    *Shape188;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure188(*Options188 opts) returns int => opts.retries;

function extend188(int base, *Extended188 opts) returns int => base + opts.total;

function fail188(boolean b) returns int|Err188 {
    if b {
        return error SubErr188("x");
    }
    return 1;
}

function run188() returns int {
    Options188 o = {};
    Extended188 e = {retries: 4};
    Shape188 s = new Square188();
    int|Err188 r = fail188(true);
    int k = r is SubErr188 ? 1 : 0;
    return configure188(retries = 5) + configure188(name = "x") + o.retries + extend188(1, total = 2)
        + e.retries + s.area() + k;
}

type Options189 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended189 record {|
    *Options189;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err189 distinct error;

type SubErr189 distinct Err189;

type Shape189 distinct object {
    function area() returns int;
};

class Square189 {
    *Shape189;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure189(*Options189 opts) returns int => opts.retries;

function extend189(int base, *Extended189 opts) returns int => base + opts.total;

function fail189(boolean b) returns int|Err189 {
    if b {
        return error SubErr189("x");
    }
    return 1;
}

function run189() returns int {
    Options189 o = {};
    Extended189 e = {retries: 4};
    Shape189 s = new Square189();
    int|Err189 r = fail189(true);
    int k = r is SubErr189 ? 1 : 0;
    return configure189(retries = 5) + configure189(name = "x") + o.retries + extend189(1, total = 2)
        + e.retries + s.area() + k;
}

type Options190 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended190 record {|
    *Options190;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err190 distinct error;

type SubErr190 distinct Err190;

type Shape190 distinct object {
    function area() returns int;
};

class Square190 {
    *Shape190;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure190(*Options190 opts) returns int => opts.retries;

function extend190(int base, *Extended190 opts) returns int => base + opts.total;

function fail190(boolean b) returns int|Err190 {
    if b {
        return error SubErr190("x");
    }
    return 1;
}

function run190() returns int {
    Options190 o = {};
    Extended190 e = {retries: 4};
    Shape190 s = new Square190();
    int|Err190 r = fail190(true);
    int k = r is SubErr190 ? 1 : 0;
    return configure190(retries = 5) + configure190(name = "x") + o.retries + extend190(1, total = 2)
        + e.retries + s.area() + k;
}

type Options191 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended191 record {|
    *Options191;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err191 distinct error;

type SubErr191 distinct Err191;

type Shape191 distinct object {
    function area() returns int;
};

class Square191 {
    *Shape191;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure191(*Options191 opts) returns int => opts.retries;

function extend191(int base, *Extended191 opts) returns int => base + opts.total;

function fail191(boolean b) returns int|Err191 {
    if b {
        return error SubErr191("x");
    }
    return 1;
}

function run191() returns int {
    Options191 o = {};
    Extended191 e = {retries: 4};
    Shape191 s = new Square191();
    int|Err191 r = fail191(true);
    int k = r is SubErr191 ? 1 : 0;
    return configure191(retries = 5) + configure191(name = "x") + o.retries + extend191(1, total = 2)
        + e.retries + s.area() + k;
}

type Options192 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended192 record {|
    *Options192;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err192 distinct error;

type SubErr192 distinct Err192;

type Shape192 distinct object {
    function area() returns int;
};

class Square192 {
    *Shape192;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure192(*Options192 opts) returns int => opts.retries;

function extend192(int base, *Extended192 opts) returns int => base + opts.total;

function fail192(boolean b) returns int|Err192 {
    if b {
        return error SubErr192("x");
    }
    return 1;
}

function run192() returns int {
    Options192 o = {};
    Extended192 e = {retries: 4};
    Shape192 s = new Square192();
    int|Err192 r = fail192(true);
    int k = r is SubErr192 ? 1 : 0;
    return configure192(retries = 5) + configure192(name = "x") + o.retries + extend192(1, total = 2)
        + e.retries + s.area() + k;
}

type Options193 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended193 record {|
    *Options193;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err193 distinct error;

type SubErr193 distinct Err193;

type Shape193 distinct object {
    function area() returns int;
};

class Square193 {
    *Shape193;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure193(*Options193 opts) returns int => opts.retries;

function extend193(int base, *Extended193 opts) returns int => base + opts.total;

function fail193(boolean b) returns int|Err193 {
    if b {
        return error SubErr193("x");
    }
    return 1;
}

function run193() returns int {
    Options193 o = {};
    Extended193 e = {retries: 4};
    Shape193 s = new Square193();
    int|Err193 r = fail193(true);
    int k = r is SubErr193 ? 1 : 0;
    return configure193(retries = 5) + configure193(name = "x") + o.retries + extend193(1, total = 2)
        + e.retries + s.area() + k;
}

type Options194 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended194 record {|
    *Options194;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err194 distinct error;

type SubErr194 distinct Err194;

type Shape194 distinct object {
    function area() returns int;
};

class Square194 {
    *Shape194;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure194(*Options194 opts) returns int => opts.retries;

function extend194(int base, *Extended194 opts) returns int => base + opts.total;

function fail194(boolean b) returns int|Err194 {
    if b {
        return error SubErr194("x");
    }
    return 1;
}

function run194() returns int {
    Options194 o = {};
    Extended194 e = {retries: 4};
    Shape194 s = new Square194();
    int|Err194 r = fail194(true);
    int k = r is SubErr194 ? 1 : 0;
    return configure194(retries = 5) + configure194(name = "x") + o.retries + extend194(1, total = 2)
        + e.retries + s.area() + k;
}

type Options195 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended195 record {|
    *Options195;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err195 distinct error;

type SubErr195 distinct Err195;

type Shape195 distinct object {
    function area() returns int;
};

class Square195 {
    *Shape195;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure195(*Options195 opts) returns int => opts.retries;

function extend195(int base, *Extended195 opts) returns int => base + opts.total;

function fail195(boolean b) returns int|Err195 {
    if b {
        return error SubErr195("x");
    }
    return 1;
}

function run195() returns int {
    Options195 o = {};
    Extended195 e = {retries: 4};
    Shape195 s = new Square195();
    int|Err195 r = fail195(true);
    int k = r is SubErr195 ? 1 : 0;
    return configure195(retries = 5) + configure195(name = "x") + o.retries + extend195(1, total = 2)
        + e.retries + s.area() + k;
}

type Options196 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended196 record {|
    *Options196;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err196 distinct error;

type SubErr196 distinct Err196;

type Shape196 distinct object {
    function area() returns int;
};

class Square196 {
    *Shape196;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure196(*Options196 opts) returns int => opts.retries;

function extend196(int base, *Extended196 opts) returns int => base + opts.total;

function fail196(boolean b) returns int|Err196 {
    if b {
        return error SubErr196("x");
    }
    return 1;
}

function run196() returns int {
    Options196 o = {};
    Extended196 e = {retries: 4};
    Shape196 s = new Square196();
    int|Err196 r = fail196(true);
    int k = r is SubErr196 ? 1 : 0;
    return configure196(retries = 5) + configure196(name = "x") + o.retries + extend196(1, total = 2)
        + e.retries + s.area() + k;
}

type Options197 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended197 record {|
    *Options197;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err197 distinct error;

type SubErr197 distinct Err197;

type Shape197 distinct object {
    function area() returns int;
};

class Square197 {
    *Shape197;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure197(*Options197 opts) returns int => opts.retries;

function extend197(int base, *Extended197 opts) returns int => base + opts.total;

function fail197(boolean b) returns int|Err197 {
    if b {
        return error SubErr197("x");
    }
    return 1;
}

function run197() returns int {
    Options197 o = {};
    Extended197 e = {retries: 4};
    Shape197 s = new Square197();
    int|Err197 r = fail197(true);
    int k = r is SubErr197 ? 1 : 0;
    return configure197(retries = 5) + configure197(name = "x") + o.retries + extend197(1, total = 2)
        + e.retries + s.area() + k;
}

type Options198 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended198 record {|
    *Options198;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err198 distinct error;

type SubErr198 distinct Err198;

type Shape198 distinct object {
    function area() returns int;
};

class Square198 {
    *Shape198;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure198(*Options198 opts) returns int => opts.retries;

function extend198(int base, *Extended198 opts) returns int => base + opts.total;

function fail198(boolean b) returns int|Err198 {
    if b {
        return error SubErr198("x");
    }
    return 1;
}

function run198() returns int {
    Options198 o = {};
    Extended198 e = {retries: 4};
    Shape198 s = new Square198();
    int|Err198 r = fail198(true);
    int k = r is SubErr198 ? 1 : 0;
    return configure198(retries = 5) + configure198(name = "x") + o.retries + extend198(1, total = 2)
        + e.retries + s.area() + k;
}

type Options199 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended199 record {|
    *Options199;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err199 distinct error;

type SubErr199 distinct Err199;

type Shape199 distinct object {
    function area() returns int;
};

class Square199 {
    *Shape199;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure199(*Options199 opts) returns int => opts.retries;

function extend199(int base, *Extended199 opts) returns int => base + opts.total;

function fail199(boolean b) returns int|Err199 {
    if b {
        return error SubErr199("x");
    }
    return 1;
}

function run199() returns int {
    Options199 o = {};
    Extended199 e = {retries: 4};
    Shape199 s = new Square199();
    int|Err199 r = fail199(true);
    int k = r is SubErr199 ? 1 : 0;
    return configure199(retries = 5) + configure199(name = "x") + o.retries + extend199(1, total = 2)
        + e.retries + s.area() + k;
}

type Options200 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended200 record {|
    *Options200;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err200 distinct error;

type SubErr200 distinct Err200;

type Shape200 distinct object {
    function area() returns int;
};

class Square200 {
    *Shape200;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure200(*Options200 opts) returns int => opts.retries;

function extend200(int base, *Extended200 opts) returns int => base + opts.total;

function fail200(boolean b) returns int|Err200 {
    if b {
        return error SubErr200("x");
    }
    return 1;
}

function run200() returns int {
    Options200 o = {};
    Extended200 e = {retries: 4};
    Shape200 s = new Square200();
    int|Err200 r = fail200(true);
    int k = r is SubErr200 ? 1 : 0;
    return configure200(retries = 5) + configure200(name = "x") + o.retries + extend200(1, total = 2)
        + e.retries + s.area() + k;
}

type Options201 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended201 record {|
    *Options201;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err201 distinct error;

type SubErr201 distinct Err201;

type Shape201 distinct object {
    function area() returns int;
};

class Square201 {
    *Shape201;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure201(*Options201 opts) returns int => opts.retries;

function extend201(int base, *Extended201 opts) returns int => base + opts.total;

function fail201(boolean b) returns int|Err201 {
    if b {
        return error SubErr201("x");
    }
    return 1;
}

function run201() returns int {
    Options201 o = {};
    Extended201 e = {retries: 4};
    Shape201 s = new Square201();
    int|Err201 r = fail201(true);
    int k = r is SubErr201 ? 1 : 0;
    return configure201(retries = 5) + configure201(name = "x") + o.retries + extend201(1, total = 2)
        + e.retries + s.area() + k;
}

type Options202 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended202 record {|
    *Options202;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err202 distinct error;

type SubErr202 distinct Err202;

type Shape202 distinct object {
    function area() returns int;
};

class Square202 {
    *Shape202;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure202(*Options202 opts) returns int => opts.retries;

function extend202(int base, *Extended202 opts) returns int => base + opts.total;

function fail202(boolean b) returns int|Err202 {
    if b {
        return error SubErr202("x");
    }
    return 1;
}

function run202() returns int {
    Options202 o = {};
    Extended202 e = {retries: 4};
    Shape202 s = new Square202();
    int|Err202 r = fail202(true);
    int k = r is SubErr202 ? 1 : 0;
    return configure202(retries = 5) + configure202(name = "x") + o.retries + extend202(1, total = 2)
        + e.retries + s.area() + k;
}

type Options203 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended203 record {|
    *Options203;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err203 distinct error;

type SubErr203 distinct Err203;

type Shape203 distinct object {
    function area() returns int;
};

class Square203 {
    *Shape203;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure203(*Options203 opts) returns int => opts.retries;

function extend203(int base, *Extended203 opts) returns int => base + opts.total;

function fail203(boolean b) returns int|Err203 {
    if b {
        return error SubErr203("x");
    }
    return 1;
}

function run203() returns int {
    Options203 o = {};
    Extended203 e = {retries: 4};
    Shape203 s = new Square203();
    int|Err203 r = fail203(true);
    int k = r is SubErr203 ? 1 : 0;
    return configure203(retries = 5) + configure203(name = "x") + o.retries + extend203(1, total = 2)
        + e.retries + s.area() + k;
}

type Options204 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended204 record {|
    *Options204;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err204 distinct error;

type SubErr204 distinct Err204;

type Shape204 distinct object {
    function area() returns int;
};

class Square204 {
    *Shape204;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure204(*Options204 opts) returns int => opts.retries;

function extend204(int base, *Extended204 opts) returns int => base + opts.total;

function fail204(boolean b) returns int|Err204 {
    if b {
        return error SubErr204("x");
    }
    return 1;
}

function run204() returns int {
    Options204 o = {};
    Extended204 e = {retries: 4};
    Shape204 s = new Square204();
    int|Err204 r = fail204(true);
    int k = r is SubErr204 ? 1 : 0;
    return configure204(retries = 5) + configure204(name = "x") + o.retries + extend204(1, total = 2)
        + e.retries + s.area() + k;
}

type Options205 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended205 record {|
    *Options205;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err205 distinct error;

type SubErr205 distinct Err205;

type Shape205 distinct object {
    function area() returns int;
};

class Square205 {
    *Shape205;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure205(*Options205 opts) returns int => opts.retries;

function extend205(int base, *Extended205 opts) returns int => base + opts.total;

function fail205(boolean b) returns int|Err205 {
    if b {
        return error SubErr205("x");
    }
    return 1;
}

function run205() returns int {
    Options205 o = {};
    Extended205 e = {retries: 4};
    Shape205 s = new Square205();
    int|Err205 r = fail205(true);
    int k = r is SubErr205 ? 1 : 0;
    return configure205(retries = 5) + configure205(name = "x") + o.retries + extend205(1, total = 2)
        + e.retries + s.area() + k;
}

type Options206 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended206 record {|
    *Options206;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err206 distinct error;

type SubErr206 distinct Err206;

type Shape206 distinct object {
    function area() returns int;
};

class Square206 {
    *Shape206;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure206(*Options206 opts) returns int => opts.retries;

function extend206(int base, *Extended206 opts) returns int => base + opts.total;

function fail206(boolean b) returns int|Err206 {
    if b {
        return error SubErr206("x");
    }
    return 1;
}

function run206() returns int {
    Options206 o = {};
    Extended206 e = {retries: 4};
    Shape206 s = new Square206();
    int|Err206 r = fail206(true);
    int k = r is SubErr206 ? 1 : 0;
    return configure206(retries = 5) + configure206(name = "x") + o.retries + extend206(1, total = 2)
        + e.retries + s.area() + k;
}

type Options207 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended207 record {|
    *Options207;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err207 distinct error;

type SubErr207 distinct Err207;

type Shape207 distinct object {
    function area() returns int;
};

class Square207 {
    *Shape207;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure207(*Options207 opts) returns int => opts.retries;

function extend207(int base, *Extended207 opts) returns int => base + opts.total;

function fail207(boolean b) returns int|Err207 {
    if b {
        return error SubErr207("x");
    }
    return 1;
}

function run207() returns int {
    Options207 o = {};
    Extended207 e = {retries: 4};
    Shape207 s = new Square207();
    int|Err207 r = fail207(true);
    int k = r is SubErr207 ? 1 : 0;
    return configure207(retries = 5) + configure207(name = "x") + o.retries + extend207(1, total = 2)
        + e.retries + s.area() + k;
}

type Options208 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended208 record {|
    *Options208;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err208 distinct error;

type SubErr208 distinct Err208;

type Shape208 distinct object {
    function area() returns int;
};

class Square208 {
    *Shape208;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure208(*Options208 opts) returns int => opts.retries;

function extend208(int base, *Extended208 opts) returns int => base + opts.total;

function fail208(boolean b) returns int|Err208 {
    if b {
        return error SubErr208("x");
    }
    return 1;
}

function run208() returns int {
    Options208 o = {};
    Extended208 e = {retries: 4};
    Shape208 s = new Square208();
    int|Err208 r = fail208(true);
    int k = r is SubErr208 ? 1 : 0;
    return configure208(retries = 5) + configure208(name = "x") + o.retries + extend208(1, total = 2)
        + e.retries + s.area() + k;
}

type Options209 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended209 record {|
    *Options209;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err209 distinct error;

type SubErr209 distinct Err209;

type Shape209 distinct object {
    function area() returns int;
};

class Square209 {
    *Shape209;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure209(*Options209 opts) returns int => opts.retries;

function extend209(int base, *Extended209 opts) returns int => base + opts.total;

function fail209(boolean b) returns int|Err209 {
    if b {
        return error SubErr209("x");
    }
    return 1;
}

function run209() returns int {
    Options209 o = {};
    Extended209 e = {retries: 4};
    Shape209 s = new Square209();
    int|Err209 r = fail209(true);
    int k = r is SubErr209 ? 1 : 0;
    return configure209(retries = 5) + configure209(name = "x") + o.retries + extend209(1, total = 2)
        + e.retries + s.area() + k;
}

type Options210 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended210 record {|
    *Options210;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err210 distinct error;

type SubErr210 distinct Err210;

type Shape210 distinct object {
    function area() returns int;
};

class Square210 {
    *Shape210;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure210(*Options210 opts) returns int => opts.retries;

function extend210(int base, *Extended210 opts) returns int => base + opts.total;

function fail210(boolean b) returns int|Err210 {
    if b {
        return error SubErr210("x");
    }
    return 1;
}

function run210() returns int {
    Options210 o = {};
    Extended210 e = {retries: 4};
    Shape210 s = new Square210();
    int|Err210 r = fail210(true);
    int k = r is SubErr210 ? 1 : 0;
    return configure210(retries = 5) + configure210(name = "x") + o.retries + extend210(1, total = 2)
        + e.retries + s.area() + k;
}

type Options211 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended211 record {|
    *Options211;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err211 distinct error;

type SubErr211 distinct Err211;

type Shape211 distinct object {
    function area() returns int;
};

class Square211 {
    *Shape211;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure211(*Options211 opts) returns int => opts.retries;

function extend211(int base, *Extended211 opts) returns int => base + opts.total;

function fail211(boolean b) returns int|Err211 {
    if b {
        return error SubErr211("x");
    }
    return 1;
}

function run211() returns int {
    Options211 o = {};
    Extended211 e = {retries: 4};
    Shape211 s = new Square211();
    int|Err211 r = fail211(true);
    int k = r is SubErr211 ? 1 : 0;
    return configure211(retries = 5) + configure211(name = "x") + o.retries + extend211(1, total = 2)
        + e.retries + s.area() + k;
}

type Options212 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended212 record {|
    *Options212;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err212 distinct error;

type SubErr212 distinct Err212;

type Shape212 distinct object {
    function area() returns int;
};

class Square212 {
    *Shape212;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure212(*Options212 opts) returns int => opts.retries;

function extend212(int base, *Extended212 opts) returns int => base + opts.total;

function fail212(boolean b) returns int|Err212 {
    if b {
        return error SubErr212("x");
    }
    return 1;
}

function run212() returns int {
    Options212 o = {};
    Extended212 e = {retries: 4};
    Shape212 s = new Square212();
    int|Err212 r = fail212(true);
    int k = r is SubErr212 ? 1 : 0;
    return configure212(retries = 5) + configure212(name = "x") + o.retries + extend212(1, total = 2)
        + e.retries + s.area() + k;
}

type Options213 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended213 record {|
    *Options213;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err213 distinct error;

type SubErr213 distinct Err213;

type Shape213 distinct object {
    function area() returns int;
};

class Square213 {
    *Shape213;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure213(*Options213 opts) returns int => opts.retries;

function extend213(int base, *Extended213 opts) returns int => base + opts.total;

function fail213(boolean b) returns int|Err213 {
    if b {
        return error SubErr213("x");
    }
    return 1;
}

function run213() returns int {
    Options213 o = {};
    Extended213 e = {retries: 4};
    Shape213 s = new Square213();
    int|Err213 r = fail213(true);
    int k = r is SubErr213 ? 1 : 0;
    return configure213(retries = 5) + configure213(name = "x") + o.retries + extend213(1, total = 2)
        + e.retries + s.area() + k;
}

type Options214 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended214 record {|
    *Options214;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err214 distinct error;

type SubErr214 distinct Err214;

type Shape214 distinct object {
    function area() returns int;
};

class Square214 {
    *Shape214;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure214(*Options214 opts) returns int => opts.retries;

function extend214(int base, *Extended214 opts) returns int => base + opts.total;

function fail214(boolean b) returns int|Err214 {
    if b {
        return error SubErr214("x");
    }
    return 1;
}

function run214() returns int {
    Options214 o = {};
    Extended214 e = {retries: 4};
    Shape214 s = new Square214();
    int|Err214 r = fail214(true);
    int k = r is SubErr214 ? 1 : 0;
    return configure214(retries = 5) + configure214(name = "x") + o.retries + extend214(1, total = 2)
        + e.retries + s.area() + k;
}

type Options215 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended215 record {|
    *Options215;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err215 distinct error;

type SubErr215 distinct Err215;

type Shape215 distinct object {
    function area() returns int;
};

class Square215 {
    *Shape215;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure215(*Options215 opts) returns int => opts.retries;

function extend215(int base, *Extended215 opts) returns int => base + opts.total;

function fail215(boolean b) returns int|Err215 {
    if b {
        return error SubErr215("x");
    }
    return 1;
}

function run215() returns int {
    Options215 o = {};
    Extended215 e = {retries: 4};
    Shape215 s = new Square215();
    int|Err215 r = fail215(true);
    int k = r is SubErr215 ? 1 : 0;
    return configure215(retries = 5) + configure215(name = "x") + o.retries + extend215(1, total = 2)
        + e.retries + s.area() + k;
}

type Options216 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended216 record {|
    *Options216;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err216 distinct error;

type SubErr216 distinct Err216;

type Shape216 distinct object {
    function area() returns int;
};

class Square216 {
    *Shape216;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure216(*Options216 opts) returns int => opts.retries;

function extend216(int base, *Extended216 opts) returns int => base + opts.total;

function fail216(boolean b) returns int|Err216 {
    if b {
        return error SubErr216("x");
    }
    return 1;
}

function run216() returns int {
    Options216 o = {};
    Extended216 e = {retries: 4};
    Shape216 s = new Square216();
    int|Err216 r = fail216(true);
    int k = r is SubErr216 ? 1 : 0;
    return configure216(retries = 5) + configure216(name = "x") + o.retries + extend216(1, total = 2)
        + e.retries + s.area() + k;
}

type Options217 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended217 record {|
    *Options217;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err217 distinct error;

type SubErr217 distinct Err217;

type Shape217 distinct object {
    function area() returns int;
};

class Square217 {
    *Shape217;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure217(*Options217 opts) returns int => opts.retries;

function extend217(int base, *Extended217 opts) returns int => base + opts.total;

function fail217(boolean b) returns int|Err217 {
    if b {
        return error SubErr217("x");
    }
    return 1;
}

function run217() returns int {
    Options217 o = {};
    Extended217 e = {retries: 4};
    Shape217 s = new Square217();
    int|Err217 r = fail217(true);
    int k = r is SubErr217 ? 1 : 0;
    return configure217(retries = 5) + configure217(name = "x") + o.retries + extend217(1, total = 2)
        + e.retries + s.area() + k;
}

type Options218 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended218 record {|
    *Options218;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err218 distinct error;

type SubErr218 distinct Err218;

type Shape218 distinct object {
    function area() returns int;
};

class Square218 {
    *Shape218;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure218(*Options218 opts) returns int => opts.retries;

function extend218(int base, *Extended218 opts) returns int => base + opts.total;

function fail218(boolean b) returns int|Err218 {
    if b {
        return error SubErr218("x");
    }
    return 1;
}

function run218() returns int {
    Options218 o = {};
    Extended218 e = {retries: 4};
    Shape218 s = new Square218();
    int|Err218 r = fail218(true);
    int k = r is SubErr218 ? 1 : 0;
    return configure218(retries = 5) + configure218(name = "x") + o.retries + extend218(1, total = 2)
        + e.retries + s.area() + k;
}

type Options219 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended219 record {|
    *Options219;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err219 distinct error;

type SubErr219 distinct Err219;

type Shape219 distinct object {
    function area() returns int;
};

class Square219 {
    *Shape219;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure219(*Options219 opts) returns int => opts.retries;

function extend219(int base, *Extended219 opts) returns int => base + opts.total;

function fail219(boolean b) returns int|Err219 {
    if b {
        return error SubErr219("x");
    }
    return 1;
}

function run219() returns int {
    Options219 o = {};
    Extended219 e = {retries: 4};
    Shape219 s = new Square219();
    int|Err219 r = fail219(true);
    int k = r is SubErr219 ? 1 : 0;
    return configure219(retries = 5) + configure219(name = "x") + o.retries + extend219(1, total = 2)
        + e.retries + s.area() + k;
}

type Options220 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended220 record {|
    *Options220;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err220 distinct error;

type SubErr220 distinct Err220;

type Shape220 distinct object {
    function area() returns int;
};

class Square220 {
    *Shape220;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure220(*Options220 opts) returns int => opts.retries;

function extend220(int base, *Extended220 opts) returns int => base + opts.total;

function fail220(boolean b) returns int|Err220 {
    if b {
        return error SubErr220("x");
    }
    return 1;
}

function run220() returns int {
    Options220 o = {};
    Extended220 e = {retries: 4};
    Shape220 s = new Square220();
    int|Err220 r = fail220(true);
    int k = r is SubErr220 ? 1 : 0;
    return configure220(retries = 5) + configure220(name = "x") + o.retries + extend220(1, total = 2)
        + e.retries + s.area() + k;
}

type Options221 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended221 record {|
    *Options221;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err221 distinct error;

type SubErr221 distinct Err221;

type Shape221 distinct object {
    function area() returns int;
};

class Square221 {
    *Shape221;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure221(*Options221 opts) returns int => opts.retries;

function extend221(int base, *Extended221 opts) returns int => base + opts.total;

function fail221(boolean b) returns int|Err221 {
    if b {
        return error SubErr221("x");
    }
    return 1;
}

function run221() returns int {
    Options221 o = {};
    Extended221 e = {retries: 4};
    Shape221 s = new Square221();
    int|Err221 r = fail221(true);
    int k = r is SubErr221 ? 1 : 0;
    return configure221(retries = 5) + configure221(name = "x") + o.retries + extend221(1, total = 2)
        + e.retries + s.area() + k;
}

type Options222 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended222 record {|
    *Options222;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err222 distinct error;

type SubErr222 distinct Err222;

type Shape222 distinct object {
    function area() returns int;
};

class Square222 {
    *Shape222;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure222(*Options222 opts) returns int => opts.retries;

function extend222(int base, *Extended222 opts) returns int => base + opts.total;

function fail222(boolean b) returns int|Err222 {
    if b {
        return error SubErr222("x");
    }
    return 1;
}

function run222() returns int {
    Options222 o = {};
    Extended222 e = {retries: 4};
    Shape222 s = new Square222();
    int|Err222 r = fail222(true);
    int k = r is SubErr222 ? 1 : 0;
    return configure222(retries = 5) + configure222(name = "x") + o.retries + extend222(1, total = 2)
        + e.retries + s.area() + k;
}

type Options223 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended223 record {|
    *Options223;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err223 distinct error;

type SubErr223 distinct Err223;

type Shape223 distinct object {
    function area() returns int;
};

class Square223 {
    *Shape223;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure223(*Options223 opts) returns int => opts.retries;

function extend223(int base, *Extended223 opts) returns int => base + opts.total;

function fail223(boolean b) returns int|Err223 {
    if b {
        return error SubErr223("x");
    }
    return 1;
}

function run223() returns int {
    Options223 o = {};
    Extended223 e = {retries: 4};
    Shape223 s = new Square223();
    int|Err223 r = fail223(true);
    int k = r is SubErr223 ? 1 : 0;
    return configure223(retries = 5) + configure223(name = "x") + o.retries + extend223(1, total = 2)
        + e.retries + s.area() + k;
}

type Options224 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended224 record {|
    *Options224;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err224 distinct error;

type SubErr224 distinct Err224;

type Shape224 distinct object {
    function area() returns int;
};

class Square224 {
    *Shape224;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure224(*Options224 opts) returns int => opts.retries;

function extend224(int base, *Extended224 opts) returns int => base + opts.total;

function fail224(boolean b) returns int|Err224 {
    if b {
        return error SubErr224("x");
    }
    return 1;
}

function run224() returns int {
    Options224 o = {};
    Extended224 e = {retries: 4};
    Shape224 s = new Square224();
    int|Err224 r = fail224(true);
    int k = r is SubErr224 ? 1 : 0;
    return configure224(retries = 5) + configure224(name = "x") + o.retries + extend224(1, total = 2)
        + e.retries + s.area() + k;
}

type Options225 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended225 record {|
    *Options225;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err225 distinct error;

type SubErr225 distinct Err225;

type Shape225 distinct object {
    function area() returns int;
};

class Square225 {
    *Shape225;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure225(*Options225 opts) returns int => opts.retries;

function extend225(int base, *Extended225 opts) returns int => base + opts.total;

function fail225(boolean b) returns int|Err225 {
    if b {
        return error SubErr225("x");
    }
    return 1;
}

function run225() returns int {
    Options225 o = {};
    Extended225 e = {retries: 4};
    Shape225 s = new Square225();
    int|Err225 r = fail225(true);
    int k = r is SubErr225 ? 1 : 0;
    return configure225(retries = 5) + configure225(name = "x") + o.retries + extend225(1, total = 2)
        + e.retries + s.area() + k;
}

type Options226 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended226 record {|
    *Options226;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err226 distinct error;

type SubErr226 distinct Err226;

type Shape226 distinct object {
    function area() returns int;
};

class Square226 {
    *Shape226;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure226(*Options226 opts) returns int => opts.retries;

function extend226(int base, *Extended226 opts) returns int => base + opts.total;

function fail226(boolean b) returns int|Err226 {
    if b {
        return error SubErr226("x");
    }
    return 1;
}

function run226() returns int {
    Options226 o = {};
    Extended226 e = {retries: 4};
    Shape226 s = new Square226();
    int|Err226 r = fail226(true);
    int k = r is SubErr226 ? 1 : 0;
    return configure226(retries = 5) + configure226(name = "x") + o.retries + extend226(1, total = 2)
        + e.retries + s.area() + k;
}

type Options227 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended227 record {|
    *Options227;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err227 distinct error;

type SubErr227 distinct Err227;

type Shape227 distinct object {
    function area() returns int;
};

class Square227 {
    *Shape227;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure227(*Options227 opts) returns int => opts.retries;

function extend227(int base, *Extended227 opts) returns int => base + opts.total;

function fail227(boolean b) returns int|Err227 {
    if b {
        return error SubErr227("x");
    }
    return 1;
}

function run227() returns int {
    Options227 o = {};
    Extended227 e = {retries: 4};
    Shape227 s = new Square227();
    int|Err227 r = fail227(true);
    int k = r is SubErr227 ? 1 : 0;
    return configure227(retries = 5) + configure227(name = "x") + o.retries + extend227(1, total = 2)
        + e.retries + s.area() + k;
}

type Options228 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended228 record {|
    *Options228;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err228 distinct error;

type SubErr228 distinct Err228;

type Shape228 distinct object {
    function area() returns int;
};

class Square228 {
    *Shape228;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure228(*Options228 opts) returns int => opts.retries;

function extend228(int base, *Extended228 opts) returns int => base + opts.total;

function fail228(boolean b) returns int|Err228 {
    if b {
        return error SubErr228("x");
    }
    return 1;
}

function run228() returns int {
    Options228 o = {};
    Extended228 e = {retries: 4};
    Shape228 s = new Square228();
    int|Err228 r = fail228(true);
    int k = r is SubErr228 ? 1 : 0;
    return configure228(retries = 5) + configure228(name = "x") + o.retries + extend228(1, total = 2)
        + e.retries + s.area() + k;
}

type Options229 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended229 record {|
    *Options229;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err229 distinct error;

type SubErr229 distinct Err229;

type Shape229 distinct object {
    function area() returns int;
};

class Square229 {
    *Shape229;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure229(*Options229 opts) returns int => opts.retries;

function extend229(int base, *Extended229 opts) returns int => base + opts.total;

function fail229(boolean b) returns int|Err229 {
    if b {
        return error SubErr229("x");
    }
    return 1;
}

function run229() returns int {
    Options229 o = {};
    Extended229 e = {retries: 4};
    Shape229 s = new Square229();
    int|Err229 r = fail229(true);
    int k = r is SubErr229 ? 1 : 0;
    return configure229(retries = 5) + configure229(name = "x") + o.retries + extend229(1, total = 2)
        + e.retries + s.area() + k;
}

type Options230 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended230 record {|
    *Options230;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err230 distinct error;

type SubErr230 distinct Err230;

type Shape230 distinct object {
    function area() returns int;
};

class Square230 {
    *Shape230;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure230(*Options230 opts) returns int => opts.retries;

function extend230(int base, *Extended230 opts) returns int => base + opts.total;

function fail230(boolean b) returns int|Err230 {
    if b {
        return error SubErr230("x");
    }
    return 1;
}

function run230() returns int {
    Options230 o = {};
    Extended230 e = {retries: 4};
    Shape230 s = new Square230();
    int|Err230 r = fail230(true);
    int k = r is SubErr230 ? 1 : 0;
    return configure230(retries = 5) + configure230(name = "x") + o.retries + extend230(1, total = 2)
        + e.retries + s.area() + k;
}

type Options231 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended231 record {|
    *Options231;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err231 distinct error;

type SubErr231 distinct Err231;

type Shape231 distinct object {
    function area() returns int;
};

class Square231 {
    *Shape231;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure231(*Options231 opts) returns int => opts.retries;

function extend231(int base, *Extended231 opts) returns int => base + opts.total;

function fail231(boolean b) returns int|Err231 {
    if b {
        return error SubErr231("x");
    }
    return 1;
}

function run231() returns int {
    Options231 o = {};
    Extended231 e = {retries: 4};
    Shape231 s = new Square231();
    int|Err231 r = fail231(true);
    int k = r is SubErr231 ? 1 : 0;
    return configure231(retries = 5) + configure231(name = "x") + o.retries + extend231(1, total = 2)
        + e.retries + s.area() + k;
}

type Options232 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended232 record {|
    *Options232;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err232 distinct error;

type SubErr232 distinct Err232;

type Shape232 distinct object {
    function area() returns int;
};

class Square232 {
    *Shape232;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure232(*Options232 opts) returns int => opts.retries;

function extend232(int base, *Extended232 opts) returns int => base + opts.total;

function fail232(boolean b) returns int|Err232 {
    if b {
        return error SubErr232("x");
    }
    return 1;
}

function run232() returns int {
    Options232 o = {};
    Extended232 e = {retries: 4};
    Shape232 s = new Square232();
    int|Err232 r = fail232(true);
    int k = r is SubErr232 ? 1 : 0;
    return configure232(retries = 5) + configure232(name = "x") + o.retries + extend232(1, total = 2)
        + e.retries + s.area() + k;
}

type Options233 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended233 record {|
    *Options233;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err233 distinct error;

type SubErr233 distinct Err233;

type Shape233 distinct object {
    function area() returns int;
};

class Square233 {
    *Shape233;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure233(*Options233 opts) returns int => opts.retries;

function extend233(int base, *Extended233 opts) returns int => base + opts.total;

function fail233(boolean b) returns int|Err233 {
    if b {
        return error SubErr233("x");
    }
    return 1;
}

function run233() returns int {
    Options233 o = {};
    Extended233 e = {retries: 4};
    Shape233 s = new Square233();
    int|Err233 r = fail233(true);
    int k = r is SubErr233 ? 1 : 0;
    return configure233(retries = 5) + configure233(name = "x") + o.retries + extend233(1, total = 2)
        + e.retries + s.area() + k;
}

type Options234 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended234 record {|
    *Options234;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err234 distinct error;

type SubErr234 distinct Err234;

type Shape234 distinct object {
    function area() returns int;
};

class Square234 {
    *Shape234;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure234(*Options234 opts) returns int => opts.retries;

function extend234(int base, *Extended234 opts) returns int => base + opts.total;

function fail234(boolean b) returns int|Err234 {
    if b {
        return error SubErr234("x");
    }
    return 1;
}

function run234() returns int {
    Options234 o = {};
    Extended234 e = {retries: 4};
    Shape234 s = new Square234();
    int|Err234 r = fail234(true);
    int k = r is SubErr234 ? 1 : 0;
    return configure234(retries = 5) + configure234(name = "x") + o.retries + extend234(1, total = 2)
        + e.retries + s.area() + k;
}

type Options235 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended235 record {|
    *Options235;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err235 distinct error;

type SubErr235 distinct Err235;

type Shape235 distinct object {
    function area() returns int;
};

class Square235 {
    *Shape235;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure235(*Options235 opts) returns int => opts.retries;

function extend235(int base, *Extended235 opts) returns int => base + opts.total;

function fail235(boolean b) returns int|Err235 {
    if b {
        return error SubErr235("x");
    }
    return 1;
}

function run235() returns int {
    Options235 o = {};
    Extended235 e = {retries: 4};
    Shape235 s = new Square235();
    int|Err235 r = fail235(true);
    int k = r is SubErr235 ? 1 : 0;
    return configure235(retries = 5) + configure235(name = "x") + o.retries + extend235(1, total = 2)
        + e.retries + s.area() + k;
}

type Options236 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended236 record {|
    *Options236;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err236 distinct error;

type SubErr236 distinct Err236;

type Shape236 distinct object {
    function area() returns int;
};

class Square236 {
    *Shape236;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure236(*Options236 opts) returns int => opts.retries;

function extend236(int base, *Extended236 opts) returns int => base + opts.total;

function fail236(boolean b) returns int|Err236 {
    if b {
        return error SubErr236("x");
    }
    return 1;
}

function run236() returns int {
    Options236 o = {};
    Extended236 e = {retries: 4};
    Shape236 s = new Square236();
    int|Err236 r = fail236(true);
    int k = r is SubErr236 ? 1 : 0;
    return configure236(retries = 5) + configure236(name = "x") + o.retries + extend236(1, total = 2)
        + e.retries + s.area() + k;
}

type Options237 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended237 record {|
    *Options237;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err237 distinct error;

type SubErr237 distinct Err237;

type Shape237 distinct object {
    function area() returns int;
};

class Square237 {
    *Shape237;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure237(*Options237 opts) returns int => opts.retries;

function extend237(int base, *Extended237 opts) returns int => base + opts.total;

function fail237(boolean b) returns int|Err237 {
    if b {
        return error SubErr237("x");
    }
    return 1;
}

function run237() returns int {
    Options237 o = {};
    Extended237 e = {retries: 4};
    Shape237 s = new Square237();
    int|Err237 r = fail237(true);
    int k = r is SubErr237 ? 1 : 0;
    return configure237(retries = 5) + configure237(name = "x") + o.retries + extend237(1, total = 2)
        + e.retries + s.area() + k;
}

type Options238 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended238 record {|
    *Options238;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err238 distinct error;

type SubErr238 distinct Err238;

type Shape238 distinct object {
    function area() returns int;
};

class Square238 {
    *Shape238;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure238(*Options238 opts) returns int => opts.retries;

function extend238(int base, *Extended238 opts) returns int => base + opts.total;

function fail238(boolean b) returns int|Err238 {
    if b {
        return error SubErr238("x");
    }
    return 1;
}

function run238() returns int {
    Options238 o = {};
    Extended238 e = {retries: 4};
    Shape238 s = new Square238();
    int|Err238 r = fail238(true);
    int k = r is SubErr238 ? 1 : 0;
    return configure238(retries = 5) + configure238(name = "x") + o.retries + extend238(1, total = 2)
        + e.retries + s.area() + k;
}

type Options239 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended239 record {|
    *Options239;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err239 distinct error;

type SubErr239 distinct Err239;

type Shape239 distinct object {
    function area() returns int;
};

class Square239 {
    *Shape239;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure239(*Options239 opts) returns int => opts.retries;

function extend239(int base, *Extended239 opts) returns int => base + opts.total;

function fail239(boolean b) returns int|Err239 {
    if b {
        return error SubErr239("x");
    }
    return 1;
}

function run239() returns int {
    Options239 o = {};
    Extended239 e = {retries: 4};
    Shape239 s = new Square239();
    int|Err239 r = fail239(true);
    int k = r is SubErr239 ? 1 : 0;
    return configure239(retries = 5) + configure239(name = "x") + o.retries + extend239(1, total = 2)
        + e.retries + s.area() + k;
}

type Options240 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended240 record {|
    *Options240;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err240 distinct error;

type SubErr240 distinct Err240;

type Shape240 distinct object {
    function area() returns int;
};

class Square240 {
    *Shape240;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure240(*Options240 opts) returns int => opts.retries;

function extend240(int base, *Extended240 opts) returns int => base + opts.total;

function fail240(boolean b) returns int|Err240 {
    if b {
        return error SubErr240("x");
    }
    return 1;
}

function run240() returns int {
    Options240 o = {};
    Extended240 e = {retries: 4};
    Shape240 s = new Square240();
    int|Err240 r = fail240(true);
    int k = r is SubErr240 ? 1 : 0;
    return configure240(retries = 5) + configure240(name = "x") + o.retries + extend240(1, total = 2)
        + e.retries + s.area() + k;
}

type Options241 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended241 record {|
    *Options241;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err241 distinct error;

type SubErr241 distinct Err241;

type Shape241 distinct object {
    function area() returns int;
};

class Square241 {
    *Shape241;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure241(*Options241 opts) returns int => opts.retries;

function extend241(int base, *Extended241 opts) returns int => base + opts.total;

function fail241(boolean b) returns int|Err241 {
    if b {
        return error SubErr241("x");
    }
    return 1;
}

function run241() returns int {
    Options241 o = {};
    Extended241 e = {retries: 4};
    Shape241 s = new Square241();
    int|Err241 r = fail241(true);
    int k = r is SubErr241 ? 1 : 0;
    return configure241(retries = 5) + configure241(name = "x") + o.retries + extend241(1, total = 2)
        + e.retries + s.area() + k;
}

type Options242 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended242 record {|
    *Options242;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err242 distinct error;

type SubErr242 distinct Err242;

type Shape242 distinct object {
    function area() returns int;
};

class Square242 {
    *Shape242;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure242(*Options242 opts) returns int => opts.retries;

function extend242(int base, *Extended242 opts) returns int => base + opts.total;

function fail242(boolean b) returns int|Err242 {
    if b {
        return error SubErr242("x");
    }
    return 1;
}

function run242() returns int {
    Options242 o = {};
    Extended242 e = {retries: 4};
    Shape242 s = new Square242();
    int|Err242 r = fail242(true);
    int k = r is SubErr242 ? 1 : 0;
    return configure242(retries = 5) + configure242(name = "x") + o.retries + extend242(1, total = 2)
        + e.retries + s.area() + k;
}

type Options243 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended243 record {|
    *Options243;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err243 distinct error;

type SubErr243 distinct Err243;

type Shape243 distinct object {
    function area() returns int;
};

class Square243 {
    *Shape243;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure243(*Options243 opts) returns int => opts.retries;

function extend243(int base, *Extended243 opts) returns int => base + opts.total;

function fail243(boolean b) returns int|Err243 {
    if b {
        return error SubErr243("x");
    }
    return 1;
}

function run243() returns int {
    Options243 o = {};
    Extended243 e = {retries: 4};
    Shape243 s = new Square243();
    int|Err243 r = fail243(true);
    int k = r is SubErr243 ? 1 : 0;
    return configure243(retries = 5) + configure243(name = "x") + o.retries + extend243(1, total = 2)
        + e.retries + s.area() + k;
}

type Options244 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended244 record {|
    *Options244;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err244 distinct error;

type SubErr244 distinct Err244;

type Shape244 distinct object {
    function area() returns int;
};

class Square244 {
    *Shape244;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure244(*Options244 opts) returns int => opts.retries;

function extend244(int base, *Extended244 opts) returns int => base + opts.total;

function fail244(boolean b) returns int|Err244 {
    if b {
        return error SubErr244("x");
    }
    return 1;
}

function run244() returns int {
    Options244 o = {};
    Extended244 e = {retries: 4};
    Shape244 s = new Square244();
    int|Err244 r = fail244(true);
    int k = r is SubErr244 ? 1 : 0;
    return configure244(retries = 5) + configure244(name = "x") + o.retries + extend244(1, total = 2)
        + e.retries + s.area() + k;
}

type Options245 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended245 record {|
    *Options245;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err245 distinct error;

type SubErr245 distinct Err245;

type Shape245 distinct object {
    function area() returns int;
};

class Square245 {
    *Shape245;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure245(*Options245 opts) returns int => opts.retries;

function extend245(int base, *Extended245 opts) returns int => base + opts.total;

function fail245(boolean b) returns int|Err245 {
    if b {
        return error SubErr245("x");
    }
    return 1;
}

function run245() returns int {
    Options245 o = {};
    Extended245 e = {retries: 4};
    Shape245 s = new Square245();
    int|Err245 r = fail245(true);
    int k = r is SubErr245 ? 1 : 0;
    return configure245(retries = 5) + configure245(name = "x") + o.retries + extend245(1, total = 2)
        + e.retries + s.area() + k;
}

type Options246 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended246 record {|
    *Options246;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err246 distinct error;

type SubErr246 distinct Err246;

type Shape246 distinct object {
    function area() returns int;
};

class Square246 {
    *Shape246;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure246(*Options246 opts) returns int => opts.retries;

function extend246(int base, *Extended246 opts) returns int => base + opts.total;

function fail246(boolean b) returns int|Err246 {
    if b {
        return error SubErr246("x");
    }
    return 1;
}

function run246() returns int {
    Options246 o = {};
    Extended246 e = {retries: 4};
    Shape246 s = new Square246();
    int|Err246 r = fail246(true);
    int k = r is SubErr246 ? 1 : 0;
    return configure246(retries = 5) + configure246(name = "x") + o.retries + extend246(1, total = 2)
        + e.retries + s.area() + k;
}

type Options247 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended247 record {|
    *Options247;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err247 distinct error;

type SubErr247 distinct Err247;

type Shape247 distinct object {
    function area() returns int;
};

class Square247 {
    *Shape247;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure247(*Options247 opts) returns int => opts.retries;

function extend247(int base, *Extended247 opts) returns int => base + opts.total;

function fail247(boolean b) returns int|Err247 {
    if b {
        return error SubErr247("x");
    }
    return 1;
}

function run247() returns int {
    Options247 o = {};
    Extended247 e = {retries: 4};
    Shape247 s = new Square247();
    int|Err247 r = fail247(true);
    int k = r is SubErr247 ? 1 : 0;
    return configure247(retries = 5) + configure247(name = "x") + o.retries + extend247(1, total = 2)
        + e.retries + s.area() + k;
}

type Options248 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended248 record {|
    *Options248;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err248 distinct error;

type SubErr248 distinct Err248;

type Shape248 distinct object {
    function area() returns int;
};

class Square248 {
    *Shape248;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure248(*Options248 opts) returns int => opts.retries;

function extend248(int base, *Extended248 opts) returns int => base + opts.total;

function fail248(boolean b) returns int|Err248 {
    if b {
        return error SubErr248("x");
    }
    return 1;
}

function run248() returns int {
    Options248 o = {};
    Extended248 e = {retries: 4};
    Shape248 s = new Square248();
    int|Err248 r = fail248(true);
    int k = r is SubErr248 ? 1 : 0;
    return configure248(retries = 5) + configure248(name = "x") + o.retries + extend248(1, total = 2)
        + e.retries + s.area() + k;
}

type Options249 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended249 record {|
    *Options249;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err249 distinct error;

type SubErr249 distinct Err249;

type Shape249 distinct object {
    function area() returns int;
};

class Square249 {
    *Shape249;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure249(*Options249 opts) returns int => opts.retries;

function extend249(int base, *Extended249 opts) returns int => base + opts.total;

function fail249(boolean b) returns int|Err249 {
    if b {
        return error SubErr249("x");
    }
    return 1;
}

function run249() returns int {
    Options249 o = {};
    Extended249 e = {retries: 4};
    Shape249 s = new Square249();
    int|Err249 r = fail249(true);
    int k = r is SubErr249 ? 1 : 0;
    return configure249(retries = 5) + configure249(name = "x") + o.retries + extend249(1, total = 2)
        + e.retries + s.area() + k;
}

type Options250 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended250 record {|
    *Options250;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err250 distinct error;

type SubErr250 distinct Err250;

type Shape250 distinct object {
    function area() returns int;
};

class Square250 {
    *Shape250;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure250(*Options250 opts) returns int => opts.retries;

function extend250(int base, *Extended250 opts) returns int => base + opts.total;

function fail250(boolean b) returns int|Err250 {
    if b {
        return error SubErr250("x");
    }
    return 1;
}

function run250() returns int {
    Options250 o = {};
    Extended250 e = {retries: 4};
    Shape250 s = new Square250();
    int|Err250 r = fail250(true);
    int k = r is SubErr250 ? 1 : 0;
    return configure250(retries = 5) + configure250(name = "x") + o.retries + extend250(1, total = 2)
        + e.retries + s.area() + k;
}

type Options251 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended251 record {|
    *Options251;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err251 distinct error;

type SubErr251 distinct Err251;

type Shape251 distinct object {
    function area() returns int;
};

class Square251 {
    *Shape251;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure251(*Options251 opts) returns int => opts.retries;

function extend251(int base, *Extended251 opts) returns int => base + opts.total;

function fail251(boolean b) returns int|Err251 {
    if b {
        return error SubErr251("x");
    }
    return 1;
}

function run251() returns int {
    Options251 o = {};
    Extended251 e = {retries: 4};
    Shape251 s = new Square251();
    int|Err251 r = fail251(true);
    int k = r is SubErr251 ? 1 : 0;
    return configure251(retries = 5) + configure251(name = "x") + o.retries + extend251(1, total = 2)
        + e.retries + s.area() + k;
}

type Options252 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended252 record {|
    *Options252;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err252 distinct error;

type SubErr252 distinct Err252;

type Shape252 distinct object {
    function area() returns int;
};

class Square252 {
    *Shape252;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure252(*Options252 opts) returns int => opts.retries;

function extend252(int base, *Extended252 opts) returns int => base + opts.total;

function fail252(boolean b) returns int|Err252 {
    if b {
        return error SubErr252("x");
    }
    return 1;
}

function run252() returns int {
    Options252 o = {};
    Extended252 e = {retries: 4};
    Shape252 s = new Square252();
    int|Err252 r = fail252(true);
    int k = r is SubErr252 ? 1 : 0;
    return configure252(retries = 5) + configure252(name = "x") + o.retries + extend252(1, total = 2)
        + e.retries + s.area() + k;
}

type Options253 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended253 record {|
    *Options253;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err253 distinct error;

type SubErr253 distinct Err253;

type Shape253 distinct object {
    function area() returns int;
};

class Square253 {
    *Shape253;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure253(*Options253 opts) returns int => opts.retries;

function extend253(int base, *Extended253 opts) returns int => base + opts.total;

function fail253(boolean b) returns int|Err253 {
    if b {
        return error SubErr253("x");
    }
    return 1;
}

function run253() returns int {
    Options253 o = {};
    Extended253 e = {retries: 4};
    Shape253 s = new Square253();
    int|Err253 r = fail253(true);
    int k = r is SubErr253 ? 1 : 0;
    return configure253(retries = 5) + configure253(name = "x") + o.retries + extend253(1, total = 2)
        + e.retries + s.area() + k;
}

type Options254 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended254 record {|
    *Options254;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err254 distinct error;

type SubErr254 distinct Err254;

type Shape254 distinct object {
    function area() returns int;
};

class Square254 {
    *Shape254;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure254(*Options254 opts) returns int => opts.retries;

function extend254(int base, *Extended254 opts) returns int => base + opts.total;

function fail254(boolean b) returns int|Err254 {
    if b {
        return error SubErr254("x");
    }
    return 1;
}

function run254() returns int {
    Options254 o = {};
    Extended254 e = {retries: 4};
    Shape254 s = new Square254();
    int|Err254 r = fail254(true);
    int k = r is SubErr254 ? 1 : 0;
    return configure254(retries = 5) + configure254(name = "x") + o.retries + extend254(1, total = 2)
        + e.retries + s.area() + k;
}

type Options255 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended255 record {|
    *Options255;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err255 distinct error;

type SubErr255 distinct Err255;

type Shape255 distinct object {
    function area() returns int;
};

class Square255 {
    *Shape255;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure255(*Options255 opts) returns int => opts.retries;

function extend255(int base, *Extended255 opts) returns int => base + opts.total;

function fail255(boolean b) returns int|Err255 {
    if b {
        return error SubErr255("x");
    }
    return 1;
}

function run255() returns int {
    Options255 o = {};
    Extended255 e = {retries: 4};
    Shape255 s = new Square255();
    int|Err255 r = fail255(true);
    int k = r is SubErr255 ? 1 : 0;
    return configure255(retries = 5) + configure255(name = "x") + o.retries + extend255(1, total = 2)
        + e.retries + s.area() + k;
}

type Options256 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended256 record {|
    *Options256;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err256 distinct error;

type SubErr256 distinct Err256;

type Shape256 distinct object {
    function area() returns int;
};

class Square256 {
    *Shape256;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure256(*Options256 opts) returns int => opts.retries;

function extend256(int base, *Extended256 opts) returns int => base + opts.total;

function fail256(boolean b) returns int|Err256 {
    if b {
        return error SubErr256("x");
    }
    return 1;
}

function run256() returns int {
    Options256 o = {};
    Extended256 e = {retries: 4};
    Shape256 s = new Square256();
    int|Err256 r = fail256(true);
    int k = r is SubErr256 ? 1 : 0;
    return configure256(retries = 5) + configure256(name = "x") + o.retries + extend256(1, total = 2)
        + e.retries + s.area() + k;
}

type Options257 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended257 record {|
    *Options257;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err257 distinct error;

type SubErr257 distinct Err257;

type Shape257 distinct object {
    function area() returns int;
};

class Square257 {
    *Shape257;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure257(*Options257 opts) returns int => opts.retries;

function extend257(int base, *Extended257 opts) returns int => base + opts.total;

function fail257(boolean b) returns int|Err257 {
    if b {
        return error SubErr257("x");
    }
    return 1;
}

function run257() returns int {
    Options257 o = {};
    Extended257 e = {retries: 4};
    Shape257 s = new Square257();
    int|Err257 r = fail257(true);
    int k = r is SubErr257 ? 1 : 0;
    return configure257(retries = 5) + configure257(name = "x") + o.retries + extend257(1, total = 2)
        + e.retries + s.area() + k;
}

type Options258 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended258 record {|
    *Options258;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err258 distinct error;

type SubErr258 distinct Err258;

type Shape258 distinct object {
    function area() returns int;
};

class Square258 {
    *Shape258;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure258(*Options258 opts) returns int => opts.retries;

function extend258(int base, *Extended258 opts) returns int => base + opts.total;

function fail258(boolean b) returns int|Err258 {
    if b {
        return error SubErr258("x");
    }
    return 1;
}

function run258() returns int {
    Options258 o = {};
    Extended258 e = {retries: 4};
    Shape258 s = new Square258();
    int|Err258 r = fail258(true);
    int k = r is SubErr258 ? 1 : 0;
    return configure258(retries = 5) + configure258(name = "x") + o.retries + extend258(1, total = 2)
        + e.retries + s.area() + k;
}

type Options259 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended259 record {|
    *Options259;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err259 distinct error;

type SubErr259 distinct Err259;

type Shape259 distinct object {
    function area() returns int;
};

class Square259 {
    *Shape259;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure259(*Options259 opts) returns int => opts.retries;

function extend259(int base, *Extended259 opts) returns int => base + opts.total;

function fail259(boolean b) returns int|Err259 {
    if b {
        return error SubErr259("x");
    }
    return 1;
}

function run259() returns int {
    Options259 o = {};
    Extended259 e = {retries: 4};
    Shape259 s = new Square259();
    int|Err259 r = fail259(true);
    int k = r is SubErr259 ? 1 : 0;
    return configure259(retries = 5) + configure259(name = "x") + o.retries + extend259(1, total = 2)
        + e.retries + s.area() + k;
}

type Options260 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended260 record {|
    *Options260;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err260 distinct error;

type SubErr260 distinct Err260;

type Shape260 distinct object {
    function area() returns int;
};

class Square260 {
    *Shape260;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure260(*Options260 opts) returns int => opts.retries;

function extend260(int base, *Extended260 opts) returns int => base + opts.total;

function fail260(boolean b) returns int|Err260 {
    if b {
        return error SubErr260("x");
    }
    return 1;
}

function run260() returns int {
    Options260 o = {};
    Extended260 e = {retries: 4};
    Shape260 s = new Square260();
    int|Err260 r = fail260(true);
    int k = r is SubErr260 ? 1 : 0;
    return configure260(retries = 5) + configure260(name = "x") + o.retries + extend260(1, total = 2)
        + e.retries + s.area() + k;
}

type Options261 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended261 record {|
    *Options261;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err261 distinct error;

type SubErr261 distinct Err261;

type Shape261 distinct object {
    function area() returns int;
};

class Square261 {
    *Shape261;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure261(*Options261 opts) returns int => opts.retries;

function extend261(int base, *Extended261 opts) returns int => base + opts.total;

function fail261(boolean b) returns int|Err261 {
    if b {
        return error SubErr261("x");
    }
    return 1;
}

function run261() returns int {
    Options261 o = {};
    Extended261 e = {retries: 4};
    Shape261 s = new Square261();
    int|Err261 r = fail261(true);
    int k = r is SubErr261 ? 1 : 0;
    return configure261(retries = 5) + configure261(name = "x") + o.retries + extend261(1, total = 2)
        + e.retries + s.area() + k;
}

type Options262 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended262 record {|
    *Options262;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err262 distinct error;

type SubErr262 distinct Err262;

type Shape262 distinct object {
    function area() returns int;
};

class Square262 {
    *Shape262;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure262(*Options262 opts) returns int => opts.retries;

function extend262(int base, *Extended262 opts) returns int => base + opts.total;

function fail262(boolean b) returns int|Err262 {
    if b {
        return error SubErr262("x");
    }
    return 1;
}

function run262() returns int {
    Options262 o = {};
    Extended262 e = {retries: 4};
    Shape262 s = new Square262();
    int|Err262 r = fail262(true);
    int k = r is SubErr262 ? 1 : 0;
    return configure262(retries = 5) + configure262(name = "x") + o.retries + extend262(1, total = 2)
        + e.retries + s.area() + k;
}

type Options263 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended263 record {|
    *Options263;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err263 distinct error;

type SubErr263 distinct Err263;

type Shape263 distinct object {
    function area() returns int;
};

class Square263 {
    *Shape263;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure263(*Options263 opts) returns int => opts.retries;

function extend263(int base, *Extended263 opts) returns int => base + opts.total;

function fail263(boolean b) returns int|Err263 {
    if b {
        return error SubErr263("x");
    }
    return 1;
}

function run263() returns int {
    Options263 o = {};
    Extended263 e = {retries: 4};
    Shape263 s = new Square263();
    int|Err263 r = fail263(true);
    int k = r is SubErr263 ? 1 : 0;
    return configure263(retries = 5) + configure263(name = "x") + o.retries + extend263(1, total = 2)
        + e.retries + s.area() + k;
}

type Options264 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended264 record {|
    *Options264;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err264 distinct error;

type SubErr264 distinct Err264;

type Shape264 distinct object {
    function area() returns int;
};

class Square264 {
    *Shape264;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure264(*Options264 opts) returns int => opts.retries;

function extend264(int base, *Extended264 opts) returns int => base + opts.total;

function fail264(boolean b) returns int|Err264 {
    if b {
        return error SubErr264("x");
    }
    return 1;
}

function run264() returns int {
    Options264 o = {};
    Extended264 e = {retries: 4};
    Shape264 s = new Square264();
    int|Err264 r = fail264(true);
    int k = r is SubErr264 ? 1 : 0;
    return configure264(retries = 5) + configure264(name = "x") + o.retries + extend264(1, total = 2)
        + e.retries + s.area() + k;
}

type Options265 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended265 record {|
    *Options265;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err265 distinct error;

type SubErr265 distinct Err265;

type Shape265 distinct object {
    function area() returns int;
};

class Square265 {
    *Shape265;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure265(*Options265 opts) returns int => opts.retries;

function extend265(int base, *Extended265 opts) returns int => base + opts.total;

function fail265(boolean b) returns int|Err265 {
    if b {
        return error SubErr265("x");
    }
    return 1;
}

function run265() returns int {
    Options265 o = {};
    Extended265 e = {retries: 4};
    Shape265 s = new Square265();
    int|Err265 r = fail265(true);
    int k = r is SubErr265 ? 1 : 0;
    return configure265(retries = 5) + configure265(name = "x") + o.retries + extend265(1, total = 2)
        + e.retries + s.area() + k;
}

type Options266 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended266 record {|
    *Options266;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err266 distinct error;

type SubErr266 distinct Err266;

type Shape266 distinct object {
    function area() returns int;
};

class Square266 {
    *Shape266;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure266(*Options266 opts) returns int => opts.retries;

function extend266(int base, *Extended266 opts) returns int => base + opts.total;

function fail266(boolean b) returns int|Err266 {
    if b {
        return error SubErr266("x");
    }
    return 1;
}

function run266() returns int {
    Options266 o = {};
    Extended266 e = {retries: 4};
    Shape266 s = new Square266();
    int|Err266 r = fail266(true);
    int k = r is SubErr266 ? 1 : 0;
    return configure266(retries = 5) + configure266(name = "x") + o.retries + extend266(1, total = 2)
        + e.retries + s.area() + k;
}

type Options267 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended267 record {|
    *Options267;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err267 distinct error;

type SubErr267 distinct Err267;

type Shape267 distinct object {
    function area() returns int;
};

class Square267 {
    *Shape267;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure267(*Options267 opts) returns int => opts.retries;

function extend267(int base, *Extended267 opts) returns int => base + opts.total;

function fail267(boolean b) returns int|Err267 {
    if b {
        return error SubErr267("x");
    }
    return 1;
}

function run267() returns int {
    Options267 o = {};
    Extended267 e = {retries: 4};
    Shape267 s = new Square267();
    int|Err267 r = fail267(true);
    int k = r is SubErr267 ? 1 : 0;
    return configure267(retries = 5) + configure267(name = "x") + o.retries + extend267(1, total = 2)
        + e.retries + s.area() + k;
}

type Options268 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended268 record {|
    *Options268;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err268 distinct error;

type SubErr268 distinct Err268;

type Shape268 distinct object {
    function area() returns int;
};

class Square268 {
    *Shape268;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure268(*Options268 opts) returns int => opts.retries;

function extend268(int base, *Extended268 opts) returns int => base + opts.total;

function fail268(boolean b) returns int|Err268 {
    if b {
        return error SubErr268("x");
    }
    return 1;
}

function run268() returns int {
    Options268 o = {};
    Extended268 e = {retries: 4};
    Shape268 s = new Square268();
    int|Err268 r = fail268(true);
    int k = r is SubErr268 ? 1 : 0;
    return configure268(retries = 5) + configure268(name = "x") + o.retries + extend268(1, total = 2)
        + e.retries + s.area() + k;
}

type Options269 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended269 record {|
    *Options269;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err269 distinct error;

type SubErr269 distinct Err269;

type Shape269 distinct object {
    function area() returns int;
};

class Square269 {
    *Shape269;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure269(*Options269 opts) returns int => opts.retries;

function extend269(int base, *Extended269 opts) returns int => base + opts.total;

function fail269(boolean b) returns int|Err269 {
    if b {
        return error SubErr269("x");
    }
    return 1;
}

function run269() returns int {
    Options269 o = {};
    Extended269 e = {retries: 4};
    Shape269 s = new Square269();
    int|Err269 r = fail269(true);
    int k = r is SubErr269 ? 1 : 0;
    return configure269(retries = 5) + configure269(name = "x") + o.retries + extend269(1, total = 2)
        + e.retries + s.area() + k;
}

type Options270 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended270 record {|
    *Options270;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err270 distinct error;

type SubErr270 distinct Err270;

type Shape270 distinct object {
    function area() returns int;
};

class Square270 {
    *Shape270;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure270(*Options270 opts) returns int => opts.retries;

function extend270(int base, *Extended270 opts) returns int => base + opts.total;

function fail270(boolean b) returns int|Err270 {
    if b {
        return error SubErr270("x");
    }
    return 1;
}

function run270() returns int {
    Options270 o = {};
    Extended270 e = {retries: 4};
    Shape270 s = new Square270();
    int|Err270 r = fail270(true);
    int k = r is SubErr270 ? 1 : 0;
    return configure270(retries = 5) + configure270(name = "x") + o.retries + extend270(1, total = 2)
        + e.retries + s.area() + k;
}

type Options271 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended271 record {|
    *Options271;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err271 distinct error;

type SubErr271 distinct Err271;

type Shape271 distinct object {
    function area() returns int;
};

class Square271 {
    *Shape271;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure271(*Options271 opts) returns int => opts.retries;

function extend271(int base, *Extended271 opts) returns int => base + opts.total;

function fail271(boolean b) returns int|Err271 {
    if b {
        return error SubErr271("x");
    }
    return 1;
}

function run271() returns int {
    Options271 o = {};
    Extended271 e = {retries: 4};
    Shape271 s = new Square271();
    int|Err271 r = fail271(true);
    int k = r is SubErr271 ? 1 : 0;
    return configure271(retries = 5) + configure271(name = "x") + o.retries + extend271(1, total = 2)
        + e.retries + s.area() + k;
}

type Options272 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended272 record {|
    *Options272;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err272 distinct error;

type SubErr272 distinct Err272;

type Shape272 distinct object {
    function area() returns int;
};

class Square272 {
    *Shape272;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure272(*Options272 opts) returns int => opts.retries;

function extend272(int base, *Extended272 opts) returns int => base + opts.total;

function fail272(boolean b) returns int|Err272 {
    if b {
        return error SubErr272("x");
    }
    return 1;
}

function run272() returns int {
    Options272 o = {};
    Extended272 e = {retries: 4};
    Shape272 s = new Square272();
    int|Err272 r = fail272(true);
    int k = r is SubErr272 ? 1 : 0;
    return configure272(retries = 5) + configure272(name = "x") + o.retries + extend272(1, total = 2)
        + e.retries + s.area() + k;
}

type Options273 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended273 record {|
    *Options273;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err273 distinct error;

type SubErr273 distinct Err273;

type Shape273 distinct object {
    function area() returns int;
};

class Square273 {
    *Shape273;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure273(*Options273 opts) returns int => opts.retries;

function extend273(int base, *Extended273 opts) returns int => base + opts.total;

function fail273(boolean b) returns int|Err273 {
    if b {
        return error SubErr273("x");
    }
    return 1;
}

function run273() returns int {
    Options273 o = {};
    Extended273 e = {retries: 4};
    Shape273 s = new Square273();
    int|Err273 r = fail273(true);
    int k = r is SubErr273 ? 1 : 0;
    return configure273(retries = 5) + configure273(name = "x") + o.retries + extend273(1, total = 2)
        + e.retries + s.area() + k;
}

type Options274 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended274 record {|
    *Options274;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err274 distinct error;

type SubErr274 distinct Err274;

type Shape274 distinct object {
    function area() returns int;
};

class Square274 {
    *Shape274;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure274(*Options274 opts) returns int => opts.retries;

function extend274(int base, *Extended274 opts) returns int => base + opts.total;

function fail274(boolean b) returns int|Err274 {
    if b {
        return error SubErr274("x");
    }
    return 1;
}

function run274() returns int {
    Options274 o = {};
    Extended274 e = {retries: 4};
    Shape274 s = new Square274();
    int|Err274 r = fail274(true);
    int k = r is SubErr274 ? 1 : 0;
    return configure274(retries = 5) + configure274(name = "x") + o.retries + extend274(1, total = 2)
        + e.retries + s.area() + k;
}

type Options275 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended275 record {|
    *Options275;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err275 distinct error;

type SubErr275 distinct Err275;

type Shape275 distinct object {
    function area() returns int;
};

class Square275 {
    *Shape275;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure275(*Options275 opts) returns int => opts.retries;

function extend275(int base, *Extended275 opts) returns int => base + opts.total;

function fail275(boolean b) returns int|Err275 {
    if b {
        return error SubErr275("x");
    }
    return 1;
}

function run275() returns int {
    Options275 o = {};
    Extended275 e = {retries: 4};
    Shape275 s = new Square275();
    int|Err275 r = fail275(true);
    int k = r is SubErr275 ? 1 : 0;
    return configure275(retries = 5) + configure275(name = "x") + o.retries + extend275(1, total = 2)
        + e.retries + s.area() + k;
}

type Options276 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended276 record {|
    *Options276;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err276 distinct error;

type SubErr276 distinct Err276;

type Shape276 distinct object {
    function area() returns int;
};

class Square276 {
    *Shape276;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure276(*Options276 opts) returns int => opts.retries;

function extend276(int base, *Extended276 opts) returns int => base + opts.total;

function fail276(boolean b) returns int|Err276 {
    if b {
        return error SubErr276("x");
    }
    return 1;
}

function run276() returns int {
    Options276 o = {};
    Extended276 e = {retries: 4};
    Shape276 s = new Square276();
    int|Err276 r = fail276(true);
    int k = r is SubErr276 ? 1 : 0;
    return configure276(retries = 5) + configure276(name = "x") + o.retries + extend276(1, total = 2)
        + e.retries + s.area() + k;
}

type Options277 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended277 record {|
    *Options277;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err277 distinct error;

type SubErr277 distinct Err277;

type Shape277 distinct object {
    function area() returns int;
};

class Square277 {
    *Shape277;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure277(*Options277 opts) returns int => opts.retries;

function extend277(int base, *Extended277 opts) returns int => base + opts.total;

function fail277(boolean b) returns int|Err277 {
    if b {
        return error SubErr277("x");
    }
    return 1;
}

function run277() returns int {
    Options277 o = {};
    Extended277 e = {retries: 4};
    Shape277 s = new Square277();
    int|Err277 r = fail277(true);
    int k = r is SubErr277 ? 1 : 0;
    return configure277(retries = 5) + configure277(name = "x") + o.retries + extend277(1, total = 2)
        + e.retries + s.area() + k;
}

type Options278 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended278 record {|
    *Options278;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err278 distinct error;

type SubErr278 distinct Err278;

type Shape278 distinct object {
    function area() returns int;
};

class Square278 {
    *Shape278;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure278(*Options278 opts) returns int => opts.retries;

function extend278(int base, *Extended278 opts) returns int => base + opts.total;

function fail278(boolean b) returns int|Err278 {
    if b {
        return error SubErr278("x");
    }
    return 1;
}

function run278() returns int {
    Options278 o = {};
    Extended278 e = {retries: 4};
    Shape278 s = new Square278();
    int|Err278 r = fail278(true);
    int k = r is SubErr278 ? 1 : 0;
    return configure278(retries = 5) + configure278(name = "x") + o.retries + extend278(1, total = 2)
        + e.retries + s.area() + k;
}

type Options279 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended279 record {|
    *Options279;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err279 distinct error;

type SubErr279 distinct Err279;

type Shape279 distinct object {
    function area() returns int;
};

class Square279 {
    *Shape279;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure279(*Options279 opts) returns int => opts.retries;

function extend279(int base, *Extended279 opts) returns int => base + opts.total;

function fail279(boolean b) returns int|Err279 {
    if b {
        return error SubErr279("x");
    }
    return 1;
}

function run279() returns int {
    Options279 o = {};
    Extended279 e = {retries: 4};
    Shape279 s = new Square279();
    int|Err279 r = fail279(true);
    int k = r is SubErr279 ? 1 : 0;
    return configure279(retries = 5) + configure279(name = "x") + o.retries + extend279(1, total = 2)
        + e.retries + s.area() + k;
}

type Options280 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended280 record {|
    *Options280;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err280 distinct error;

type SubErr280 distinct Err280;

type Shape280 distinct object {
    function area() returns int;
};

class Square280 {
    *Shape280;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure280(*Options280 opts) returns int => opts.retries;

function extend280(int base, *Extended280 opts) returns int => base + opts.total;

function fail280(boolean b) returns int|Err280 {
    if b {
        return error SubErr280("x");
    }
    return 1;
}

function run280() returns int {
    Options280 o = {};
    Extended280 e = {retries: 4};
    Shape280 s = new Square280();
    int|Err280 r = fail280(true);
    int k = r is SubErr280 ? 1 : 0;
    return configure280(retries = 5) + configure280(name = "x") + o.retries + extend280(1, total = 2)
        + e.retries + s.area() + k;
}

type Options281 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended281 record {|
    *Options281;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err281 distinct error;

type SubErr281 distinct Err281;

type Shape281 distinct object {
    function area() returns int;
};

class Square281 {
    *Shape281;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure281(*Options281 opts) returns int => opts.retries;

function extend281(int base, *Extended281 opts) returns int => base + opts.total;

function fail281(boolean b) returns int|Err281 {
    if b {
        return error SubErr281("x");
    }
    return 1;
}

function run281() returns int {
    Options281 o = {};
    Extended281 e = {retries: 4};
    Shape281 s = new Square281();
    int|Err281 r = fail281(true);
    int k = r is SubErr281 ? 1 : 0;
    return configure281(retries = 5) + configure281(name = "x") + o.retries + extend281(1, total = 2)
        + e.retries + s.area() + k;
}

type Options282 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended282 record {|
    *Options282;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err282 distinct error;

type SubErr282 distinct Err282;

type Shape282 distinct object {
    function area() returns int;
};

class Square282 {
    *Shape282;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure282(*Options282 opts) returns int => opts.retries;

function extend282(int base, *Extended282 opts) returns int => base + opts.total;

function fail282(boolean b) returns int|Err282 {
    if b {
        return error SubErr282("x");
    }
    return 1;
}

function run282() returns int {
    Options282 o = {};
    Extended282 e = {retries: 4};
    Shape282 s = new Square282();
    int|Err282 r = fail282(true);
    int k = r is SubErr282 ? 1 : 0;
    return configure282(retries = 5) + configure282(name = "x") + o.retries + extend282(1, total = 2)
        + e.retries + s.area() + k;
}

type Options283 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended283 record {|
    *Options283;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err283 distinct error;

type SubErr283 distinct Err283;

type Shape283 distinct object {
    function area() returns int;
};

class Square283 {
    *Shape283;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure283(*Options283 opts) returns int => opts.retries;

function extend283(int base, *Extended283 opts) returns int => base + opts.total;

function fail283(boolean b) returns int|Err283 {
    if b {
        return error SubErr283("x");
    }
    return 1;
}

function run283() returns int {
    Options283 o = {};
    Extended283 e = {retries: 4};
    Shape283 s = new Square283();
    int|Err283 r = fail283(true);
    int k = r is SubErr283 ? 1 : 0;
    return configure283(retries = 5) + configure283(name = "x") + o.retries + extend283(1, total = 2)
        + e.retries + s.area() + k;
}

type Options284 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended284 record {|
    *Options284;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err284 distinct error;

type SubErr284 distinct Err284;

type Shape284 distinct object {
    function area() returns int;
};

class Square284 {
    *Shape284;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure284(*Options284 opts) returns int => opts.retries;

function extend284(int base, *Extended284 opts) returns int => base + opts.total;

function fail284(boolean b) returns int|Err284 {
    if b {
        return error SubErr284("x");
    }
    return 1;
}

function run284() returns int {
    Options284 o = {};
    Extended284 e = {retries: 4};
    Shape284 s = new Square284();
    int|Err284 r = fail284(true);
    int k = r is SubErr284 ? 1 : 0;
    return configure284(retries = 5) + configure284(name = "x") + o.retries + extend284(1, total = 2)
        + e.retries + s.area() + k;
}

type Options285 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended285 record {|
    *Options285;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err285 distinct error;

type SubErr285 distinct Err285;

type Shape285 distinct object {
    function area() returns int;
};

class Square285 {
    *Shape285;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure285(*Options285 opts) returns int => opts.retries;

function extend285(int base, *Extended285 opts) returns int => base + opts.total;

function fail285(boolean b) returns int|Err285 {
    if b {
        return error SubErr285("x");
    }
    return 1;
}

function run285() returns int {
    Options285 o = {};
    Extended285 e = {retries: 4};
    Shape285 s = new Square285();
    int|Err285 r = fail285(true);
    int k = r is SubErr285 ? 1 : 0;
    return configure285(retries = 5) + configure285(name = "x") + o.retries + extend285(1, total = 2)
        + e.retries + s.area() + k;
}

type Options286 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended286 record {|
    *Options286;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err286 distinct error;

type SubErr286 distinct Err286;

type Shape286 distinct object {
    function area() returns int;
};

class Square286 {
    *Shape286;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure286(*Options286 opts) returns int => opts.retries;

function extend286(int base, *Extended286 opts) returns int => base + opts.total;

function fail286(boolean b) returns int|Err286 {
    if b {
        return error SubErr286("x");
    }
    return 1;
}

function run286() returns int {
    Options286 o = {};
    Extended286 e = {retries: 4};
    Shape286 s = new Square286();
    int|Err286 r = fail286(true);
    int k = r is SubErr286 ? 1 : 0;
    return configure286(retries = 5) + configure286(name = "x") + o.retries + extend286(1, total = 2)
        + e.retries + s.area() + k;
}

type Options287 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended287 record {|
    *Options287;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err287 distinct error;

type SubErr287 distinct Err287;

type Shape287 distinct object {
    function area() returns int;
};

class Square287 {
    *Shape287;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure287(*Options287 opts) returns int => opts.retries;

function extend287(int base, *Extended287 opts) returns int => base + opts.total;

function fail287(boolean b) returns int|Err287 {
    if b {
        return error SubErr287("x");
    }
    return 1;
}

function run287() returns int {
    Options287 o = {};
    Extended287 e = {retries: 4};
    Shape287 s = new Square287();
    int|Err287 r = fail287(true);
    int k = r is SubErr287 ? 1 : 0;
    return configure287(retries = 5) + configure287(name = "x") + o.retries + extend287(1, total = 2)
        + e.retries + s.area() + k;
}

type Options288 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended288 record {|
    *Options288;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err288 distinct error;

type SubErr288 distinct Err288;

type Shape288 distinct object {
    function area() returns int;
};

class Square288 {
    *Shape288;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure288(*Options288 opts) returns int => opts.retries;

function extend288(int base, *Extended288 opts) returns int => base + opts.total;

function fail288(boolean b) returns int|Err288 {
    if b {
        return error SubErr288("x");
    }
    return 1;
}

function run288() returns int {
    Options288 o = {};
    Extended288 e = {retries: 4};
    Shape288 s = new Square288();
    int|Err288 r = fail288(true);
    int k = r is SubErr288 ? 1 : 0;
    return configure288(retries = 5) + configure288(name = "x") + o.retries + extend288(1, total = 2)
        + e.retries + s.area() + k;
}

type Options289 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended289 record {|
    *Options289;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err289 distinct error;

type SubErr289 distinct Err289;

type Shape289 distinct object {
    function area() returns int;
};

class Square289 {
    *Shape289;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure289(*Options289 opts) returns int => opts.retries;

function extend289(int base, *Extended289 opts) returns int => base + opts.total;

function fail289(boolean b) returns int|Err289 {
    if b {
        return error SubErr289("x");
    }
    return 1;
}

function run289() returns int {
    Options289 o = {};
    Extended289 e = {retries: 4};
    Shape289 s = new Square289();
    int|Err289 r = fail289(true);
    int k = r is SubErr289 ? 1 : 0;
    return configure289(retries = 5) + configure289(name = "x") + o.retries + extend289(1, total = 2)
        + e.retries + s.area() + k;
}

type Options290 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended290 record {|
    *Options290;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err290 distinct error;

type SubErr290 distinct Err290;

type Shape290 distinct object {
    function area() returns int;
};

class Square290 {
    *Shape290;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure290(*Options290 opts) returns int => opts.retries;

function extend290(int base, *Extended290 opts) returns int => base + opts.total;

function fail290(boolean b) returns int|Err290 {
    if b {
        return error SubErr290("x");
    }
    return 1;
}

function run290() returns int {
    Options290 o = {};
    Extended290 e = {retries: 4};
    Shape290 s = new Square290();
    int|Err290 r = fail290(true);
    int k = r is SubErr290 ? 1 : 0;
    return configure290(retries = 5) + configure290(name = "x") + o.retries + extend290(1, total = 2)
        + e.retries + s.area() + k;
}

type Options291 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended291 record {|
    *Options291;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err291 distinct error;

type SubErr291 distinct Err291;

type Shape291 distinct object {
    function area() returns int;
};

class Square291 {
    *Shape291;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure291(*Options291 opts) returns int => opts.retries;

function extend291(int base, *Extended291 opts) returns int => base + opts.total;

function fail291(boolean b) returns int|Err291 {
    if b {
        return error SubErr291("x");
    }
    return 1;
}

function run291() returns int {
    Options291 o = {};
    Extended291 e = {retries: 4};
    Shape291 s = new Square291();
    int|Err291 r = fail291(true);
    int k = r is SubErr291 ? 1 : 0;
    return configure291(retries = 5) + configure291(name = "x") + o.retries + extend291(1, total = 2)
        + e.retries + s.area() + k;
}

type Options292 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended292 record {|
    *Options292;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err292 distinct error;

type SubErr292 distinct Err292;

type Shape292 distinct object {
    function area() returns int;
};

class Square292 {
    *Shape292;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure292(*Options292 opts) returns int => opts.retries;

function extend292(int base, *Extended292 opts) returns int => base + opts.total;

function fail292(boolean b) returns int|Err292 {
    if b {
        return error SubErr292("x");
    }
    return 1;
}

function run292() returns int {
    Options292 o = {};
    Extended292 e = {retries: 4};
    Shape292 s = new Square292();
    int|Err292 r = fail292(true);
    int k = r is SubErr292 ? 1 : 0;
    return configure292(retries = 5) + configure292(name = "x") + o.retries + extend292(1, total = 2)
        + e.retries + s.area() + k;
}

type Options293 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended293 record {|
    *Options293;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err293 distinct error;

type SubErr293 distinct Err293;

type Shape293 distinct object {
    function area() returns int;
};

class Square293 {
    *Shape293;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure293(*Options293 opts) returns int => opts.retries;

function extend293(int base, *Extended293 opts) returns int => base + opts.total;

function fail293(boolean b) returns int|Err293 {
    if b {
        return error SubErr293("x");
    }
    return 1;
}

function run293() returns int {
    Options293 o = {};
    Extended293 e = {retries: 4};
    Shape293 s = new Square293();
    int|Err293 r = fail293(true);
    int k = r is SubErr293 ? 1 : 0;
    return configure293(retries = 5) + configure293(name = "x") + o.retries + extend293(1, total = 2)
        + e.retries + s.area() + k;
}

type Options294 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended294 record {|
    *Options294;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err294 distinct error;

type SubErr294 distinct Err294;

type Shape294 distinct object {
    function area() returns int;
};

class Square294 {
    *Shape294;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure294(*Options294 opts) returns int => opts.retries;

function extend294(int base, *Extended294 opts) returns int => base + opts.total;

function fail294(boolean b) returns int|Err294 {
    if b {
        return error SubErr294("x");
    }
    return 1;
}

function run294() returns int {
    Options294 o = {};
    Extended294 e = {retries: 4};
    Shape294 s = new Square294();
    int|Err294 r = fail294(true);
    int k = r is SubErr294 ? 1 : 0;
    return configure294(retries = 5) + configure294(name = "x") + o.retries + extend294(1, total = 2)
        + e.retries + s.area() + k;
}

type Options295 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended295 record {|
    *Options295;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err295 distinct error;

type SubErr295 distinct Err295;

type Shape295 distinct object {
    function area() returns int;
};

class Square295 {
    *Shape295;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure295(*Options295 opts) returns int => opts.retries;

function extend295(int base, *Extended295 opts) returns int => base + opts.total;

function fail295(boolean b) returns int|Err295 {
    if b {
        return error SubErr295("x");
    }
    return 1;
}

function run295() returns int {
    Options295 o = {};
    Extended295 e = {retries: 4};
    Shape295 s = new Square295();
    int|Err295 r = fail295(true);
    int k = r is SubErr295 ? 1 : 0;
    return configure295(retries = 5) + configure295(name = "x") + o.retries + extend295(1, total = 2)
        + e.retries + s.area() + k;
}

type Options296 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended296 record {|
    *Options296;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err296 distinct error;

type SubErr296 distinct Err296;

type Shape296 distinct object {
    function area() returns int;
};

class Square296 {
    *Shape296;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure296(*Options296 opts) returns int => opts.retries;

function extend296(int base, *Extended296 opts) returns int => base + opts.total;

function fail296(boolean b) returns int|Err296 {
    if b {
        return error SubErr296("x");
    }
    return 1;
}

function run296() returns int {
    Options296 o = {};
    Extended296 e = {retries: 4};
    Shape296 s = new Square296();
    int|Err296 r = fail296(true);
    int k = r is SubErr296 ? 1 : 0;
    return configure296(retries = 5) + configure296(name = "x") + o.retries + extend296(1, total = 2)
        + e.retries + s.area() + k;
}

type Options297 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended297 record {|
    *Options297;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err297 distinct error;

type SubErr297 distinct Err297;

type Shape297 distinct object {
    function area() returns int;
};

class Square297 {
    *Shape297;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure297(*Options297 opts) returns int => opts.retries;

function extend297(int base, *Extended297 opts) returns int => base + opts.total;

function fail297(boolean b) returns int|Err297 {
    if b {
        return error SubErr297("x");
    }
    return 1;
}

function run297() returns int {
    Options297 o = {};
    Extended297 e = {retries: 4};
    Shape297 s = new Square297();
    int|Err297 r = fail297(true);
    int k = r is SubErr297 ? 1 : 0;
    return configure297(retries = 5) + configure297(name = "x") + o.retries + extend297(1, total = 2)
        + e.retries + s.area() + k;
}

type Options298 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended298 record {|
    *Options298;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err298 distinct error;

type SubErr298 distinct Err298;

type Shape298 distinct object {
    function area() returns int;
};

class Square298 {
    *Shape298;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure298(*Options298 opts) returns int => opts.retries;

function extend298(int base, *Extended298 opts) returns int => base + opts.total;

function fail298(boolean b) returns int|Err298 {
    if b {
        return error SubErr298("x");
    }
    return 1;
}

function run298() returns int {
    Options298 o = {};
    Extended298 e = {retries: 4};
    Shape298 s = new Square298();
    int|Err298 r = fail298(true);
    int k = r is SubErr298 ? 1 : 0;
    return configure298(retries = 5) + configure298(name = "x") + o.retries + extend298(1, total = 2)
        + e.retries + s.area() + k;
}

type Options299 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended299 record {|
    *Options299;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err299 distinct error;

type SubErr299 distinct Err299;

type Shape299 distinct object {
    function area() returns int;
};

class Square299 {
    *Shape299;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure299(*Options299 opts) returns int => opts.retries;

function extend299(int base, *Extended299 opts) returns int => base + opts.total;

function fail299(boolean b) returns int|Err299 {
    if b {
        return error SubErr299("x");
    }
    return 1;
}

function run299() returns int {
    Options299 o = {};
    Extended299 e = {retries: 4};
    Shape299 s = new Square299();
    int|Err299 r = fail299(true);
    int k = r is SubErr299 ? 1 : 0;
    return configure299(retries = 5) + configure299(name = "x") + o.retries + extend299(1, total = 2)
        + e.retries + s.area() + k;
}

type Options300 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended300 record {|
    *Options300;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err300 distinct error;

type SubErr300 distinct Err300;

type Shape300 distinct object {
    function area() returns int;
};

class Square300 {
    *Shape300;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure300(*Options300 opts) returns int => opts.retries;

function extend300(int base, *Extended300 opts) returns int => base + opts.total;

function fail300(boolean b) returns int|Err300 {
    if b {
        return error SubErr300("x");
    }
    return 1;
}

function run300() returns int {
    Options300 o = {};
    Extended300 e = {retries: 4};
    Shape300 s = new Square300();
    int|Err300 r = fail300(true);
    int k = r is SubErr300 ? 1 : 0;
    return configure300(retries = 5) + configure300(name = "x") + o.retries + extend300(1, total = 2)
        + e.retries + s.area() + k;
}

type Options301 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended301 record {|
    *Options301;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err301 distinct error;

type SubErr301 distinct Err301;

type Shape301 distinct object {
    function area() returns int;
};

class Square301 {
    *Shape301;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure301(*Options301 opts) returns int => opts.retries;

function extend301(int base, *Extended301 opts) returns int => base + opts.total;

function fail301(boolean b) returns int|Err301 {
    if b {
        return error SubErr301("x");
    }
    return 1;
}

function run301() returns int {
    Options301 o = {};
    Extended301 e = {retries: 4};
    Shape301 s = new Square301();
    int|Err301 r = fail301(true);
    int k = r is SubErr301 ? 1 : 0;
    return configure301(retries = 5) + configure301(name = "x") + o.retries + extend301(1, total = 2)
        + e.retries + s.area() + k;
}

type Options302 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended302 record {|
    *Options302;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err302 distinct error;

type SubErr302 distinct Err302;

type Shape302 distinct object {
    function area() returns int;
};

class Square302 {
    *Shape302;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure302(*Options302 opts) returns int => opts.retries;

function extend302(int base, *Extended302 opts) returns int => base + opts.total;

function fail302(boolean b) returns int|Err302 {
    if b {
        return error SubErr302("x");
    }
    return 1;
}

function run302() returns int {
    Options302 o = {};
    Extended302 e = {retries: 4};
    Shape302 s = new Square302();
    int|Err302 r = fail302(true);
    int k = r is SubErr302 ? 1 : 0;
    return configure302(retries = 5) + configure302(name = "x") + o.retries + extend302(1, total = 2)
        + e.retries + s.area() + k;
}

type Options303 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended303 record {|
    *Options303;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err303 distinct error;

type SubErr303 distinct Err303;

type Shape303 distinct object {
    function area() returns int;
};

class Square303 {
    *Shape303;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure303(*Options303 opts) returns int => opts.retries;

function extend303(int base, *Extended303 opts) returns int => base + opts.total;

function fail303(boolean b) returns int|Err303 {
    if b {
        return error SubErr303("x");
    }
    return 1;
}

function run303() returns int {
    Options303 o = {};
    Extended303 e = {retries: 4};
    Shape303 s = new Square303();
    int|Err303 r = fail303(true);
    int k = r is SubErr303 ? 1 : 0;
    return configure303(retries = 5) + configure303(name = "x") + o.retries + extend303(1, total = 2)
        + e.retries + s.area() + k;
}

type Options304 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended304 record {|
    *Options304;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err304 distinct error;

type SubErr304 distinct Err304;

type Shape304 distinct object {
    function area() returns int;
};

class Square304 {
    *Shape304;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure304(*Options304 opts) returns int => opts.retries;

function extend304(int base, *Extended304 opts) returns int => base + opts.total;

function fail304(boolean b) returns int|Err304 {
    if b {
        return error SubErr304("x");
    }
    return 1;
}

function run304() returns int {
    Options304 o = {};
    Extended304 e = {retries: 4};
    Shape304 s = new Square304();
    int|Err304 r = fail304(true);
    int k = r is SubErr304 ? 1 : 0;
    return configure304(retries = 5) + configure304(name = "x") + o.retries + extend304(1, total = 2)
        + e.retries + s.area() + k;
}

type Options305 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended305 record {|
    *Options305;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err305 distinct error;

type SubErr305 distinct Err305;

type Shape305 distinct object {
    function area() returns int;
};

class Square305 {
    *Shape305;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure305(*Options305 opts) returns int => opts.retries;

function extend305(int base, *Extended305 opts) returns int => base + opts.total;

function fail305(boolean b) returns int|Err305 {
    if b {
        return error SubErr305("x");
    }
    return 1;
}

function run305() returns int {
    Options305 o = {};
    Extended305 e = {retries: 4};
    Shape305 s = new Square305();
    int|Err305 r = fail305(true);
    int k = r is SubErr305 ? 1 : 0;
    return configure305(retries = 5) + configure305(name = "x") + o.retries + extend305(1, total = 2)
        + e.retries + s.area() + k;
}

type Options306 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended306 record {|
    *Options306;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err306 distinct error;

type SubErr306 distinct Err306;

type Shape306 distinct object {
    function area() returns int;
};

class Square306 {
    *Shape306;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure306(*Options306 opts) returns int => opts.retries;

function extend306(int base, *Extended306 opts) returns int => base + opts.total;

function fail306(boolean b) returns int|Err306 {
    if b {
        return error SubErr306("x");
    }
    return 1;
}

function run306() returns int {
    Options306 o = {};
    Extended306 e = {retries: 4};
    Shape306 s = new Square306();
    int|Err306 r = fail306(true);
    int k = r is SubErr306 ? 1 : 0;
    return configure306(retries = 5) + configure306(name = "x") + o.retries + extend306(1, total = 2)
        + e.retries + s.area() + k;
}

type Options307 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended307 record {|
    *Options307;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err307 distinct error;

type SubErr307 distinct Err307;

type Shape307 distinct object {
    function area() returns int;
};

class Square307 {
    *Shape307;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure307(*Options307 opts) returns int => opts.retries;

function extend307(int base, *Extended307 opts) returns int => base + opts.total;

function fail307(boolean b) returns int|Err307 {
    if b {
        return error SubErr307("x");
    }
    return 1;
}

function run307() returns int {
    Options307 o = {};
    Extended307 e = {retries: 4};
    Shape307 s = new Square307();
    int|Err307 r = fail307(true);
    int k = r is SubErr307 ? 1 : 0;
    return configure307(retries = 5) + configure307(name = "x") + o.retries + extend307(1, total = 2)
        + e.retries + s.area() + k;
}

type Options308 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended308 record {|
    *Options308;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err308 distinct error;

type SubErr308 distinct Err308;

type Shape308 distinct object {
    function area() returns int;
};

class Square308 {
    *Shape308;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure308(*Options308 opts) returns int => opts.retries;

function extend308(int base, *Extended308 opts) returns int => base + opts.total;

function fail308(boolean b) returns int|Err308 {
    if b {
        return error SubErr308("x");
    }
    return 1;
}

function run308() returns int {
    Options308 o = {};
    Extended308 e = {retries: 4};
    Shape308 s = new Square308();
    int|Err308 r = fail308(true);
    int k = r is SubErr308 ? 1 : 0;
    return configure308(retries = 5) + configure308(name = "x") + o.retries + extend308(1, total = 2)
        + e.retries + s.area() + k;
}

type Options309 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended309 record {|
    *Options309;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err309 distinct error;

type SubErr309 distinct Err309;

type Shape309 distinct object {
    function area() returns int;
};

class Square309 {
    *Shape309;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure309(*Options309 opts) returns int => opts.retries;

function extend309(int base, *Extended309 opts) returns int => base + opts.total;

function fail309(boolean b) returns int|Err309 {
    if b {
        return error SubErr309("x");
    }
    return 1;
}

function run309() returns int {
    Options309 o = {};
    Extended309 e = {retries: 4};
    Shape309 s = new Square309();
    int|Err309 r = fail309(true);
    int k = r is SubErr309 ? 1 : 0;
    return configure309(retries = 5) + configure309(name = "x") + o.retries + extend309(1, total = 2)
        + e.retries + s.area() + k;
}

type Options310 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended310 record {|
    *Options310;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err310 distinct error;

type SubErr310 distinct Err310;

type Shape310 distinct object {
    function area() returns int;
};

class Square310 {
    *Shape310;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure310(*Options310 opts) returns int => opts.retries;

function extend310(int base, *Extended310 opts) returns int => base + opts.total;

function fail310(boolean b) returns int|Err310 {
    if b {
        return error SubErr310("x");
    }
    return 1;
}

function run310() returns int {
    Options310 o = {};
    Extended310 e = {retries: 4};
    Shape310 s = new Square310();
    int|Err310 r = fail310(true);
    int k = r is SubErr310 ? 1 : 0;
    return configure310(retries = 5) + configure310(name = "x") + o.retries + extend310(1, total = 2)
        + e.retries + s.area() + k;
}

type Options311 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended311 record {|
    *Options311;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err311 distinct error;

type SubErr311 distinct Err311;

type Shape311 distinct object {
    function area() returns int;
};

class Square311 {
    *Shape311;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure311(*Options311 opts) returns int => opts.retries;

function extend311(int base, *Extended311 opts) returns int => base + opts.total;

function fail311(boolean b) returns int|Err311 {
    if b {
        return error SubErr311("x");
    }
    return 1;
}

function run311() returns int {
    Options311 o = {};
    Extended311 e = {retries: 4};
    Shape311 s = new Square311();
    int|Err311 r = fail311(true);
    int k = r is SubErr311 ? 1 : 0;
    return configure311(retries = 5) + configure311(name = "x") + o.retries + extend311(1, total = 2)
        + e.retries + s.area() + k;
}

type Options312 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended312 record {|
    *Options312;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err312 distinct error;

type SubErr312 distinct Err312;

type Shape312 distinct object {
    function area() returns int;
};

class Square312 {
    *Shape312;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure312(*Options312 opts) returns int => opts.retries;

function extend312(int base, *Extended312 opts) returns int => base + opts.total;

function fail312(boolean b) returns int|Err312 {
    if b {
        return error SubErr312("x");
    }
    return 1;
}

function run312() returns int {
    Options312 o = {};
    Extended312 e = {retries: 4};
    Shape312 s = new Square312();
    int|Err312 r = fail312(true);
    int k = r is SubErr312 ? 1 : 0;
    return configure312(retries = 5) + configure312(name = "x") + o.retries + extend312(1, total = 2)
        + e.retries + s.area() + k;
}

type Options313 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended313 record {|
    *Options313;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err313 distinct error;

type SubErr313 distinct Err313;

type Shape313 distinct object {
    function area() returns int;
};

class Square313 {
    *Shape313;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure313(*Options313 opts) returns int => opts.retries;

function extend313(int base, *Extended313 opts) returns int => base + opts.total;

function fail313(boolean b) returns int|Err313 {
    if b {
        return error SubErr313("x");
    }
    return 1;
}

function run313() returns int {
    Options313 o = {};
    Extended313 e = {retries: 4};
    Shape313 s = new Square313();
    int|Err313 r = fail313(true);
    int k = r is SubErr313 ? 1 : 0;
    return configure313(retries = 5) + configure313(name = "x") + o.retries + extend313(1, total = 2)
        + e.retries + s.area() + k;
}

type Options314 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended314 record {|
    *Options314;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err314 distinct error;

type SubErr314 distinct Err314;

type Shape314 distinct object {
    function area() returns int;
};

class Square314 {
    *Shape314;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure314(*Options314 opts) returns int => opts.retries;

function extend314(int base, *Extended314 opts) returns int => base + opts.total;

function fail314(boolean b) returns int|Err314 {
    if b {
        return error SubErr314("x");
    }
    return 1;
}

function run314() returns int {
    Options314 o = {};
    Extended314 e = {retries: 4};
    Shape314 s = new Square314();
    int|Err314 r = fail314(true);
    int k = r is SubErr314 ? 1 : 0;
    return configure314(retries = 5) + configure314(name = "x") + o.retries + extend314(1, total = 2)
        + e.retries + s.area() + k;
}

type Options315 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended315 record {|
    *Options315;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err315 distinct error;

type SubErr315 distinct Err315;

type Shape315 distinct object {
    function area() returns int;
};

class Square315 {
    *Shape315;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure315(*Options315 opts) returns int => opts.retries;

function extend315(int base, *Extended315 opts) returns int => base + opts.total;

function fail315(boolean b) returns int|Err315 {
    if b {
        return error SubErr315("x");
    }
    return 1;
}

function run315() returns int {
    Options315 o = {};
    Extended315 e = {retries: 4};
    Shape315 s = new Square315();
    int|Err315 r = fail315(true);
    int k = r is SubErr315 ? 1 : 0;
    return configure315(retries = 5) + configure315(name = "x") + o.retries + extend315(1, total = 2)
        + e.retries + s.area() + k;
}

type Options316 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended316 record {|
    *Options316;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err316 distinct error;

type SubErr316 distinct Err316;

type Shape316 distinct object {
    function area() returns int;
};

class Square316 {
    *Shape316;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure316(*Options316 opts) returns int => opts.retries;

function extend316(int base, *Extended316 opts) returns int => base + opts.total;

function fail316(boolean b) returns int|Err316 {
    if b {
        return error SubErr316("x");
    }
    return 1;
}

function run316() returns int {
    Options316 o = {};
    Extended316 e = {retries: 4};
    Shape316 s = new Square316();
    int|Err316 r = fail316(true);
    int k = r is SubErr316 ? 1 : 0;
    return configure316(retries = 5) + configure316(name = "x") + o.retries + extend316(1, total = 2)
        + e.retries + s.area() + k;
}

type Options317 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended317 record {|
    *Options317;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err317 distinct error;

type SubErr317 distinct Err317;

type Shape317 distinct object {
    function area() returns int;
};

class Square317 {
    *Shape317;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure317(*Options317 opts) returns int => opts.retries;

function extend317(int base, *Extended317 opts) returns int => base + opts.total;

function fail317(boolean b) returns int|Err317 {
    if b {
        return error SubErr317("x");
    }
    return 1;
}

function run317() returns int {
    Options317 o = {};
    Extended317 e = {retries: 4};
    Shape317 s = new Square317();
    int|Err317 r = fail317(true);
    int k = r is SubErr317 ? 1 : 0;
    return configure317(retries = 5) + configure317(name = "x") + o.retries + extend317(1, total = 2)
        + e.retries + s.area() + k;
}

type Options318 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended318 record {|
    *Options318;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err318 distinct error;

type SubErr318 distinct Err318;

type Shape318 distinct object {
    function area() returns int;
};

class Square318 {
    *Shape318;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure318(*Options318 opts) returns int => opts.retries;

function extend318(int base, *Extended318 opts) returns int => base + opts.total;

function fail318(boolean b) returns int|Err318 {
    if b {
        return error SubErr318("x");
    }
    return 1;
}

function run318() returns int {
    Options318 o = {};
    Extended318 e = {retries: 4};
    Shape318 s = new Square318();
    int|Err318 r = fail318(true);
    int k = r is SubErr318 ? 1 : 0;
    return configure318(retries = 5) + configure318(name = "x") + o.retries + extend318(1, total = 2)
        + e.retries + s.area() + k;
}

type Options319 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended319 record {|
    *Options319;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err319 distinct error;

type SubErr319 distinct Err319;

type Shape319 distinct object {
    function area() returns int;
};

class Square319 {
    *Shape319;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure319(*Options319 opts) returns int => opts.retries;

function extend319(int base, *Extended319 opts) returns int => base + opts.total;

function fail319(boolean b) returns int|Err319 {
    if b {
        return error SubErr319("x");
    }
    return 1;
}

function run319() returns int {
    Options319 o = {};
    Extended319 e = {retries: 4};
    Shape319 s = new Square319();
    int|Err319 r = fail319(true);
    int k = r is SubErr319 ? 1 : 0;
    return configure319(retries = 5) + configure319(name = "x") + o.retries + extend319(1, total = 2)
        + e.retries + s.area() + k;
}

type Options320 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended320 record {|
    *Options320;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err320 distinct error;

type SubErr320 distinct Err320;

type Shape320 distinct object {
    function area() returns int;
};

class Square320 {
    *Shape320;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure320(*Options320 opts) returns int => opts.retries;

function extend320(int base, *Extended320 opts) returns int => base + opts.total;

function fail320(boolean b) returns int|Err320 {
    if b {
        return error SubErr320("x");
    }
    return 1;
}

function run320() returns int {
    Options320 o = {};
    Extended320 e = {retries: 4};
    Shape320 s = new Square320();
    int|Err320 r = fail320(true);
    int k = r is SubErr320 ? 1 : 0;
    return configure320(retries = 5) + configure320(name = "x") + o.retries + extend320(1, total = 2)
        + e.retries + s.area() + k;
}

type Options321 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended321 record {|
    *Options321;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err321 distinct error;

type SubErr321 distinct Err321;

type Shape321 distinct object {
    function area() returns int;
};

class Square321 {
    *Shape321;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure321(*Options321 opts) returns int => opts.retries;

function extend321(int base, *Extended321 opts) returns int => base + opts.total;

function fail321(boolean b) returns int|Err321 {
    if b {
        return error SubErr321("x");
    }
    return 1;
}

function run321() returns int {
    Options321 o = {};
    Extended321 e = {retries: 4};
    Shape321 s = new Square321();
    int|Err321 r = fail321(true);
    int k = r is SubErr321 ? 1 : 0;
    return configure321(retries = 5) + configure321(name = "x") + o.retries + extend321(1, total = 2)
        + e.retries + s.area() + k;
}

type Options322 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended322 record {|
    *Options322;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err322 distinct error;

type SubErr322 distinct Err322;

type Shape322 distinct object {
    function area() returns int;
};

class Square322 {
    *Shape322;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure322(*Options322 opts) returns int => opts.retries;

function extend322(int base, *Extended322 opts) returns int => base + opts.total;

function fail322(boolean b) returns int|Err322 {
    if b {
        return error SubErr322("x");
    }
    return 1;
}

function run322() returns int {
    Options322 o = {};
    Extended322 e = {retries: 4};
    Shape322 s = new Square322();
    int|Err322 r = fail322(true);
    int k = r is SubErr322 ? 1 : 0;
    return configure322(retries = 5) + configure322(name = "x") + o.retries + extend322(1, total = 2)
        + e.retries + s.area() + k;
}

type Options323 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended323 record {|
    *Options323;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err323 distinct error;

type SubErr323 distinct Err323;

type Shape323 distinct object {
    function area() returns int;
};

class Square323 {
    *Shape323;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure323(*Options323 opts) returns int => opts.retries;

function extend323(int base, *Extended323 opts) returns int => base + opts.total;

function fail323(boolean b) returns int|Err323 {
    if b {
        return error SubErr323("x");
    }
    return 1;
}

function run323() returns int {
    Options323 o = {};
    Extended323 e = {retries: 4};
    Shape323 s = new Square323();
    int|Err323 r = fail323(true);
    int k = r is SubErr323 ? 1 : 0;
    return configure323(retries = 5) + configure323(name = "x") + o.retries + extend323(1, total = 2)
        + e.retries + s.area() + k;
}

type Options324 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended324 record {|
    *Options324;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err324 distinct error;

type SubErr324 distinct Err324;

type Shape324 distinct object {
    function area() returns int;
};

class Square324 {
    *Shape324;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure324(*Options324 opts) returns int => opts.retries;

function extend324(int base, *Extended324 opts) returns int => base + opts.total;

function fail324(boolean b) returns int|Err324 {
    if b {
        return error SubErr324("x");
    }
    return 1;
}

function run324() returns int {
    Options324 o = {};
    Extended324 e = {retries: 4};
    Shape324 s = new Square324();
    int|Err324 r = fail324(true);
    int k = r is SubErr324 ? 1 : 0;
    return configure324(retries = 5) + configure324(name = "x") + o.retries + extend324(1, total = 2)
        + e.retries + s.area() + k;
}

type Options325 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended325 record {|
    *Options325;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err325 distinct error;

type SubErr325 distinct Err325;

type Shape325 distinct object {
    function area() returns int;
};

class Square325 {
    *Shape325;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure325(*Options325 opts) returns int => opts.retries;

function extend325(int base, *Extended325 opts) returns int => base + opts.total;

function fail325(boolean b) returns int|Err325 {
    if b {
        return error SubErr325("x");
    }
    return 1;
}

function run325() returns int {
    Options325 o = {};
    Extended325 e = {retries: 4};
    Shape325 s = new Square325();
    int|Err325 r = fail325(true);
    int k = r is SubErr325 ? 1 : 0;
    return configure325(retries = 5) + configure325(name = "x") + o.retries + extend325(1, total = 2)
        + e.retries + s.area() + k;
}

type Options326 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended326 record {|
    *Options326;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err326 distinct error;

type SubErr326 distinct Err326;

type Shape326 distinct object {
    function area() returns int;
};

class Square326 {
    *Shape326;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure326(*Options326 opts) returns int => opts.retries;

function extend326(int base, *Extended326 opts) returns int => base + opts.total;

function fail326(boolean b) returns int|Err326 {
    if b {
        return error SubErr326("x");
    }
    return 1;
}

function run326() returns int {
    Options326 o = {};
    Extended326 e = {retries: 4};
    Shape326 s = new Square326();
    int|Err326 r = fail326(true);
    int k = r is SubErr326 ? 1 : 0;
    return configure326(retries = 5) + configure326(name = "x") + o.retries + extend326(1, total = 2)
        + e.retries + s.area() + k;
}

type Options327 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended327 record {|
    *Options327;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err327 distinct error;

type SubErr327 distinct Err327;

type Shape327 distinct object {
    function area() returns int;
};

class Square327 {
    *Shape327;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure327(*Options327 opts) returns int => opts.retries;

function extend327(int base, *Extended327 opts) returns int => base + opts.total;

function fail327(boolean b) returns int|Err327 {
    if b {
        return error SubErr327("x");
    }
    return 1;
}

function run327() returns int {
    Options327 o = {};
    Extended327 e = {retries: 4};
    Shape327 s = new Square327();
    int|Err327 r = fail327(true);
    int k = r is SubErr327 ? 1 : 0;
    return configure327(retries = 5) + configure327(name = "x") + o.retries + extend327(1, total = 2)
        + e.retries + s.area() + k;
}

type Options328 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended328 record {|
    *Options328;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err328 distinct error;

type SubErr328 distinct Err328;

type Shape328 distinct object {
    function area() returns int;
};

class Square328 {
    *Shape328;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure328(*Options328 opts) returns int => opts.retries;

function extend328(int base, *Extended328 opts) returns int => base + opts.total;

function fail328(boolean b) returns int|Err328 {
    if b {
        return error SubErr328("x");
    }
    return 1;
}

function run328() returns int {
    Options328 o = {};
    Extended328 e = {retries: 4};
    Shape328 s = new Square328();
    int|Err328 r = fail328(true);
    int k = r is SubErr328 ? 1 : 0;
    return configure328(retries = 5) + configure328(name = "x") + o.retries + extend328(1, total = 2)
        + e.retries + s.area() + k;
}

type Options329 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended329 record {|
    *Options329;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err329 distinct error;

type SubErr329 distinct Err329;

type Shape329 distinct object {
    function area() returns int;
};

class Square329 {
    *Shape329;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure329(*Options329 opts) returns int => opts.retries;

function extend329(int base, *Extended329 opts) returns int => base + opts.total;

function fail329(boolean b) returns int|Err329 {
    if b {
        return error SubErr329("x");
    }
    return 1;
}

function run329() returns int {
    Options329 o = {};
    Extended329 e = {retries: 4};
    Shape329 s = new Square329();
    int|Err329 r = fail329(true);
    int k = r is SubErr329 ? 1 : 0;
    return configure329(retries = 5) + configure329(name = "x") + o.retries + extend329(1, total = 2)
        + e.retries + s.area() + k;
}

type Options330 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended330 record {|
    *Options330;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err330 distinct error;

type SubErr330 distinct Err330;

type Shape330 distinct object {
    function area() returns int;
};

class Square330 {
    *Shape330;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure330(*Options330 opts) returns int => opts.retries;

function extend330(int base, *Extended330 opts) returns int => base + opts.total;

function fail330(boolean b) returns int|Err330 {
    if b {
        return error SubErr330("x");
    }
    return 1;
}

function run330() returns int {
    Options330 o = {};
    Extended330 e = {retries: 4};
    Shape330 s = new Square330();
    int|Err330 r = fail330(true);
    int k = r is SubErr330 ? 1 : 0;
    return configure330(retries = 5) + configure330(name = "x") + o.retries + extend330(1, total = 2)
        + e.retries + s.area() + k;
}

type Options331 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended331 record {|
    *Options331;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err331 distinct error;

type SubErr331 distinct Err331;

type Shape331 distinct object {
    function area() returns int;
};

class Square331 {
    *Shape331;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure331(*Options331 opts) returns int => opts.retries;

function extend331(int base, *Extended331 opts) returns int => base + opts.total;

function fail331(boolean b) returns int|Err331 {
    if b {
        return error SubErr331("x");
    }
    return 1;
}

function run331() returns int {
    Options331 o = {};
    Extended331 e = {retries: 4};
    Shape331 s = new Square331();
    int|Err331 r = fail331(true);
    int k = r is SubErr331 ? 1 : 0;
    return configure331(retries = 5) + configure331(name = "x") + o.retries + extend331(1, total = 2)
        + e.retries + s.area() + k;
}

type Options332 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended332 record {|
    *Options332;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err332 distinct error;

type SubErr332 distinct Err332;

type Shape332 distinct object {
    function area() returns int;
};

class Square332 {
    *Shape332;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure332(*Options332 opts) returns int => opts.retries;

function extend332(int base, *Extended332 opts) returns int => base + opts.total;

function fail332(boolean b) returns int|Err332 {
    if b {
        return error SubErr332("x");
    }
    return 1;
}

function run332() returns int {
    Options332 o = {};
    Extended332 e = {retries: 4};
    Shape332 s = new Square332();
    int|Err332 r = fail332(true);
    int k = r is SubErr332 ? 1 : 0;
    return configure332(retries = 5) + configure332(name = "x") + o.retries + extend332(1, total = 2)
        + e.retries + s.area() + k;
}

type Options333 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended333 record {|
    *Options333;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err333 distinct error;

type SubErr333 distinct Err333;

type Shape333 distinct object {
    function area() returns int;
};

class Square333 {
    *Shape333;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure333(*Options333 opts) returns int => opts.retries;

function extend333(int base, *Extended333 opts) returns int => base + opts.total;

function fail333(boolean b) returns int|Err333 {
    if b {
        return error SubErr333("x");
    }
    return 1;
}

function run333() returns int {
    Options333 o = {};
    Extended333 e = {retries: 4};
    Shape333 s = new Square333();
    int|Err333 r = fail333(true);
    int k = r is SubErr333 ? 1 : 0;
    return configure333(retries = 5) + configure333(name = "x") + o.retries + extend333(1, total = 2)
        + e.retries + s.area() + k;
}

type Options334 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended334 record {|
    *Options334;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err334 distinct error;

type SubErr334 distinct Err334;

type Shape334 distinct object {
    function area() returns int;
};

class Square334 {
    *Shape334;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure334(*Options334 opts) returns int => opts.retries;

function extend334(int base, *Extended334 opts) returns int => base + opts.total;

function fail334(boolean b) returns int|Err334 {
    if b {
        return error SubErr334("x");
    }
    return 1;
}

function run334() returns int {
    Options334 o = {};
    Extended334 e = {retries: 4};
    Shape334 s = new Square334();
    int|Err334 r = fail334(true);
    int k = r is SubErr334 ? 1 : 0;
    return configure334(retries = 5) + configure334(name = "x") + o.retries + extend334(1, total = 2)
        + e.retries + s.area() + k;
}

type Options335 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended335 record {|
    *Options335;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err335 distinct error;

type SubErr335 distinct Err335;

type Shape335 distinct object {
    function area() returns int;
};

class Square335 {
    *Shape335;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure335(*Options335 opts) returns int => opts.retries;

function extend335(int base, *Extended335 opts) returns int => base + opts.total;

function fail335(boolean b) returns int|Err335 {
    if b {
        return error SubErr335("x");
    }
    return 1;
}

function run335() returns int {
    Options335 o = {};
    Extended335 e = {retries: 4};
    Shape335 s = new Square335();
    int|Err335 r = fail335(true);
    int k = r is SubErr335 ? 1 : 0;
    return configure335(retries = 5) + configure335(name = "x") + o.retries + extend335(1, total = 2)
        + e.retries + s.area() + k;
}

type Options336 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended336 record {|
    *Options336;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err336 distinct error;

type SubErr336 distinct Err336;

type Shape336 distinct object {
    function area() returns int;
};

class Square336 {
    *Shape336;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure336(*Options336 opts) returns int => opts.retries;

function extend336(int base, *Extended336 opts) returns int => base + opts.total;

function fail336(boolean b) returns int|Err336 {
    if b {
        return error SubErr336("x");
    }
    return 1;
}

function run336() returns int {
    Options336 o = {};
    Extended336 e = {retries: 4};
    Shape336 s = new Square336();
    int|Err336 r = fail336(true);
    int k = r is SubErr336 ? 1 : 0;
    return configure336(retries = 5) + configure336(name = "x") + o.retries + extend336(1, total = 2)
        + e.retries + s.area() + k;
}

type Options337 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended337 record {|
    *Options337;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err337 distinct error;

type SubErr337 distinct Err337;

type Shape337 distinct object {
    function area() returns int;
};

class Square337 {
    *Shape337;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure337(*Options337 opts) returns int => opts.retries;

function extend337(int base, *Extended337 opts) returns int => base + opts.total;

function fail337(boolean b) returns int|Err337 {
    if b {
        return error SubErr337("x");
    }
    return 1;
}

function run337() returns int {
    Options337 o = {};
    Extended337 e = {retries: 4};
    Shape337 s = new Square337();
    int|Err337 r = fail337(true);
    int k = r is SubErr337 ? 1 : 0;
    return configure337(retries = 5) + configure337(name = "x") + o.retries + extend337(1, total = 2)
        + e.retries + s.area() + k;
}

type Options338 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended338 record {|
    *Options338;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err338 distinct error;

type SubErr338 distinct Err338;

type Shape338 distinct object {
    function area() returns int;
};

class Square338 {
    *Shape338;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure338(*Options338 opts) returns int => opts.retries;

function extend338(int base, *Extended338 opts) returns int => base + opts.total;

function fail338(boolean b) returns int|Err338 {
    if b {
        return error SubErr338("x");
    }
    return 1;
}

function run338() returns int {
    Options338 o = {};
    Extended338 e = {retries: 4};
    Shape338 s = new Square338();
    int|Err338 r = fail338(true);
    int k = r is SubErr338 ? 1 : 0;
    return configure338(retries = 5) + configure338(name = "x") + o.retries + extend338(1, total = 2)
        + e.retries + s.area() + k;
}

type Options339 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended339 record {|
    *Options339;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err339 distinct error;

type SubErr339 distinct Err339;

type Shape339 distinct object {
    function area() returns int;
};

class Square339 {
    *Shape339;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure339(*Options339 opts) returns int => opts.retries;

function extend339(int base, *Extended339 opts) returns int => base + opts.total;

function fail339(boolean b) returns int|Err339 {
    if b {
        return error SubErr339("x");
    }
    return 1;
}

function run339() returns int {
    Options339 o = {};
    Extended339 e = {retries: 4};
    Shape339 s = new Square339();
    int|Err339 r = fail339(true);
    int k = r is SubErr339 ? 1 : 0;
    return configure339(retries = 5) + configure339(name = "x") + o.retries + extend339(1, total = 2)
        + e.retries + s.area() + k;
}

type Options340 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended340 record {|
    *Options340;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err340 distinct error;

type SubErr340 distinct Err340;

type Shape340 distinct object {
    function area() returns int;
};

class Square340 {
    *Shape340;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure340(*Options340 opts) returns int => opts.retries;

function extend340(int base, *Extended340 opts) returns int => base + opts.total;

function fail340(boolean b) returns int|Err340 {
    if b {
        return error SubErr340("x");
    }
    return 1;
}

function run340() returns int {
    Options340 o = {};
    Extended340 e = {retries: 4};
    Shape340 s = new Square340();
    int|Err340 r = fail340(true);
    int k = r is SubErr340 ? 1 : 0;
    return configure340(retries = 5) + configure340(name = "x") + o.retries + extend340(1, total = 2)
        + e.retries + s.area() + k;
}

type Options341 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended341 record {|
    *Options341;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err341 distinct error;

type SubErr341 distinct Err341;

type Shape341 distinct object {
    function area() returns int;
};

class Square341 {
    *Shape341;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure341(*Options341 opts) returns int => opts.retries;

function extend341(int base, *Extended341 opts) returns int => base + opts.total;

function fail341(boolean b) returns int|Err341 {
    if b {
        return error SubErr341("x");
    }
    return 1;
}

function run341() returns int {
    Options341 o = {};
    Extended341 e = {retries: 4};
    Shape341 s = new Square341();
    int|Err341 r = fail341(true);
    int k = r is SubErr341 ? 1 : 0;
    return configure341(retries = 5) + configure341(name = "x") + o.retries + extend341(1, total = 2)
        + e.retries + s.area() + k;
}

type Options342 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended342 record {|
    *Options342;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err342 distinct error;

type SubErr342 distinct Err342;

type Shape342 distinct object {
    function area() returns int;
};

class Square342 {
    *Shape342;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure342(*Options342 opts) returns int => opts.retries;

function extend342(int base, *Extended342 opts) returns int => base + opts.total;

function fail342(boolean b) returns int|Err342 {
    if b {
        return error SubErr342("x");
    }
    return 1;
}

function run342() returns int {
    Options342 o = {};
    Extended342 e = {retries: 4};
    Shape342 s = new Square342();
    int|Err342 r = fail342(true);
    int k = r is SubErr342 ? 1 : 0;
    return configure342(retries = 5) + configure342(name = "x") + o.retries + extend342(1, total = 2)
        + e.retries + s.area() + k;
}

type Options343 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended343 record {|
    *Options343;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err343 distinct error;

type SubErr343 distinct Err343;

type Shape343 distinct object {
    function area() returns int;
};

class Square343 {
    *Shape343;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure343(*Options343 opts) returns int => opts.retries;

function extend343(int base, *Extended343 opts) returns int => base + opts.total;

function fail343(boolean b) returns int|Err343 {
    if b {
        return error SubErr343("x");
    }
    return 1;
}

function run343() returns int {
    Options343 o = {};
    Extended343 e = {retries: 4};
    Shape343 s = new Square343();
    int|Err343 r = fail343(true);
    int k = r is SubErr343 ? 1 : 0;
    return configure343(retries = 5) + configure343(name = "x") + o.retries + extend343(1, total = 2)
        + e.retries + s.area() + k;
}

type Options344 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended344 record {|
    *Options344;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err344 distinct error;

type SubErr344 distinct Err344;

type Shape344 distinct object {
    function area() returns int;
};

class Square344 {
    *Shape344;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure344(*Options344 opts) returns int => opts.retries;

function extend344(int base, *Extended344 opts) returns int => base + opts.total;

function fail344(boolean b) returns int|Err344 {
    if b {
        return error SubErr344("x");
    }
    return 1;
}

function run344() returns int {
    Options344 o = {};
    Extended344 e = {retries: 4};
    Shape344 s = new Square344();
    int|Err344 r = fail344(true);
    int k = r is SubErr344 ? 1 : 0;
    return configure344(retries = 5) + configure344(name = "x") + o.retries + extend344(1, total = 2)
        + e.retries + s.area() + k;
}

type Options345 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended345 record {|
    *Options345;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err345 distinct error;

type SubErr345 distinct Err345;

type Shape345 distinct object {
    function area() returns int;
};

class Square345 {
    *Shape345;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure345(*Options345 opts) returns int => opts.retries;

function extend345(int base, *Extended345 opts) returns int => base + opts.total;

function fail345(boolean b) returns int|Err345 {
    if b {
        return error SubErr345("x");
    }
    return 1;
}

function run345() returns int {
    Options345 o = {};
    Extended345 e = {retries: 4};
    Shape345 s = new Square345();
    int|Err345 r = fail345(true);
    int k = r is SubErr345 ? 1 : 0;
    return configure345(retries = 5) + configure345(name = "x") + o.retries + extend345(1, total = 2)
        + e.retries + s.area() + k;
}

type Options346 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended346 record {|
    *Options346;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err346 distinct error;

type SubErr346 distinct Err346;

type Shape346 distinct object {
    function area() returns int;
};

class Square346 {
    *Shape346;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure346(*Options346 opts) returns int => opts.retries;

function extend346(int base, *Extended346 opts) returns int => base + opts.total;

function fail346(boolean b) returns int|Err346 {
    if b {
        return error SubErr346("x");
    }
    return 1;
}

function run346() returns int {
    Options346 o = {};
    Extended346 e = {retries: 4};
    Shape346 s = new Square346();
    int|Err346 r = fail346(true);
    int k = r is SubErr346 ? 1 : 0;
    return configure346(retries = 5) + configure346(name = "x") + o.retries + extend346(1, total = 2)
        + e.retries + s.area() + k;
}

type Options347 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended347 record {|
    *Options347;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err347 distinct error;

type SubErr347 distinct Err347;

type Shape347 distinct object {
    function area() returns int;
};

class Square347 {
    *Shape347;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure347(*Options347 opts) returns int => opts.retries;

function extend347(int base, *Extended347 opts) returns int => base + opts.total;

function fail347(boolean b) returns int|Err347 {
    if b {
        return error SubErr347("x");
    }
    return 1;
}

function run347() returns int {
    Options347 o = {};
    Extended347 e = {retries: 4};
    Shape347 s = new Square347();
    int|Err347 r = fail347(true);
    int k = r is SubErr347 ? 1 : 0;
    return configure347(retries = 5) + configure347(name = "x") + o.retries + extend347(1, total = 2)
        + e.retries + s.area() + k;
}

type Options348 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended348 record {|
    *Options348;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err348 distinct error;

type SubErr348 distinct Err348;

type Shape348 distinct object {
    function area() returns int;
};

class Square348 {
    *Shape348;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure348(*Options348 opts) returns int => opts.retries;

function extend348(int base, *Extended348 opts) returns int => base + opts.total;

function fail348(boolean b) returns int|Err348 {
    if b {
        return error SubErr348("x");
    }
    return 1;
}

function run348() returns int {
    Options348 o = {};
    Extended348 e = {retries: 4};
    Shape348 s = new Square348();
    int|Err348 r = fail348(true);
    int k = r is SubErr348 ? 1 : 0;
    return configure348(retries = 5) + configure348(name = "x") + o.retries + extend348(1, total = 2)
        + e.retries + s.area() + k;
}

type Options349 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended349 record {|
    *Options349;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err349 distinct error;

type SubErr349 distinct Err349;

type Shape349 distinct object {
    function area() returns int;
};

class Square349 {
    *Shape349;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure349(*Options349 opts) returns int => opts.retries;

function extend349(int base, *Extended349 opts) returns int => base + opts.total;

function fail349(boolean b) returns int|Err349 {
    if b {
        return error SubErr349("x");
    }
    return 1;
}

function run349() returns int {
    Options349 o = {};
    Extended349 e = {retries: 4};
    Shape349 s = new Square349();
    int|Err349 r = fail349(true);
    int k = r is SubErr349 ? 1 : 0;
    return configure349(retries = 5) + configure349(name = "x") + o.retries + extend349(1, total = 2)
        + e.retries + s.area() + k;
}

type Options350 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended350 record {|
    *Options350;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err350 distinct error;

type SubErr350 distinct Err350;

type Shape350 distinct object {
    function area() returns int;
};

class Square350 {
    *Shape350;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure350(*Options350 opts) returns int => opts.retries;

function extend350(int base, *Extended350 opts) returns int => base + opts.total;

function fail350(boolean b) returns int|Err350 {
    if b {
        return error SubErr350("x");
    }
    return 1;
}

function run350() returns int {
    Options350 o = {};
    Extended350 e = {retries: 4};
    Shape350 s = new Square350();
    int|Err350 r = fail350(true);
    int k = r is SubErr350 ? 1 : 0;
    return configure350(retries = 5) + configure350(name = "x") + o.retries + extend350(1, total = 2)
        + e.retries + s.area() + k;
}

type Options351 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended351 record {|
    *Options351;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err351 distinct error;

type SubErr351 distinct Err351;

type Shape351 distinct object {
    function area() returns int;
};

class Square351 {
    *Shape351;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure351(*Options351 opts) returns int => opts.retries;

function extend351(int base, *Extended351 opts) returns int => base + opts.total;

function fail351(boolean b) returns int|Err351 {
    if b {
        return error SubErr351("x");
    }
    return 1;
}

function run351() returns int {
    Options351 o = {};
    Extended351 e = {retries: 4};
    Shape351 s = new Square351();
    int|Err351 r = fail351(true);
    int k = r is SubErr351 ? 1 : 0;
    return configure351(retries = 5) + configure351(name = "x") + o.retries + extend351(1, total = 2)
        + e.retries + s.area() + k;
}

type Options352 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended352 record {|
    *Options352;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err352 distinct error;

type SubErr352 distinct Err352;

type Shape352 distinct object {
    function area() returns int;
};

class Square352 {
    *Shape352;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure352(*Options352 opts) returns int => opts.retries;

function extend352(int base, *Extended352 opts) returns int => base + opts.total;

function fail352(boolean b) returns int|Err352 {
    if b {
        return error SubErr352("x");
    }
    return 1;
}

function run352() returns int {
    Options352 o = {};
    Extended352 e = {retries: 4};
    Shape352 s = new Square352();
    int|Err352 r = fail352(true);
    int k = r is SubErr352 ? 1 : 0;
    return configure352(retries = 5) + configure352(name = "x") + o.retries + extend352(1, total = 2)
        + e.retries + s.area() + k;
}

type Options353 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended353 record {|
    *Options353;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err353 distinct error;

type SubErr353 distinct Err353;

type Shape353 distinct object {
    function area() returns int;
};

class Square353 {
    *Shape353;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure353(*Options353 opts) returns int => opts.retries;

function extend353(int base, *Extended353 opts) returns int => base + opts.total;

function fail353(boolean b) returns int|Err353 {
    if b {
        return error SubErr353("x");
    }
    return 1;
}

function run353() returns int {
    Options353 o = {};
    Extended353 e = {retries: 4};
    Shape353 s = new Square353();
    int|Err353 r = fail353(true);
    int k = r is SubErr353 ? 1 : 0;
    return configure353(retries = 5) + configure353(name = "x") + o.retries + extend353(1, total = 2)
        + e.retries + s.area() + k;
}

type Options354 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended354 record {|
    *Options354;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err354 distinct error;

type SubErr354 distinct Err354;

type Shape354 distinct object {
    function area() returns int;
};

class Square354 {
    *Shape354;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure354(*Options354 opts) returns int => opts.retries;

function extend354(int base, *Extended354 opts) returns int => base + opts.total;

function fail354(boolean b) returns int|Err354 {
    if b {
        return error SubErr354("x");
    }
    return 1;
}

function run354() returns int {
    Options354 o = {};
    Extended354 e = {retries: 4};
    Shape354 s = new Square354();
    int|Err354 r = fail354(true);
    int k = r is SubErr354 ? 1 : 0;
    return configure354(retries = 5) + configure354(name = "x") + o.retries + extend354(1, total = 2)
        + e.retries + s.area() + k;
}

type Options355 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended355 record {|
    *Options355;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err355 distinct error;

type SubErr355 distinct Err355;

type Shape355 distinct object {
    function area() returns int;
};

class Square355 {
    *Shape355;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure355(*Options355 opts) returns int => opts.retries;

function extend355(int base, *Extended355 opts) returns int => base + opts.total;

function fail355(boolean b) returns int|Err355 {
    if b {
        return error SubErr355("x");
    }
    return 1;
}

function run355() returns int {
    Options355 o = {};
    Extended355 e = {retries: 4};
    Shape355 s = new Square355();
    int|Err355 r = fail355(true);
    int k = r is SubErr355 ? 1 : 0;
    return configure355(retries = 5) + configure355(name = "x") + o.retries + extend355(1, total = 2)
        + e.retries + s.area() + k;
}

type Options356 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended356 record {|
    *Options356;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err356 distinct error;

type SubErr356 distinct Err356;

type Shape356 distinct object {
    function area() returns int;
};

class Square356 {
    *Shape356;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure356(*Options356 opts) returns int => opts.retries;

function extend356(int base, *Extended356 opts) returns int => base + opts.total;

function fail356(boolean b) returns int|Err356 {
    if b {
        return error SubErr356("x");
    }
    return 1;
}

function run356() returns int {
    Options356 o = {};
    Extended356 e = {retries: 4};
    Shape356 s = new Square356();
    int|Err356 r = fail356(true);
    int k = r is SubErr356 ? 1 : 0;
    return configure356(retries = 5) + configure356(name = "x") + o.retries + extend356(1, total = 2)
        + e.retries + s.area() + k;
}

type Options357 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended357 record {|
    *Options357;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err357 distinct error;

type SubErr357 distinct Err357;

type Shape357 distinct object {
    function area() returns int;
};

class Square357 {
    *Shape357;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure357(*Options357 opts) returns int => opts.retries;

function extend357(int base, *Extended357 opts) returns int => base + opts.total;

function fail357(boolean b) returns int|Err357 {
    if b {
        return error SubErr357("x");
    }
    return 1;
}

function run357() returns int {
    Options357 o = {};
    Extended357 e = {retries: 4};
    Shape357 s = new Square357();
    int|Err357 r = fail357(true);
    int k = r is SubErr357 ? 1 : 0;
    return configure357(retries = 5) + configure357(name = "x") + o.retries + extend357(1, total = 2)
        + e.retries + s.area() + k;
}

type Options358 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended358 record {|
    *Options358;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err358 distinct error;

type SubErr358 distinct Err358;

type Shape358 distinct object {
    function area() returns int;
};

class Square358 {
    *Shape358;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure358(*Options358 opts) returns int => opts.retries;

function extend358(int base, *Extended358 opts) returns int => base + opts.total;

function fail358(boolean b) returns int|Err358 {
    if b {
        return error SubErr358("x");
    }
    return 1;
}

function run358() returns int {
    Options358 o = {};
    Extended358 e = {retries: 4};
    Shape358 s = new Square358();
    int|Err358 r = fail358(true);
    int k = r is SubErr358 ? 1 : 0;
    return configure358(retries = 5) + configure358(name = "x") + o.retries + extend358(1, total = 2)
        + e.retries + s.area() + k;
}

type Options359 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended359 record {|
    *Options359;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err359 distinct error;

type SubErr359 distinct Err359;

type Shape359 distinct object {
    function area() returns int;
};

class Square359 {
    *Shape359;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure359(*Options359 opts) returns int => opts.retries;

function extend359(int base, *Extended359 opts) returns int => base + opts.total;

function fail359(boolean b) returns int|Err359 {
    if b {
        return error SubErr359("x");
    }
    return 1;
}

function run359() returns int {
    Options359 o = {};
    Extended359 e = {retries: 4};
    Shape359 s = new Square359();
    int|Err359 r = fail359(true);
    int k = r is SubErr359 ? 1 : 0;
    return configure359(retries = 5) + configure359(name = "x") + o.retries + extend359(1, total = 2)
        + e.retries + s.area() + k;
}

type Options360 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended360 record {|
    *Options360;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err360 distinct error;

type SubErr360 distinct Err360;

type Shape360 distinct object {
    function area() returns int;
};

class Square360 {
    *Shape360;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure360(*Options360 opts) returns int => opts.retries;

function extend360(int base, *Extended360 opts) returns int => base + opts.total;

function fail360(boolean b) returns int|Err360 {
    if b {
        return error SubErr360("x");
    }
    return 1;
}

function run360() returns int {
    Options360 o = {};
    Extended360 e = {retries: 4};
    Shape360 s = new Square360();
    int|Err360 r = fail360(true);
    int k = r is SubErr360 ? 1 : 0;
    return configure360(retries = 5) + configure360(name = "x") + o.retries + extend360(1, total = 2)
        + e.retries + s.area() + k;
}

type Options361 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended361 record {|
    *Options361;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err361 distinct error;

type SubErr361 distinct Err361;

type Shape361 distinct object {
    function area() returns int;
};

class Square361 {
    *Shape361;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure361(*Options361 opts) returns int => opts.retries;

function extend361(int base, *Extended361 opts) returns int => base + opts.total;

function fail361(boolean b) returns int|Err361 {
    if b {
        return error SubErr361("x");
    }
    return 1;
}

function run361() returns int {
    Options361 o = {};
    Extended361 e = {retries: 4};
    Shape361 s = new Square361();
    int|Err361 r = fail361(true);
    int k = r is SubErr361 ? 1 : 0;
    return configure361(retries = 5) + configure361(name = "x") + o.retries + extend361(1, total = 2)
        + e.retries + s.area() + k;
}

type Options362 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended362 record {|
    *Options362;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err362 distinct error;

type SubErr362 distinct Err362;

type Shape362 distinct object {
    function area() returns int;
};

class Square362 {
    *Shape362;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure362(*Options362 opts) returns int => opts.retries;

function extend362(int base, *Extended362 opts) returns int => base + opts.total;

function fail362(boolean b) returns int|Err362 {
    if b {
        return error SubErr362("x");
    }
    return 1;
}

function run362() returns int {
    Options362 o = {};
    Extended362 e = {retries: 4};
    Shape362 s = new Square362();
    int|Err362 r = fail362(true);
    int k = r is SubErr362 ? 1 : 0;
    return configure362(retries = 5) + configure362(name = "x") + o.retries + extend362(1, total = 2)
        + e.retries + s.area() + k;
}

type Options363 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended363 record {|
    *Options363;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err363 distinct error;

type SubErr363 distinct Err363;

type Shape363 distinct object {
    function area() returns int;
};

class Square363 {
    *Shape363;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure363(*Options363 opts) returns int => opts.retries;

function extend363(int base, *Extended363 opts) returns int => base + opts.total;

function fail363(boolean b) returns int|Err363 {
    if b {
        return error SubErr363("x");
    }
    return 1;
}

function run363() returns int {
    Options363 o = {};
    Extended363 e = {retries: 4};
    Shape363 s = new Square363();
    int|Err363 r = fail363(true);
    int k = r is SubErr363 ? 1 : 0;
    return configure363(retries = 5) + configure363(name = "x") + o.retries + extend363(1, total = 2)
        + e.retries + s.area() + k;
}

type Options364 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended364 record {|
    *Options364;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err364 distinct error;

type SubErr364 distinct Err364;

type Shape364 distinct object {
    function area() returns int;
};

class Square364 {
    *Shape364;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure364(*Options364 opts) returns int => opts.retries;

function extend364(int base, *Extended364 opts) returns int => base + opts.total;

function fail364(boolean b) returns int|Err364 {
    if b {
        return error SubErr364("x");
    }
    return 1;
}

function run364() returns int {
    Options364 o = {};
    Extended364 e = {retries: 4};
    Shape364 s = new Square364();
    int|Err364 r = fail364(true);
    int k = r is SubErr364 ? 1 : 0;
    return configure364(retries = 5) + configure364(name = "x") + o.retries + extend364(1, total = 2)
        + e.retries + s.area() + k;
}

type Options365 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended365 record {|
    *Options365;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err365 distinct error;

type SubErr365 distinct Err365;

type Shape365 distinct object {
    function area() returns int;
};

class Square365 {
    *Shape365;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure365(*Options365 opts) returns int => opts.retries;

function extend365(int base, *Extended365 opts) returns int => base + opts.total;

function fail365(boolean b) returns int|Err365 {
    if b {
        return error SubErr365("x");
    }
    return 1;
}

function run365() returns int {
    Options365 o = {};
    Extended365 e = {retries: 4};
    Shape365 s = new Square365();
    int|Err365 r = fail365(true);
    int k = r is SubErr365 ? 1 : 0;
    return configure365(retries = 5) + configure365(name = "x") + o.retries + extend365(1, total = 2)
        + e.retries + s.area() + k;
}

type Options366 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended366 record {|
    *Options366;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err366 distinct error;

type SubErr366 distinct Err366;

type Shape366 distinct object {
    function area() returns int;
};

class Square366 {
    *Shape366;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure366(*Options366 opts) returns int => opts.retries;

function extend366(int base, *Extended366 opts) returns int => base + opts.total;

function fail366(boolean b) returns int|Err366 {
    if b {
        return error SubErr366("x");
    }
    return 1;
}

function run366() returns int {
    Options366 o = {};
    Extended366 e = {retries: 4};
    Shape366 s = new Square366();
    int|Err366 r = fail366(true);
    int k = r is SubErr366 ? 1 : 0;
    return configure366(retries = 5) + configure366(name = "x") + o.retries + extend366(1, total = 2)
        + e.retries + s.area() + k;
}

type Options367 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended367 record {|
    *Options367;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err367 distinct error;

type SubErr367 distinct Err367;

type Shape367 distinct object {
    function area() returns int;
};

class Square367 {
    *Shape367;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure367(*Options367 opts) returns int => opts.retries;

function extend367(int base, *Extended367 opts) returns int => base + opts.total;

function fail367(boolean b) returns int|Err367 {
    if b {
        return error SubErr367("x");
    }
    return 1;
}

function run367() returns int {
    Options367 o = {};
    Extended367 e = {retries: 4};
    Shape367 s = new Square367();
    int|Err367 r = fail367(true);
    int k = r is SubErr367 ? 1 : 0;
    return configure367(retries = 5) + configure367(name = "x") + o.retries + extend367(1, total = 2)
        + e.retries + s.area() + k;
}

type Options368 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended368 record {|
    *Options368;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err368 distinct error;

type SubErr368 distinct Err368;

type Shape368 distinct object {
    function area() returns int;
};

class Square368 {
    *Shape368;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure368(*Options368 opts) returns int => opts.retries;

function extend368(int base, *Extended368 opts) returns int => base + opts.total;

function fail368(boolean b) returns int|Err368 {
    if b {
        return error SubErr368("x");
    }
    return 1;
}

function run368() returns int {
    Options368 o = {};
    Extended368 e = {retries: 4};
    Shape368 s = new Square368();
    int|Err368 r = fail368(true);
    int k = r is SubErr368 ? 1 : 0;
    return configure368(retries = 5) + configure368(name = "x") + o.retries + extend368(1, total = 2)
        + e.retries + s.area() + k;
}

type Options369 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended369 record {|
    *Options369;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err369 distinct error;

type SubErr369 distinct Err369;

type Shape369 distinct object {
    function area() returns int;
};

class Square369 {
    *Shape369;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure369(*Options369 opts) returns int => opts.retries;

function extend369(int base, *Extended369 opts) returns int => base + opts.total;

function fail369(boolean b) returns int|Err369 {
    if b {
        return error SubErr369("x");
    }
    return 1;
}

function run369() returns int {
    Options369 o = {};
    Extended369 e = {retries: 4};
    Shape369 s = new Square369();
    int|Err369 r = fail369(true);
    int k = r is SubErr369 ? 1 : 0;
    return configure369(retries = 5) + configure369(name = "x") + o.retries + extend369(1, total = 2)
        + e.retries + s.area() + k;
}

type Options370 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended370 record {|
    *Options370;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err370 distinct error;

type SubErr370 distinct Err370;

type Shape370 distinct object {
    function area() returns int;
};

class Square370 {
    *Shape370;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure370(*Options370 opts) returns int => opts.retries;

function extend370(int base, *Extended370 opts) returns int => base + opts.total;

function fail370(boolean b) returns int|Err370 {
    if b {
        return error SubErr370("x");
    }
    return 1;
}

function run370() returns int {
    Options370 o = {};
    Extended370 e = {retries: 4};
    Shape370 s = new Square370();
    int|Err370 r = fail370(true);
    int k = r is SubErr370 ? 1 : 0;
    return configure370(retries = 5) + configure370(name = "x") + o.retries + extend370(1, total = 2)
        + e.retries + s.area() + k;
}

type Options371 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended371 record {|
    *Options371;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err371 distinct error;

type SubErr371 distinct Err371;

type Shape371 distinct object {
    function area() returns int;
};

class Square371 {
    *Shape371;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure371(*Options371 opts) returns int => opts.retries;

function extend371(int base, *Extended371 opts) returns int => base + opts.total;

function fail371(boolean b) returns int|Err371 {
    if b {
        return error SubErr371("x");
    }
    return 1;
}

function run371() returns int {
    Options371 o = {};
    Extended371 e = {retries: 4};
    Shape371 s = new Square371();
    int|Err371 r = fail371(true);
    int k = r is SubErr371 ? 1 : 0;
    return configure371(retries = 5) + configure371(name = "x") + o.retries + extend371(1, total = 2)
        + e.retries + s.area() + k;
}

type Options372 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended372 record {|
    *Options372;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err372 distinct error;

type SubErr372 distinct Err372;

type Shape372 distinct object {
    function area() returns int;
};

class Square372 {
    *Shape372;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure372(*Options372 opts) returns int => opts.retries;

function extend372(int base, *Extended372 opts) returns int => base + opts.total;

function fail372(boolean b) returns int|Err372 {
    if b {
        return error SubErr372("x");
    }
    return 1;
}

function run372() returns int {
    Options372 o = {};
    Extended372 e = {retries: 4};
    Shape372 s = new Square372();
    int|Err372 r = fail372(true);
    int k = r is SubErr372 ? 1 : 0;
    return configure372(retries = 5) + configure372(name = "x") + o.retries + extend372(1, total = 2)
        + e.retries + s.area() + k;
}

type Options373 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended373 record {|
    *Options373;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err373 distinct error;

type SubErr373 distinct Err373;

type Shape373 distinct object {
    function area() returns int;
};

class Square373 {
    *Shape373;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure373(*Options373 opts) returns int => opts.retries;

function extend373(int base, *Extended373 opts) returns int => base + opts.total;

function fail373(boolean b) returns int|Err373 {
    if b {
        return error SubErr373("x");
    }
    return 1;
}

function run373() returns int {
    Options373 o = {};
    Extended373 e = {retries: 4};
    Shape373 s = new Square373();
    int|Err373 r = fail373(true);
    int k = r is SubErr373 ? 1 : 0;
    return configure373(retries = 5) + configure373(name = "x") + o.retries + extend373(1, total = 2)
        + e.retries + s.area() + k;
}

type Options374 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended374 record {|
    *Options374;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err374 distinct error;

type SubErr374 distinct Err374;

type Shape374 distinct object {
    function area() returns int;
};

class Square374 {
    *Shape374;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure374(*Options374 opts) returns int => opts.retries;

function extend374(int base, *Extended374 opts) returns int => base + opts.total;

function fail374(boolean b) returns int|Err374 {
    if b {
        return error SubErr374("x");
    }
    return 1;
}

function run374() returns int {
    Options374 o = {};
    Extended374 e = {retries: 4};
    Shape374 s = new Square374();
    int|Err374 r = fail374(true);
    int k = r is SubErr374 ? 1 : 0;
    return configure374(retries = 5) + configure374(name = "x") + o.retries + extend374(1, total = 2)
        + e.retries + s.area() + k;
}

type Options375 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended375 record {|
    *Options375;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err375 distinct error;

type SubErr375 distinct Err375;

type Shape375 distinct object {
    function area() returns int;
};

class Square375 {
    *Shape375;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure375(*Options375 opts) returns int => opts.retries;

function extend375(int base, *Extended375 opts) returns int => base + opts.total;

function fail375(boolean b) returns int|Err375 {
    if b {
        return error SubErr375("x");
    }
    return 1;
}

function run375() returns int {
    Options375 o = {};
    Extended375 e = {retries: 4};
    Shape375 s = new Square375();
    int|Err375 r = fail375(true);
    int k = r is SubErr375 ? 1 : 0;
    return configure375(retries = 5) + configure375(name = "x") + o.retries + extend375(1, total = 2)
        + e.retries + s.area() + k;
}

type Options376 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended376 record {|
    *Options376;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err376 distinct error;

type SubErr376 distinct Err376;

type Shape376 distinct object {
    function area() returns int;
};

class Square376 {
    *Shape376;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure376(*Options376 opts) returns int => opts.retries;

function extend376(int base, *Extended376 opts) returns int => base + opts.total;

function fail376(boolean b) returns int|Err376 {
    if b {
        return error SubErr376("x");
    }
    return 1;
}

function run376() returns int {
    Options376 o = {};
    Extended376 e = {retries: 4};
    Shape376 s = new Square376();
    int|Err376 r = fail376(true);
    int k = r is SubErr376 ? 1 : 0;
    return configure376(retries = 5) + configure376(name = "x") + o.retries + extend376(1, total = 2)
        + e.retries + s.area() + k;
}

type Options377 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended377 record {|
    *Options377;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err377 distinct error;

type SubErr377 distinct Err377;

type Shape377 distinct object {
    function area() returns int;
};

class Square377 {
    *Shape377;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure377(*Options377 opts) returns int => opts.retries;

function extend377(int base, *Extended377 opts) returns int => base + opts.total;

function fail377(boolean b) returns int|Err377 {
    if b {
        return error SubErr377("x");
    }
    return 1;
}

function run377() returns int {
    Options377 o = {};
    Extended377 e = {retries: 4};
    Shape377 s = new Square377();
    int|Err377 r = fail377(true);
    int k = r is SubErr377 ? 1 : 0;
    return configure377(retries = 5) + configure377(name = "x") + o.retries + extend377(1, total = 2)
        + e.retries + s.area() + k;
}

type Options378 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended378 record {|
    *Options378;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err378 distinct error;

type SubErr378 distinct Err378;

type Shape378 distinct object {
    function area() returns int;
};

class Square378 {
    *Shape378;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure378(*Options378 opts) returns int => opts.retries;

function extend378(int base, *Extended378 opts) returns int => base + opts.total;

function fail378(boolean b) returns int|Err378 {
    if b {
        return error SubErr378("x");
    }
    return 1;
}

function run378() returns int {
    Options378 o = {};
    Extended378 e = {retries: 4};
    Shape378 s = new Square378();
    int|Err378 r = fail378(true);
    int k = r is SubErr378 ? 1 : 0;
    return configure378(retries = 5) + configure378(name = "x") + o.retries + extend378(1, total = 2)
        + e.retries + s.area() + k;
}

type Options379 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended379 record {|
    *Options379;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err379 distinct error;

type SubErr379 distinct Err379;

type Shape379 distinct object {
    function area() returns int;
};

class Square379 {
    *Shape379;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure379(*Options379 opts) returns int => opts.retries;

function extend379(int base, *Extended379 opts) returns int => base + opts.total;

function fail379(boolean b) returns int|Err379 {
    if b {
        return error SubErr379("x");
    }
    return 1;
}

function run379() returns int {
    Options379 o = {};
    Extended379 e = {retries: 4};
    Shape379 s = new Square379();
    int|Err379 r = fail379(true);
    int k = r is SubErr379 ? 1 : 0;
    return configure379(retries = 5) + configure379(name = "x") + o.retries + extend379(1, total = 2)
        + e.retries + s.area() + k;
}

type Options380 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended380 record {|
    *Options380;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err380 distinct error;

type SubErr380 distinct Err380;

type Shape380 distinct object {
    function area() returns int;
};

class Square380 {
    *Shape380;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure380(*Options380 opts) returns int => opts.retries;

function extend380(int base, *Extended380 opts) returns int => base + opts.total;

function fail380(boolean b) returns int|Err380 {
    if b {
        return error SubErr380("x");
    }
    return 1;
}

function run380() returns int {
    Options380 o = {};
    Extended380 e = {retries: 4};
    Shape380 s = new Square380();
    int|Err380 r = fail380(true);
    int k = r is SubErr380 ? 1 : 0;
    return configure380(retries = 5) + configure380(name = "x") + o.retries + extend380(1, total = 2)
        + e.retries + s.area() + k;
}

type Options381 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended381 record {|
    *Options381;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err381 distinct error;

type SubErr381 distinct Err381;

type Shape381 distinct object {
    function area() returns int;
};

class Square381 {
    *Shape381;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure381(*Options381 opts) returns int => opts.retries;

function extend381(int base, *Extended381 opts) returns int => base + opts.total;

function fail381(boolean b) returns int|Err381 {
    if b {
        return error SubErr381("x");
    }
    return 1;
}

function run381() returns int {
    Options381 o = {};
    Extended381 e = {retries: 4};
    Shape381 s = new Square381();
    int|Err381 r = fail381(true);
    int k = r is SubErr381 ? 1 : 0;
    return configure381(retries = 5) + configure381(name = "x") + o.retries + extend381(1, total = 2)
        + e.retries + s.area() + k;
}

type Options382 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended382 record {|
    *Options382;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err382 distinct error;

type SubErr382 distinct Err382;

type Shape382 distinct object {
    function area() returns int;
};

class Square382 {
    *Shape382;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure382(*Options382 opts) returns int => opts.retries;

function extend382(int base, *Extended382 opts) returns int => base + opts.total;

function fail382(boolean b) returns int|Err382 {
    if b {
        return error SubErr382("x");
    }
    return 1;
}

function run382() returns int {
    Options382 o = {};
    Extended382 e = {retries: 4};
    Shape382 s = new Square382();
    int|Err382 r = fail382(true);
    int k = r is SubErr382 ? 1 : 0;
    return configure382(retries = 5) + configure382(name = "x") + o.retries + extend382(1, total = 2)
        + e.retries + s.area() + k;
}

type Options383 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended383 record {|
    *Options383;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err383 distinct error;

type SubErr383 distinct Err383;

type Shape383 distinct object {
    function area() returns int;
};

class Square383 {
    *Shape383;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure383(*Options383 opts) returns int => opts.retries;

function extend383(int base, *Extended383 opts) returns int => base + opts.total;

function fail383(boolean b) returns int|Err383 {
    if b {
        return error SubErr383("x");
    }
    return 1;
}

function run383() returns int {
    Options383 o = {};
    Extended383 e = {retries: 4};
    Shape383 s = new Square383();
    int|Err383 r = fail383(true);
    int k = r is SubErr383 ? 1 : 0;
    return configure383(retries = 5) + configure383(name = "x") + o.retries + extend383(1, total = 2)
        + e.retries + s.area() + k;
}

type Options384 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended384 record {|
    *Options384;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err384 distinct error;

type SubErr384 distinct Err384;

type Shape384 distinct object {
    function area() returns int;
};

class Square384 {
    *Shape384;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure384(*Options384 opts) returns int => opts.retries;

function extend384(int base, *Extended384 opts) returns int => base + opts.total;

function fail384(boolean b) returns int|Err384 {
    if b {
        return error SubErr384("x");
    }
    return 1;
}

function run384() returns int {
    Options384 o = {};
    Extended384 e = {retries: 4};
    Shape384 s = new Square384();
    int|Err384 r = fail384(true);
    int k = r is SubErr384 ? 1 : 0;
    return configure384(retries = 5) + configure384(name = "x") + o.retries + extend384(1, total = 2)
        + e.retries + s.area() + k;
}

type Options385 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended385 record {|
    *Options385;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err385 distinct error;

type SubErr385 distinct Err385;

type Shape385 distinct object {
    function area() returns int;
};

class Square385 {
    *Shape385;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure385(*Options385 opts) returns int => opts.retries;

function extend385(int base, *Extended385 opts) returns int => base + opts.total;

function fail385(boolean b) returns int|Err385 {
    if b {
        return error SubErr385("x");
    }
    return 1;
}

function run385() returns int {
    Options385 o = {};
    Extended385 e = {retries: 4};
    Shape385 s = new Square385();
    int|Err385 r = fail385(true);
    int k = r is SubErr385 ? 1 : 0;
    return configure385(retries = 5) + configure385(name = "x") + o.retries + extend385(1, total = 2)
        + e.retries + s.area() + k;
}

type Options386 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended386 record {|
    *Options386;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err386 distinct error;

type SubErr386 distinct Err386;

type Shape386 distinct object {
    function area() returns int;
};

class Square386 {
    *Shape386;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure386(*Options386 opts) returns int => opts.retries;

function extend386(int base, *Extended386 opts) returns int => base + opts.total;

function fail386(boolean b) returns int|Err386 {
    if b {
        return error SubErr386("x");
    }
    return 1;
}

function run386() returns int {
    Options386 o = {};
    Extended386 e = {retries: 4};
    Shape386 s = new Square386();
    int|Err386 r = fail386(true);
    int k = r is SubErr386 ? 1 : 0;
    return configure386(retries = 5) + configure386(name = "x") + o.retries + extend386(1, total = 2)
        + e.retries + s.area() + k;
}

type Options387 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended387 record {|
    *Options387;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err387 distinct error;

type SubErr387 distinct Err387;

type Shape387 distinct object {
    function area() returns int;
};

class Square387 {
    *Shape387;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure387(*Options387 opts) returns int => opts.retries;

function extend387(int base, *Extended387 opts) returns int => base + opts.total;

function fail387(boolean b) returns int|Err387 {
    if b {
        return error SubErr387("x");
    }
    return 1;
}

function run387() returns int {
    Options387 o = {};
    Extended387 e = {retries: 4};
    Shape387 s = new Square387();
    int|Err387 r = fail387(true);
    int k = r is SubErr387 ? 1 : 0;
    return configure387(retries = 5) + configure387(name = "x") + o.retries + extend387(1, total = 2)
        + e.retries + s.area() + k;
}

type Options388 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended388 record {|
    *Options388;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err388 distinct error;

type SubErr388 distinct Err388;

type Shape388 distinct object {
    function area() returns int;
};

class Square388 {
    *Shape388;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure388(*Options388 opts) returns int => opts.retries;

function extend388(int base, *Extended388 opts) returns int => base + opts.total;

function fail388(boolean b) returns int|Err388 {
    if b {
        return error SubErr388("x");
    }
    return 1;
}

function run388() returns int {
    Options388 o = {};
    Extended388 e = {retries: 4};
    Shape388 s = new Square388();
    int|Err388 r = fail388(true);
    int k = r is SubErr388 ? 1 : 0;
    return configure388(retries = 5) + configure388(name = "x") + o.retries + extend388(1, total = 2)
        + e.retries + s.area() + k;
}

type Options389 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended389 record {|
    *Options389;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err389 distinct error;

type SubErr389 distinct Err389;

type Shape389 distinct object {
    function area() returns int;
};

class Square389 {
    *Shape389;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure389(*Options389 opts) returns int => opts.retries;

function extend389(int base, *Extended389 opts) returns int => base + opts.total;

function fail389(boolean b) returns int|Err389 {
    if b {
        return error SubErr389("x");
    }
    return 1;
}

function run389() returns int {
    Options389 o = {};
    Extended389 e = {retries: 4};
    Shape389 s = new Square389();
    int|Err389 r = fail389(true);
    int k = r is SubErr389 ? 1 : 0;
    return configure389(retries = 5) + configure389(name = "x") + o.retries + extend389(1, total = 2)
        + e.retries + s.area() + k;
}

type Options390 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended390 record {|
    *Options390;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err390 distinct error;

type SubErr390 distinct Err390;

type Shape390 distinct object {
    function area() returns int;
};

class Square390 {
    *Shape390;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure390(*Options390 opts) returns int => opts.retries;

function extend390(int base, *Extended390 opts) returns int => base + opts.total;

function fail390(boolean b) returns int|Err390 {
    if b {
        return error SubErr390("x");
    }
    return 1;
}

function run390() returns int {
    Options390 o = {};
    Extended390 e = {retries: 4};
    Shape390 s = new Square390();
    int|Err390 r = fail390(true);
    int k = r is SubErr390 ? 1 : 0;
    return configure390(retries = 5) + configure390(name = "x") + o.retries + extend390(1, total = 2)
        + e.retries + s.area() + k;
}

type Options391 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended391 record {|
    *Options391;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err391 distinct error;

type SubErr391 distinct Err391;

type Shape391 distinct object {
    function area() returns int;
};

class Square391 {
    *Shape391;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure391(*Options391 opts) returns int => opts.retries;

function extend391(int base, *Extended391 opts) returns int => base + opts.total;

function fail391(boolean b) returns int|Err391 {
    if b {
        return error SubErr391("x");
    }
    return 1;
}

function run391() returns int {
    Options391 o = {};
    Extended391 e = {retries: 4};
    Shape391 s = new Square391();
    int|Err391 r = fail391(true);
    int k = r is SubErr391 ? 1 : 0;
    return configure391(retries = 5) + configure391(name = "x") + o.retries + extend391(1, total = 2)
        + e.retries + s.area() + k;
}

type Options392 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended392 record {|
    *Options392;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err392 distinct error;

type SubErr392 distinct Err392;

type Shape392 distinct object {
    function area() returns int;
};

class Square392 {
    *Shape392;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure392(*Options392 opts) returns int => opts.retries;

function extend392(int base, *Extended392 opts) returns int => base + opts.total;

function fail392(boolean b) returns int|Err392 {
    if b {
        return error SubErr392("x");
    }
    return 1;
}

function run392() returns int {
    Options392 o = {};
    Extended392 e = {retries: 4};
    Shape392 s = new Square392();
    int|Err392 r = fail392(true);
    int k = r is SubErr392 ? 1 : 0;
    return configure392(retries = 5) + configure392(name = "x") + o.retries + extend392(1, total = 2)
        + e.retries + s.area() + k;
}

type Options393 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended393 record {|
    *Options393;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err393 distinct error;

type SubErr393 distinct Err393;

type Shape393 distinct object {
    function area() returns int;
};

class Square393 {
    *Shape393;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure393(*Options393 opts) returns int => opts.retries;

function extend393(int base, *Extended393 opts) returns int => base + opts.total;

function fail393(boolean b) returns int|Err393 {
    if b {
        return error SubErr393("x");
    }
    return 1;
}

function run393() returns int {
    Options393 o = {};
    Extended393 e = {retries: 4};
    Shape393 s = new Square393();
    int|Err393 r = fail393(true);
    int k = r is SubErr393 ? 1 : 0;
    return configure393(retries = 5) + configure393(name = "x") + o.retries + extend393(1, total = 2)
        + e.retries + s.area() + k;
}

type Options394 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended394 record {|
    *Options394;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err394 distinct error;

type SubErr394 distinct Err394;

type Shape394 distinct object {
    function area() returns int;
};

class Square394 {
    *Shape394;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure394(*Options394 opts) returns int => opts.retries;

function extend394(int base, *Extended394 opts) returns int => base + opts.total;

function fail394(boolean b) returns int|Err394 {
    if b {
        return error SubErr394("x");
    }
    return 1;
}

function run394() returns int {
    Options394 o = {};
    Extended394 e = {retries: 4};
    Shape394 s = new Square394();
    int|Err394 r = fail394(true);
    int k = r is SubErr394 ? 1 : 0;
    return configure394(retries = 5) + configure394(name = "x") + o.retries + extend394(1, total = 2)
        + e.retries + s.area() + k;
}

type Options395 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended395 record {|
    *Options395;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err395 distinct error;

type SubErr395 distinct Err395;

type Shape395 distinct object {
    function area() returns int;
};

class Square395 {
    *Shape395;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure395(*Options395 opts) returns int => opts.retries;

function extend395(int base, *Extended395 opts) returns int => base + opts.total;

function fail395(boolean b) returns int|Err395 {
    if b {
        return error SubErr395("x");
    }
    return 1;
}

function run395() returns int {
    Options395 o = {};
    Extended395 e = {retries: 4};
    Shape395 s = new Square395();
    int|Err395 r = fail395(true);
    int k = r is SubErr395 ? 1 : 0;
    return configure395(retries = 5) + configure395(name = "x") + o.retries + extend395(1, total = 2)
        + e.retries + s.area() + k;
}

type Options396 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended396 record {|
    *Options396;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err396 distinct error;

type SubErr396 distinct Err396;

type Shape396 distinct object {
    function area() returns int;
};

class Square396 {
    *Shape396;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure396(*Options396 opts) returns int => opts.retries;

function extend396(int base, *Extended396 opts) returns int => base + opts.total;

function fail396(boolean b) returns int|Err396 {
    if b {
        return error SubErr396("x");
    }
    return 1;
}

function run396() returns int {
    Options396 o = {};
    Extended396 e = {retries: 4};
    Shape396 s = new Square396();
    int|Err396 r = fail396(true);
    int k = r is SubErr396 ? 1 : 0;
    return configure396(retries = 5) + configure396(name = "x") + o.retries + extend396(1, total = 2)
        + e.retries + s.area() + k;
}

type Options397 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended397 record {|
    *Options397;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err397 distinct error;

type SubErr397 distinct Err397;

type Shape397 distinct object {
    function area() returns int;
};

class Square397 {
    *Shape397;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure397(*Options397 opts) returns int => opts.retries;

function extend397(int base, *Extended397 opts) returns int => base + opts.total;

function fail397(boolean b) returns int|Err397 {
    if b {
        return error SubErr397("x");
    }
    return 1;
}

function run397() returns int {
    Options397 o = {};
    Extended397 e = {retries: 4};
    Shape397 s = new Square397();
    int|Err397 r = fail397(true);
    int k = r is SubErr397 ? 1 : 0;
    return configure397(retries = 5) + configure397(name = "x") + o.retries + extend397(1, total = 2)
        + e.retries + s.area() + k;
}

type Options398 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended398 record {|
    *Options398;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err398 distinct error;

type SubErr398 distinct Err398;

type Shape398 distinct object {
    function area() returns int;
};

class Square398 {
    *Shape398;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure398(*Options398 opts) returns int => opts.retries;

function extend398(int base, *Extended398 opts) returns int => base + opts.total;

function fail398(boolean b) returns int|Err398 {
    if b {
        return error SubErr398("x");
    }
    return 1;
}

function run398() returns int {
    Options398 o = {};
    Extended398 e = {retries: 4};
    Shape398 s = new Square398();
    int|Err398 r = fail398(true);
    int k = r is SubErr398 ? 1 : 0;
    return configure398(retries = 5) + configure398(name = "x") + o.retries + extend398(1, total = 2)
        + e.retries + s.area() + k;
}

type Options399 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended399 record {|
    *Options399;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err399 distinct error;

type SubErr399 distinct Err399;

type Shape399 distinct object {
    function area() returns int;
};

class Square399 {
    *Shape399;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure399(*Options399 opts) returns int => opts.retries;

function extend399(int base, *Extended399 opts) returns int => base + opts.total;

function fail399(boolean b) returns int|Err399 {
    if b {
        return error SubErr399("x");
    }
    return 1;
}

function run399() returns int {
    Options399 o = {};
    Extended399 e = {retries: 4};
    Shape399 s = new Square399();
    int|Err399 r = fail399(true);
    int k = r is SubErr399 ? 1 : 0;
    return configure399(retries = 5) + configure399(name = "x") + o.retries + extend399(1, total = 2)
        + e.retries + s.area() + k;
}

type Options400 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended400 record {|
    *Options400;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err400 distinct error;

type SubErr400 distinct Err400;

type Shape400 distinct object {
    function area() returns int;
};

class Square400 {
    *Shape400;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure400(*Options400 opts) returns int => opts.retries;

function extend400(int base, *Extended400 opts) returns int => base + opts.total;

function fail400(boolean b) returns int|Err400 {
    if b {
        return error SubErr400("x");
    }
    return 1;
}

function run400() returns int {
    Options400 o = {};
    Extended400 e = {retries: 4};
    Shape400 s = new Square400();
    int|Err400 r = fail400(true);
    int k = r is SubErr400 ? 1 : 0;
    return configure400(retries = 5) + configure400(name = "x") + o.retries + extend400(1, total = 2)
        + e.retries + s.area() + k;
}

type Options401 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended401 record {|
    *Options401;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err401 distinct error;

type SubErr401 distinct Err401;

type Shape401 distinct object {
    function area() returns int;
};

class Square401 {
    *Shape401;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure401(*Options401 opts) returns int => opts.retries;

function extend401(int base, *Extended401 opts) returns int => base + opts.total;

function fail401(boolean b) returns int|Err401 {
    if b {
        return error SubErr401("x");
    }
    return 1;
}

function run401() returns int {
    Options401 o = {};
    Extended401 e = {retries: 4};
    Shape401 s = new Square401();
    int|Err401 r = fail401(true);
    int k = r is SubErr401 ? 1 : 0;
    return configure401(retries = 5) + configure401(name = "x") + o.retries + extend401(1, total = 2)
        + e.retries + s.area() + k;
}

type Options402 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended402 record {|
    *Options402;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err402 distinct error;

type SubErr402 distinct Err402;

type Shape402 distinct object {
    function area() returns int;
};

class Square402 {
    *Shape402;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure402(*Options402 opts) returns int => opts.retries;

function extend402(int base, *Extended402 opts) returns int => base + opts.total;

function fail402(boolean b) returns int|Err402 {
    if b {
        return error SubErr402("x");
    }
    return 1;
}

function run402() returns int {
    Options402 o = {};
    Extended402 e = {retries: 4};
    Shape402 s = new Square402();
    int|Err402 r = fail402(true);
    int k = r is SubErr402 ? 1 : 0;
    return configure402(retries = 5) + configure402(name = "x") + o.retries + extend402(1, total = 2)
        + e.retries + s.area() + k;
}

type Options403 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended403 record {|
    *Options403;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err403 distinct error;

type SubErr403 distinct Err403;

type Shape403 distinct object {
    function area() returns int;
};

class Square403 {
    *Shape403;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure403(*Options403 opts) returns int => opts.retries;

function extend403(int base, *Extended403 opts) returns int => base + opts.total;

function fail403(boolean b) returns int|Err403 {
    if b {
        return error SubErr403("x");
    }
    return 1;
}

function run403() returns int {
    Options403 o = {};
    Extended403 e = {retries: 4};
    Shape403 s = new Square403();
    int|Err403 r = fail403(true);
    int k = r is SubErr403 ? 1 : 0;
    return configure403(retries = 5) + configure403(name = "x") + o.retries + extend403(1, total = 2)
        + e.retries + s.area() + k;
}

type Options404 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended404 record {|
    *Options404;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err404 distinct error;

type SubErr404 distinct Err404;

type Shape404 distinct object {
    function area() returns int;
};

class Square404 {
    *Shape404;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure404(*Options404 opts) returns int => opts.retries;

function extend404(int base, *Extended404 opts) returns int => base + opts.total;

function fail404(boolean b) returns int|Err404 {
    if b {
        return error SubErr404("x");
    }
    return 1;
}

function run404() returns int {
    Options404 o = {};
    Extended404 e = {retries: 4};
    Shape404 s = new Square404();
    int|Err404 r = fail404(true);
    int k = r is SubErr404 ? 1 : 0;
    return configure404(retries = 5) + configure404(name = "x") + o.retries + extend404(1, total = 2)
        + e.retries + s.area() + k;
}

type Options405 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended405 record {|
    *Options405;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err405 distinct error;

type SubErr405 distinct Err405;

type Shape405 distinct object {
    function area() returns int;
};

class Square405 {
    *Shape405;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure405(*Options405 opts) returns int => opts.retries;

function extend405(int base, *Extended405 opts) returns int => base + opts.total;

function fail405(boolean b) returns int|Err405 {
    if b {
        return error SubErr405("x");
    }
    return 1;
}

function run405() returns int {
    Options405 o = {};
    Extended405 e = {retries: 4};
    Shape405 s = new Square405();
    int|Err405 r = fail405(true);
    int k = r is SubErr405 ? 1 : 0;
    return configure405(retries = 5) + configure405(name = "x") + o.retries + extend405(1, total = 2)
        + e.retries + s.area() + k;
}

type Options406 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended406 record {|
    *Options406;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err406 distinct error;

type SubErr406 distinct Err406;

type Shape406 distinct object {
    function area() returns int;
};

class Square406 {
    *Shape406;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure406(*Options406 opts) returns int => opts.retries;

function extend406(int base, *Extended406 opts) returns int => base + opts.total;

function fail406(boolean b) returns int|Err406 {
    if b {
        return error SubErr406("x");
    }
    return 1;
}

function run406() returns int {
    Options406 o = {};
    Extended406 e = {retries: 4};
    Shape406 s = new Square406();
    int|Err406 r = fail406(true);
    int k = r is SubErr406 ? 1 : 0;
    return configure406(retries = 5) + configure406(name = "x") + o.retries + extend406(1, total = 2)
        + e.retries + s.area() + k;
}

type Options407 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended407 record {|
    *Options407;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err407 distinct error;

type SubErr407 distinct Err407;

type Shape407 distinct object {
    function area() returns int;
};

class Square407 {
    *Shape407;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure407(*Options407 opts) returns int => opts.retries;

function extend407(int base, *Extended407 opts) returns int => base + opts.total;

function fail407(boolean b) returns int|Err407 {
    if b {
        return error SubErr407("x");
    }
    return 1;
}

function run407() returns int {
    Options407 o = {};
    Extended407 e = {retries: 4};
    Shape407 s = new Square407();
    int|Err407 r = fail407(true);
    int k = r is SubErr407 ? 1 : 0;
    return configure407(retries = 5) + configure407(name = "x") + o.retries + extend407(1, total = 2)
        + e.retries + s.area() + k;
}

type Options408 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended408 record {|
    *Options408;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err408 distinct error;

type SubErr408 distinct Err408;

type Shape408 distinct object {
    function area() returns int;
};

class Square408 {
    *Shape408;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure408(*Options408 opts) returns int => opts.retries;

function extend408(int base, *Extended408 opts) returns int => base + opts.total;

function fail408(boolean b) returns int|Err408 {
    if b {
        return error SubErr408("x");
    }
    return 1;
}

function run408() returns int {
    Options408 o = {};
    Extended408 e = {retries: 4};
    Shape408 s = new Square408();
    int|Err408 r = fail408(true);
    int k = r is SubErr408 ? 1 : 0;
    return configure408(retries = 5) + configure408(name = "x") + o.retries + extend408(1, total = 2)
        + e.retries + s.area() + k;
}

type Options409 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended409 record {|
    *Options409;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err409 distinct error;

type SubErr409 distinct Err409;

type Shape409 distinct object {
    function area() returns int;
};

class Square409 {
    *Shape409;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure409(*Options409 opts) returns int => opts.retries;

function extend409(int base, *Extended409 opts) returns int => base + opts.total;

function fail409(boolean b) returns int|Err409 {
    if b {
        return error SubErr409("x");
    }
    return 1;
}

function run409() returns int {
    Options409 o = {};
    Extended409 e = {retries: 4};
    Shape409 s = new Square409();
    int|Err409 r = fail409(true);
    int k = r is SubErr409 ? 1 : 0;
    return configure409(retries = 5) + configure409(name = "x") + o.retries + extend409(1, total = 2)
        + e.retries + s.area() + k;
}

type Options410 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended410 record {|
    *Options410;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err410 distinct error;

type SubErr410 distinct Err410;

type Shape410 distinct object {
    function area() returns int;
};

class Square410 {
    *Shape410;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure410(*Options410 opts) returns int => opts.retries;

function extend410(int base, *Extended410 opts) returns int => base + opts.total;

function fail410(boolean b) returns int|Err410 {
    if b {
        return error SubErr410("x");
    }
    return 1;
}

function run410() returns int {
    Options410 o = {};
    Extended410 e = {retries: 4};
    Shape410 s = new Square410();
    int|Err410 r = fail410(true);
    int k = r is SubErr410 ? 1 : 0;
    return configure410(retries = 5) + configure410(name = "x") + o.retries + extend410(1, total = 2)
        + e.retries + s.area() + k;
}

type Options411 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended411 record {|
    *Options411;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err411 distinct error;

type SubErr411 distinct Err411;

type Shape411 distinct object {
    function area() returns int;
};

class Square411 {
    *Shape411;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure411(*Options411 opts) returns int => opts.retries;

function extend411(int base, *Extended411 opts) returns int => base + opts.total;

function fail411(boolean b) returns int|Err411 {
    if b {
        return error SubErr411("x");
    }
    return 1;
}

function run411() returns int {
    Options411 o = {};
    Extended411 e = {retries: 4};
    Shape411 s = new Square411();
    int|Err411 r = fail411(true);
    int k = r is SubErr411 ? 1 : 0;
    return configure411(retries = 5) + configure411(name = "x") + o.retries + extend411(1, total = 2)
        + e.retries + s.area() + k;
}

type Options412 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended412 record {|
    *Options412;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err412 distinct error;

type SubErr412 distinct Err412;

type Shape412 distinct object {
    function area() returns int;
};

class Square412 {
    *Shape412;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure412(*Options412 opts) returns int => opts.retries;

function extend412(int base, *Extended412 opts) returns int => base + opts.total;

function fail412(boolean b) returns int|Err412 {
    if b {
        return error SubErr412("x");
    }
    return 1;
}

function run412() returns int {
    Options412 o = {};
    Extended412 e = {retries: 4};
    Shape412 s = new Square412();
    int|Err412 r = fail412(true);
    int k = r is SubErr412 ? 1 : 0;
    return configure412(retries = 5) + configure412(name = "x") + o.retries + extend412(1, total = 2)
        + e.retries + s.area() + k;
}

type Options413 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended413 record {|
    *Options413;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err413 distinct error;

type SubErr413 distinct Err413;

type Shape413 distinct object {
    function area() returns int;
};

class Square413 {
    *Shape413;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure413(*Options413 opts) returns int => opts.retries;

function extend413(int base, *Extended413 opts) returns int => base + opts.total;

function fail413(boolean b) returns int|Err413 {
    if b {
        return error SubErr413("x");
    }
    return 1;
}

function run413() returns int {
    Options413 o = {};
    Extended413 e = {retries: 4};
    Shape413 s = new Square413();
    int|Err413 r = fail413(true);
    int k = r is SubErr413 ? 1 : 0;
    return configure413(retries = 5) + configure413(name = "x") + o.retries + extend413(1, total = 2)
        + e.retries + s.area() + k;
}

type Options414 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended414 record {|
    *Options414;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err414 distinct error;

type SubErr414 distinct Err414;

type Shape414 distinct object {
    function area() returns int;
};

class Square414 {
    *Shape414;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure414(*Options414 opts) returns int => opts.retries;

function extend414(int base, *Extended414 opts) returns int => base + opts.total;

function fail414(boolean b) returns int|Err414 {
    if b {
        return error SubErr414("x");
    }
    return 1;
}

function run414() returns int {
    Options414 o = {};
    Extended414 e = {retries: 4};
    Shape414 s = new Square414();
    int|Err414 r = fail414(true);
    int k = r is SubErr414 ? 1 : 0;
    return configure414(retries = 5) + configure414(name = "x") + o.retries + extend414(1, total = 2)
        + e.retries + s.area() + k;
}

type Options415 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended415 record {|
    *Options415;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err415 distinct error;

type SubErr415 distinct Err415;

type Shape415 distinct object {
    function area() returns int;
};

class Square415 {
    *Shape415;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure415(*Options415 opts) returns int => opts.retries;

function extend415(int base, *Extended415 opts) returns int => base + opts.total;

function fail415(boolean b) returns int|Err415 {
    if b {
        return error SubErr415("x");
    }
    return 1;
}

function run415() returns int {
    Options415 o = {};
    Extended415 e = {retries: 4};
    Shape415 s = new Square415();
    int|Err415 r = fail415(true);
    int k = r is SubErr415 ? 1 : 0;
    return configure415(retries = 5) + configure415(name = "x") + o.retries + extend415(1, total = 2)
        + e.retries + s.area() + k;
}

type Options416 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended416 record {|
    *Options416;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err416 distinct error;

type SubErr416 distinct Err416;

type Shape416 distinct object {
    function area() returns int;
};

class Square416 {
    *Shape416;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure416(*Options416 opts) returns int => opts.retries;

function extend416(int base, *Extended416 opts) returns int => base + opts.total;

function fail416(boolean b) returns int|Err416 {
    if b {
        return error SubErr416("x");
    }
    return 1;
}

function run416() returns int {
    Options416 o = {};
    Extended416 e = {retries: 4};
    Shape416 s = new Square416();
    int|Err416 r = fail416(true);
    int k = r is SubErr416 ? 1 : 0;
    return configure416(retries = 5) + configure416(name = "x") + o.retries + extend416(1, total = 2)
        + e.retries + s.area() + k;
}

type Options417 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended417 record {|
    *Options417;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err417 distinct error;

type SubErr417 distinct Err417;

type Shape417 distinct object {
    function area() returns int;
};

class Square417 {
    *Shape417;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure417(*Options417 opts) returns int => opts.retries;

function extend417(int base, *Extended417 opts) returns int => base + opts.total;

function fail417(boolean b) returns int|Err417 {
    if b {
        return error SubErr417("x");
    }
    return 1;
}

function run417() returns int {
    Options417 o = {};
    Extended417 e = {retries: 4};
    Shape417 s = new Square417();
    int|Err417 r = fail417(true);
    int k = r is SubErr417 ? 1 : 0;
    return configure417(retries = 5) + configure417(name = "x") + o.retries + extend417(1, total = 2)
        + e.retries + s.area() + k;
}

type Options418 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended418 record {|
    *Options418;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err418 distinct error;

type SubErr418 distinct Err418;

type Shape418 distinct object {
    function area() returns int;
};

class Square418 {
    *Shape418;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure418(*Options418 opts) returns int => opts.retries;

function extend418(int base, *Extended418 opts) returns int => base + opts.total;

function fail418(boolean b) returns int|Err418 {
    if b {
        return error SubErr418("x");
    }
    return 1;
}

function run418() returns int {
    Options418 o = {};
    Extended418 e = {retries: 4};
    Shape418 s = new Square418();
    int|Err418 r = fail418(true);
    int k = r is SubErr418 ? 1 : 0;
    return configure418(retries = 5) + configure418(name = "x") + o.retries + extend418(1, total = 2)
        + e.retries + s.area() + k;
}

type Options419 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended419 record {|
    *Options419;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err419 distinct error;

type SubErr419 distinct Err419;

type Shape419 distinct object {
    function area() returns int;
};

class Square419 {
    *Shape419;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure419(*Options419 opts) returns int => opts.retries;

function extend419(int base, *Extended419 opts) returns int => base + opts.total;

function fail419(boolean b) returns int|Err419 {
    if b {
        return error SubErr419("x");
    }
    return 1;
}

function run419() returns int {
    Options419 o = {};
    Extended419 e = {retries: 4};
    Shape419 s = new Square419();
    int|Err419 r = fail419(true);
    int k = r is SubErr419 ? 1 : 0;
    return configure419(retries = 5) + configure419(name = "x") + o.retries + extend419(1, total = 2)
        + e.retries + s.area() + k;
}

type Options420 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended420 record {|
    *Options420;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err420 distinct error;

type SubErr420 distinct Err420;

type Shape420 distinct object {
    function area() returns int;
};

class Square420 {
    *Shape420;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure420(*Options420 opts) returns int => opts.retries;

function extend420(int base, *Extended420 opts) returns int => base + opts.total;

function fail420(boolean b) returns int|Err420 {
    if b {
        return error SubErr420("x");
    }
    return 1;
}

function run420() returns int {
    Options420 o = {};
    Extended420 e = {retries: 4};
    Shape420 s = new Square420();
    int|Err420 r = fail420(true);
    int k = r is SubErr420 ? 1 : 0;
    return configure420(retries = 5) + configure420(name = "x") + o.retries + extend420(1, total = 2)
        + e.retries + s.area() + k;
}

type Options421 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended421 record {|
    *Options421;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err421 distinct error;

type SubErr421 distinct Err421;

type Shape421 distinct object {
    function area() returns int;
};

class Square421 {
    *Shape421;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure421(*Options421 opts) returns int => opts.retries;

function extend421(int base, *Extended421 opts) returns int => base + opts.total;

function fail421(boolean b) returns int|Err421 {
    if b {
        return error SubErr421("x");
    }
    return 1;
}

function run421() returns int {
    Options421 o = {};
    Extended421 e = {retries: 4};
    Shape421 s = new Square421();
    int|Err421 r = fail421(true);
    int k = r is SubErr421 ? 1 : 0;
    return configure421(retries = 5) + configure421(name = "x") + o.retries + extend421(1, total = 2)
        + e.retries + s.area() + k;
}

type Options422 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended422 record {|
    *Options422;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err422 distinct error;

type SubErr422 distinct Err422;

type Shape422 distinct object {
    function area() returns int;
};

class Square422 {
    *Shape422;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure422(*Options422 opts) returns int => opts.retries;

function extend422(int base, *Extended422 opts) returns int => base + opts.total;

function fail422(boolean b) returns int|Err422 {
    if b {
        return error SubErr422("x");
    }
    return 1;
}

function run422() returns int {
    Options422 o = {};
    Extended422 e = {retries: 4};
    Shape422 s = new Square422();
    int|Err422 r = fail422(true);
    int k = r is SubErr422 ? 1 : 0;
    return configure422(retries = 5) + configure422(name = "x") + o.retries + extend422(1, total = 2)
        + e.retries + s.area() + k;
}

type Options423 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended423 record {|
    *Options423;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err423 distinct error;

type SubErr423 distinct Err423;

type Shape423 distinct object {
    function area() returns int;
};

class Square423 {
    *Shape423;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure423(*Options423 opts) returns int => opts.retries;

function extend423(int base, *Extended423 opts) returns int => base + opts.total;

function fail423(boolean b) returns int|Err423 {
    if b {
        return error SubErr423("x");
    }
    return 1;
}

function run423() returns int {
    Options423 o = {};
    Extended423 e = {retries: 4};
    Shape423 s = new Square423();
    int|Err423 r = fail423(true);
    int k = r is SubErr423 ? 1 : 0;
    return configure423(retries = 5) + configure423(name = "x") + o.retries + extend423(1, total = 2)
        + e.retries + s.area() + k;
}

type Options424 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended424 record {|
    *Options424;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err424 distinct error;

type SubErr424 distinct Err424;

type Shape424 distinct object {
    function area() returns int;
};

class Square424 {
    *Shape424;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure424(*Options424 opts) returns int => opts.retries;

function extend424(int base, *Extended424 opts) returns int => base + opts.total;

function fail424(boolean b) returns int|Err424 {
    if b {
        return error SubErr424("x");
    }
    return 1;
}

function run424() returns int {
    Options424 o = {};
    Extended424 e = {retries: 4};
    Shape424 s = new Square424();
    int|Err424 r = fail424(true);
    int k = r is SubErr424 ? 1 : 0;
    return configure424(retries = 5) + configure424(name = "x") + o.retries + extend424(1, total = 2)
        + e.retries + s.area() + k;
}

type Options425 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended425 record {|
    *Options425;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err425 distinct error;

type SubErr425 distinct Err425;

type Shape425 distinct object {
    function area() returns int;
};

class Square425 {
    *Shape425;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure425(*Options425 opts) returns int => opts.retries;

function extend425(int base, *Extended425 opts) returns int => base + opts.total;

function fail425(boolean b) returns int|Err425 {
    if b {
        return error SubErr425("x");
    }
    return 1;
}

function run425() returns int {
    Options425 o = {};
    Extended425 e = {retries: 4};
    Shape425 s = new Square425();
    int|Err425 r = fail425(true);
    int k = r is SubErr425 ? 1 : 0;
    return configure425(retries = 5) + configure425(name = "x") + o.retries + extend425(1, total = 2)
        + e.retries + s.area() + k;
}

type Options426 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended426 record {|
    *Options426;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err426 distinct error;

type SubErr426 distinct Err426;

type Shape426 distinct object {
    function area() returns int;
};

class Square426 {
    *Shape426;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure426(*Options426 opts) returns int => opts.retries;

function extend426(int base, *Extended426 opts) returns int => base + opts.total;

function fail426(boolean b) returns int|Err426 {
    if b {
        return error SubErr426("x");
    }
    return 1;
}

function run426() returns int {
    Options426 o = {};
    Extended426 e = {retries: 4};
    Shape426 s = new Square426();
    int|Err426 r = fail426(true);
    int k = r is SubErr426 ? 1 : 0;
    return configure426(retries = 5) + configure426(name = "x") + o.retries + extend426(1, total = 2)
        + e.retries + s.area() + k;
}

type Options427 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended427 record {|
    *Options427;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err427 distinct error;

type SubErr427 distinct Err427;

type Shape427 distinct object {
    function area() returns int;
};

class Square427 {
    *Shape427;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure427(*Options427 opts) returns int => opts.retries;

function extend427(int base, *Extended427 opts) returns int => base + opts.total;

function fail427(boolean b) returns int|Err427 {
    if b {
        return error SubErr427("x");
    }
    return 1;
}

function run427() returns int {
    Options427 o = {};
    Extended427 e = {retries: 4};
    Shape427 s = new Square427();
    int|Err427 r = fail427(true);
    int k = r is SubErr427 ? 1 : 0;
    return configure427(retries = 5) + configure427(name = "x") + o.retries + extend427(1, total = 2)
        + e.retries + s.area() + k;
}

type Options428 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended428 record {|
    *Options428;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err428 distinct error;

type SubErr428 distinct Err428;

type Shape428 distinct object {
    function area() returns int;
};

class Square428 {
    *Shape428;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure428(*Options428 opts) returns int => opts.retries;

function extend428(int base, *Extended428 opts) returns int => base + opts.total;

function fail428(boolean b) returns int|Err428 {
    if b {
        return error SubErr428("x");
    }
    return 1;
}

function run428() returns int {
    Options428 o = {};
    Extended428 e = {retries: 4};
    Shape428 s = new Square428();
    int|Err428 r = fail428(true);
    int k = r is SubErr428 ? 1 : 0;
    return configure428(retries = 5) + configure428(name = "x") + o.retries + extend428(1, total = 2)
        + e.retries + s.area() + k;
}

type Options429 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended429 record {|
    *Options429;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err429 distinct error;

type SubErr429 distinct Err429;

type Shape429 distinct object {
    function area() returns int;
};

class Square429 {
    *Shape429;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure429(*Options429 opts) returns int => opts.retries;

function extend429(int base, *Extended429 opts) returns int => base + opts.total;

function fail429(boolean b) returns int|Err429 {
    if b {
        return error SubErr429("x");
    }
    return 1;
}

function run429() returns int {
    Options429 o = {};
    Extended429 e = {retries: 4};
    Shape429 s = new Square429();
    int|Err429 r = fail429(true);
    int k = r is SubErr429 ? 1 : 0;
    return configure429(retries = 5) + configure429(name = "x") + o.retries + extend429(1, total = 2)
        + e.retries + s.area() + k;
}

type Options430 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended430 record {|
    *Options430;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err430 distinct error;

type SubErr430 distinct Err430;

type Shape430 distinct object {
    function area() returns int;
};

class Square430 {
    *Shape430;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure430(*Options430 opts) returns int => opts.retries;

function extend430(int base, *Extended430 opts) returns int => base + opts.total;

function fail430(boolean b) returns int|Err430 {
    if b {
        return error SubErr430("x");
    }
    return 1;
}

function run430() returns int {
    Options430 o = {};
    Extended430 e = {retries: 4};
    Shape430 s = new Square430();
    int|Err430 r = fail430(true);
    int k = r is SubErr430 ? 1 : 0;
    return configure430(retries = 5) + configure430(name = "x") + o.retries + extend430(1, total = 2)
        + e.retries + s.area() + k;
}

type Options431 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended431 record {|
    *Options431;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err431 distinct error;

type SubErr431 distinct Err431;

type Shape431 distinct object {
    function area() returns int;
};

class Square431 {
    *Shape431;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure431(*Options431 opts) returns int => opts.retries;

function extend431(int base, *Extended431 opts) returns int => base + opts.total;

function fail431(boolean b) returns int|Err431 {
    if b {
        return error SubErr431("x");
    }
    return 1;
}

function run431() returns int {
    Options431 o = {};
    Extended431 e = {retries: 4};
    Shape431 s = new Square431();
    int|Err431 r = fail431(true);
    int k = r is SubErr431 ? 1 : 0;
    return configure431(retries = 5) + configure431(name = "x") + o.retries + extend431(1, total = 2)
        + e.retries + s.area() + k;
}

type Options432 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended432 record {|
    *Options432;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err432 distinct error;

type SubErr432 distinct Err432;

type Shape432 distinct object {
    function area() returns int;
};

class Square432 {
    *Shape432;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure432(*Options432 opts) returns int => opts.retries;

function extend432(int base, *Extended432 opts) returns int => base + opts.total;

function fail432(boolean b) returns int|Err432 {
    if b {
        return error SubErr432("x");
    }
    return 1;
}

function run432() returns int {
    Options432 o = {};
    Extended432 e = {retries: 4};
    Shape432 s = new Square432();
    int|Err432 r = fail432(true);
    int k = r is SubErr432 ? 1 : 0;
    return configure432(retries = 5) + configure432(name = "x") + o.retries + extend432(1, total = 2)
        + e.retries + s.area() + k;
}

type Options433 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended433 record {|
    *Options433;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err433 distinct error;

type SubErr433 distinct Err433;

type Shape433 distinct object {
    function area() returns int;
};

class Square433 {
    *Shape433;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure433(*Options433 opts) returns int => opts.retries;

function extend433(int base, *Extended433 opts) returns int => base + opts.total;

function fail433(boolean b) returns int|Err433 {
    if b {
        return error SubErr433("x");
    }
    return 1;
}

function run433() returns int {
    Options433 o = {};
    Extended433 e = {retries: 4};
    Shape433 s = new Square433();
    int|Err433 r = fail433(true);
    int k = r is SubErr433 ? 1 : 0;
    return configure433(retries = 5) + configure433(name = "x") + o.retries + extend433(1, total = 2)
        + e.retries + s.area() + k;
}

type Options434 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended434 record {|
    *Options434;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err434 distinct error;

type SubErr434 distinct Err434;

type Shape434 distinct object {
    function area() returns int;
};

class Square434 {
    *Shape434;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure434(*Options434 opts) returns int => opts.retries;

function extend434(int base, *Extended434 opts) returns int => base + opts.total;

function fail434(boolean b) returns int|Err434 {
    if b {
        return error SubErr434("x");
    }
    return 1;
}

function run434() returns int {
    Options434 o = {};
    Extended434 e = {retries: 4};
    Shape434 s = new Square434();
    int|Err434 r = fail434(true);
    int k = r is SubErr434 ? 1 : 0;
    return configure434(retries = 5) + configure434(name = "x") + o.retries + extend434(1, total = 2)
        + e.retries + s.area() + k;
}

type Options435 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended435 record {|
    *Options435;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err435 distinct error;

type SubErr435 distinct Err435;

type Shape435 distinct object {
    function area() returns int;
};

class Square435 {
    *Shape435;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure435(*Options435 opts) returns int => opts.retries;

function extend435(int base, *Extended435 opts) returns int => base + opts.total;

function fail435(boolean b) returns int|Err435 {
    if b {
        return error SubErr435("x");
    }
    return 1;
}

function run435() returns int {
    Options435 o = {};
    Extended435 e = {retries: 4};
    Shape435 s = new Square435();
    int|Err435 r = fail435(true);
    int k = r is SubErr435 ? 1 : 0;
    return configure435(retries = 5) + configure435(name = "x") + o.retries + extend435(1, total = 2)
        + e.retries + s.area() + k;
}

type Options436 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended436 record {|
    *Options436;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err436 distinct error;

type SubErr436 distinct Err436;

type Shape436 distinct object {
    function area() returns int;
};

class Square436 {
    *Shape436;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure436(*Options436 opts) returns int => opts.retries;

function extend436(int base, *Extended436 opts) returns int => base + opts.total;

function fail436(boolean b) returns int|Err436 {
    if b {
        return error SubErr436("x");
    }
    return 1;
}

function run436() returns int {
    Options436 o = {};
    Extended436 e = {retries: 4};
    Shape436 s = new Square436();
    int|Err436 r = fail436(true);
    int k = r is SubErr436 ? 1 : 0;
    return configure436(retries = 5) + configure436(name = "x") + o.retries + extend436(1, total = 2)
        + e.retries + s.area() + k;
}

type Options437 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended437 record {|
    *Options437;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err437 distinct error;

type SubErr437 distinct Err437;

type Shape437 distinct object {
    function area() returns int;
};

class Square437 {
    *Shape437;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure437(*Options437 opts) returns int => opts.retries;

function extend437(int base, *Extended437 opts) returns int => base + opts.total;

function fail437(boolean b) returns int|Err437 {
    if b {
        return error SubErr437("x");
    }
    return 1;
}

function run437() returns int {
    Options437 o = {};
    Extended437 e = {retries: 4};
    Shape437 s = new Square437();
    int|Err437 r = fail437(true);
    int k = r is SubErr437 ? 1 : 0;
    return configure437(retries = 5) + configure437(name = "x") + o.retries + extend437(1, total = 2)
        + e.retries + s.area() + k;
}

type Options438 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended438 record {|
    *Options438;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err438 distinct error;

type SubErr438 distinct Err438;

type Shape438 distinct object {
    function area() returns int;
};

class Square438 {
    *Shape438;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure438(*Options438 opts) returns int => opts.retries;

function extend438(int base, *Extended438 opts) returns int => base + opts.total;

function fail438(boolean b) returns int|Err438 {
    if b {
        return error SubErr438("x");
    }
    return 1;
}

function run438() returns int {
    Options438 o = {};
    Extended438 e = {retries: 4};
    Shape438 s = new Square438();
    int|Err438 r = fail438(true);
    int k = r is SubErr438 ? 1 : 0;
    return configure438(retries = 5) + configure438(name = "x") + o.retries + extend438(1, total = 2)
        + e.retries + s.area() + k;
}

type Options439 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended439 record {|
    *Options439;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err439 distinct error;

type SubErr439 distinct Err439;

type Shape439 distinct object {
    function area() returns int;
};

class Square439 {
    *Shape439;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure439(*Options439 opts) returns int => opts.retries;

function extend439(int base, *Extended439 opts) returns int => base + opts.total;

function fail439(boolean b) returns int|Err439 {
    if b {
        return error SubErr439("x");
    }
    return 1;
}

function run439() returns int {
    Options439 o = {};
    Extended439 e = {retries: 4};
    Shape439 s = new Square439();
    int|Err439 r = fail439(true);
    int k = r is SubErr439 ? 1 : 0;
    return configure439(retries = 5) + configure439(name = "x") + o.retries + extend439(1, total = 2)
        + e.retries + s.area() + k;
}

type Options440 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended440 record {|
    *Options440;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err440 distinct error;

type SubErr440 distinct Err440;

type Shape440 distinct object {
    function area() returns int;
};

class Square440 {
    *Shape440;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure440(*Options440 opts) returns int => opts.retries;

function extend440(int base, *Extended440 opts) returns int => base + opts.total;

function fail440(boolean b) returns int|Err440 {
    if b {
        return error SubErr440("x");
    }
    return 1;
}

function run440() returns int {
    Options440 o = {};
    Extended440 e = {retries: 4};
    Shape440 s = new Square440();
    int|Err440 r = fail440(true);
    int k = r is SubErr440 ? 1 : 0;
    return configure440(retries = 5) + configure440(name = "x") + o.retries + extend440(1, total = 2)
        + e.retries + s.area() + k;
}

type Options441 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended441 record {|
    *Options441;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err441 distinct error;

type SubErr441 distinct Err441;

type Shape441 distinct object {
    function area() returns int;
};

class Square441 {
    *Shape441;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure441(*Options441 opts) returns int => opts.retries;

function extend441(int base, *Extended441 opts) returns int => base + opts.total;

function fail441(boolean b) returns int|Err441 {
    if b {
        return error SubErr441("x");
    }
    return 1;
}

function run441() returns int {
    Options441 o = {};
    Extended441 e = {retries: 4};
    Shape441 s = new Square441();
    int|Err441 r = fail441(true);
    int k = r is SubErr441 ? 1 : 0;
    return configure441(retries = 5) + configure441(name = "x") + o.retries + extend441(1, total = 2)
        + e.retries + s.area() + k;
}

type Options442 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended442 record {|
    *Options442;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err442 distinct error;

type SubErr442 distinct Err442;

type Shape442 distinct object {
    function area() returns int;
};

class Square442 {
    *Shape442;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure442(*Options442 opts) returns int => opts.retries;

function extend442(int base, *Extended442 opts) returns int => base + opts.total;

function fail442(boolean b) returns int|Err442 {
    if b {
        return error SubErr442("x");
    }
    return 1;
}

function run442() returns int {
    Options442 o = {};
    Extended442 e = {retries: 4};
    Shape442 s = new Square442();
    int|Err442 r = fail442(true);
    int k = r is SubErr442 ? 1 : 0;
    return configure442(retries = 5) + configure442(name = "x") + o.retries + extend442(1, total = 2)
        + e.retries + s.area() + k;
}

type Options443 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended443 record {|
    *Options443;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err443 distinct error;

type SubErr443 distinct Err443;

type Shape443 distinct object {
    function area() returns int;
};

class Square443 {
    *Shape443;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure443(*Options443 opts) returns int => opts.retries;

function extend443(int base, *Extended443 opts) returns int => base + opts.total;

function fail443(boolean b) returns int|Err443 {
    if b {
        return error SubErr443("x");
    }
    return 1;
}

function run443() returns int {
    Options443 o = {};
    Extended443 e = {retries: 4};
    Shape443 s = new Square443();
    int|Err443 r = fail443(true);
    int k = r is SubErr443 ? 1 : 0;
    return configure443(retries = 5) + configure443(name = "x") + o.retries + extend443(1, total = 2)
        + e.retries + s.area() + k;
}

type Options444 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended444 record {|
    *Options444;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err444 distinct error;

type SubErr444 distinct Err444;

type Shape444 distinct object {
    function area() returns int;
};

class Square444 {
    *Shape444;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure444(*Options444 opts) returns int => opts.retries;

function extend444(int base, *Extended444 opts) returns int => base + opts.total;

function fail444(boolean b) returns int|Err444 {
    if b {
        return error SubErr444("x");
    }
    return 1;
}

function run444() returns int {
    Options444 o = {};
    Extended444 e = {retries: 4};
    Shape444 s = new Square444();
    int|Err444 r = fail444(true);
    int k = r is SubErr444 ? 1 : 0;
    return configure444(retries = 5) + configure444(name = "x") + o.retries + extend444(1, total = 2)
        + e.retries + s.area() + k;
}

type Options445 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended445 record {|
    *Options445;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err445 distinct error;

type SubErr445 distinct Err445;

type Shape445 distinct object {
    function area() returns int;
};

class Square445 {
    *Shape445;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure445(*Options445 opts) returns int => opts.retries;

function extend445(int base, *Extended445 opts) returns int => base + opts.total;

function fail445(boolean b) returns int|Err445 {
    if b {
        return error SubErr445("x");
    }
    return 1;
}

function run445() returns int {
    Options445 o = {};
    Extended445 e = {retries: 4};
    Shape445 s = new Square445();
    int|Err445 r = fail445(true);
    int k = r is SubErr445 ? 1 : 0;
    return configure445(retries = 5) + configure445(name = "x") + o.retries + extend445(1, total = 2)
        + e.retries + s.area() + k;
}

type Options446 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended446 record {|
    *Options446;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err446 distinct error;

type SubErr446 distinct Err446;

type Shape446 distinct object {
    function area() returns int;
};

class Square446 {
    *Shape446;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure446(*Options446 opts) returns int => opts.retries;

function extend446(int base, *Extended446 opts) returns int => base + opts.total;

function fail446(boolean b) returns int|Err446 {
    if b {
        return error SubErr446("x");
    }
    return 1;
}

function run446() returns int {
    Options446 o = {};
    Extended446 e = {retries: 4};
    Shape446 s = new Square446();
    int|Err446 r = fail446(true);
    int k = r is SubErr446 ? 1 : 0;
    return configure446(retries = 5) + configure446(name = "x") + o.retries + extend446(1, total = 2)
        + e.retries + s.area() + k;
}

type Options447 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended447 record {|
    *Options447;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err447 distinct error;

type SubErr447 distinct Err447;

type Shape447 distinct object {
    function area() returns int;
};

class Square447 {
    *Shape447;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure447(*Options447 opts) returns int => opts.retries;

function extend447(int base, *Extended447 opts) returns int => base + opts.total;

function fail447(boolean b) returns int|Err447 {
    if b {
        return error SubErr447("x");
    }
    return 1;
}

function run447() returns int {
    Options447 o = {};
    Extended447 e = {retries: 4};
    Shape447 s = new Square447();
    int|Err447 r = fail447(true);
    int k = r is SubErr447 ? 1 : 0;
    return configure447(retries = 5) + configure447(name = "x") + o.retries + extend447(1, total = 2)
        + e.retries + s.area() + k;
}

type Options448 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended448 record {|
    *Options448;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err448 distinct error;

type SubErr448 distinct Err448;

type Shape448 distinct object {
    function area() returns int;
};

class Square448 {
    *Shape448;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure448(*Options448 opts) returns int => opts.retries;

function extend448(int base, *Extended448 opts) returns int => base + opts.total;

function fail448(boolean b) returns int|Err448 {
    if b {
        return error SubErr448("x");
    }
    return 1;
}

function run448() returns int {
    Options448 o = {};
    Extended448 e = {retries: 4};
    Shape448 s = new Square448();
    int|Err448 r = fail448(true);
    int k = r is SubErr448 ? 1 : 0;
    return configure448(retries = 5) + configure448(name = "x") + o.retries + extend448(1, total = 2)
        + e.retries + s.area() + k;
}

type Options449 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended449 record {|
    *Options449;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err449 distinct error;

type SubErr449 distinct Err449;

type Shape449 distinct object {
    function area() returns int;
};

class Square449 {
    *Shape449;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure449(*Options449 opts) returns int => opts.retries;

function extend449(int base, *Extended449 opts) returns int => base + opts.total;

function fail449(boolean b) returns int|Err449 {
    if b {
        return error SubErr449("x");
    }
    return 1;
}

function run449() returns int {
    Options449 o = {};
    Extended449 e = {retries: 4};
    Shape449 s = new Square449();
    int|Err449 r = fail449(true);
    int k = r is SubErr449 ? 1 : 0;
    return configure449(retries = 5) + configure449(name = "x") + o.retries + extend449(1, total = 2)
        + e.retries + s.area() + k;
}

type Options450 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended450 record {|
    *Options450;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err450 distinct error;

type SubErr450 distinct Err450;

type Shape450 distinct object {
    function area() returns int;
};

class Square450 {
    *Shape450;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure450(*Options450 opts) returns int => opts.retries;

function extend450(int base, *Extended450 opts) returns int => base + opts.total;

function fail450(boolean b) returns int|Err450 {
    if b {
        return error SubErr450("x");
    }
    return 1;
}

function run450() returns int {
    Options450 o = {};
    Extended450 e = {retries: 4};
    Shape450 s = new Square450();
    int|Err450 r = fail450(true);
    int k = r is SubErr450 ? 1 : 0;
    return configure450(retries = 5) + configure450(name = "x") + o.retries + extend450(1, total = 2)
        + e.retries + s.area() + k;
}

type Options451 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended451 record {|
    *Options451;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err451 distinct error;

type SubErr451 distinct Err451;

type Shape451 distinct object {
    function area() returns int;
};

class Square451 {
    *Shape451;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure451(*Options451 opts) returns int => opts.retries;

function extend451(int base, *Extended451 opts) returns int => base + opts.total;

function fail451(boolean b) returns int|Err451 {
    if b {
        return error SubErr451("x");
    }
    return 1;
}

function run451() returns int {
    Options451 o = {};
    Extended451 e = {retries: 4};
    Shape451 s = new Square451();
    int|Err451 r = fail451(true);
    int k = r is SubErr451 ? 1 : 0;
    return configure451(retries = 5) + configure451(name = "x") + o.retries + extend451(1, total = 2)
        + e.retries + s.area() + k;
}

type Options452 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended452 record {|
    *Options452;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err452 distinct error;

type SubErr452 distinct Err452;

type Shape452 distinct object {
    function area() returns int;
};

class Square452 {
    *Shape452;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure452(*Options452 opts) returns int => opts.retries;

function extend452(int base, *Extended452 opts) returns int => base + opts.total;

function fail452(boolean b) returns int|Err452 {
    if b {
        return error SubErr452("x");
    }
    return 1;
}

function run452() returns int {
    Options452 o = {};
    Extended452 e = {retries: 4};
    Shape452 s = new Square452();
    int|Err452 r = fail452(true);
    int k = r is SubErr452 ? 1 : 0;
    return configure452(retries = 5) + configure452(name = "x") + o.retries + extend452(1, total = 2)
        + e.retries + s.area() + k;
}

type Options453 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended453 record {|
    *Options453;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err453 distinct error;

type SubErr453 distinct Err453;

type Shape453 distinct object {
    function area() returns int;
};

class Square453 {
    *Shape453;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure453(*Options453 opts) returns int => opts.retries;

function extend453(int base, *Extended453 opts) returns int => base + opts.total;

function fail453(boolean b) returns int|Err453 {
    if b {
        return error SubErr453("x");
    }
    return 1;
}

function run453() returns int {
    Options453 o = {};
    Extended453 e = {retries: 4};
    Shape453 s = new Square453();
    int|Err453 r = fail453(true);
    int k = r is SubErr453 ? 1 : 0;
    return configure453(retries = 5) + configure453(name = "x") + o.retries + extend453(1, total = 2)
        + e.retries + s.area() + k;
}

type Options454 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended454 record {|
    *Options454;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err454 distinct error;

type SubErr454 distinct Err454;

type Shape454 distinct object {
    function area() returns int;
};

class Square454 {
    *Shape454;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure454(*Options454 opts) returns int => opts.retries;

function extend454(int base, *Extended454 opts) returns int => base + opts.total;

function fail454(boolean b) returns int|Err454 {
    if b {
        return error SubErr454("x");
    }
    return 1;
}

function run454() returns int {
    Options454 o = {};
    Extended454 e = {retries: 4};
    Shape454 s = new Square454();
    int|Err454 r = fail454(true);
    int k = r is SubErr454 ? 1 : 0;
    return configure454(retries = 5) + configure454(name = "x") + o.retries + extend454(1, total = 2)
        + e.retries + s.area() + k;
}

type Options455 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended455 record {|
    *Options455;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err455 distinct error;

type SubErr455 distinct Err455;

type Shape455 distinct object {
    function area() returns int;
};

class Square455 {
    *Shape455;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure455(*Options455 opts) returns int => opts.retries;

function extend455(int base, *Extended455 opts) returns int => base + opts.total;

function fail455(boolean b) returns int|Err455 {
    if b {
        return error SubErr455("x");
    }
    return 1;
}

function run455() returns int {
    Options455 o = {};
    Extended455 e = {retries: 4};
    Shape455 s = new Square455();
    int|Err455 r = fail455(true);
    int k = r is SubErr455 ? 1 : 0;
    return configure455(retries = 5) + configure455(name = "x") + o.retries + extend455(1, total = 2)
        + e.retries + s.area() + k;
}

type Options456 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended456 record {|
    *Options456;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err456 distinct error;

type SubErr456 distinct Err456;

type Shape456 distinct object {
    function area() returns int;
};

class Square456 {
    *Shape456;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure456(*Options456 opts) returns int => opts.retries;

function extend456(int base, *Extended456 opts) returns int => base + opts.total;

function fail456(boolean b) returns int|Err456 {
    if b {
        return error SubErr456("x");
    }
    return 1;
}

function run456() returns int {
    Options456 o = {};
    Extended456 e = {retries: 4};
    Shape456 s = new Square456();
    int|Err456 r = fail456(true);
    int k = r is SubErr456 ? 1 : 0;
    return configure456(retries = 5) + configure456(name = "x") + o.retries + extend456(1, total = 2)
        + e.retries + s.area() + k;
}

type Options457 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended457 record {|
    *Options457;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err457 distinct error;

type SubErr457 distinct Err457;

type Shape457 distinct object {
    function area() returns int;
};

class Square457 {
    *Shape457;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure457(*Options457 opts) returns int => opts.retries;

function extend457(int base, *Extended457 opts) returns int => base + opts.total;

function fail457(boolean b) returns int|Err457 {
    if b {
        return error SubErr457("x");
    }
    return 1;
}

function run457() returns int {
    Options457 o = {};
    Extended457 e = {retries: 4};
    Shape457 s = new Square457();
    int|Err457 r = fail457(true);
    int k = r is SubErr457 ? 1 : 0;
    return configure457(retries = 5) + configure457(name = "x") + o.retries + extend457(1, total = 2)
        + e.retries + s.area() + k;
}

type Options458 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended458 record {|
    *Options458;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err458 distinct error;

type SubErr458 distinct Err458;

type Shape458 distinct object {
    function area() returns int;
};

class Square458 {
    *Shape458;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure458(*Options458 opts) returns int => opts.retries;

function extend458(int base, *Extended458 opts) returns int => base + opts.total;

function fail458(boolean b) returns int|Err458 {
    if b {
        return error SubErr458("x");
    }
    return 1;
}

function run458() returns int {
    Options458 o = {};
    Extended458 e = {retries: 4};
    Shape458 s = new Square458();
    int|Err458 r = fail458(true);
    int k = r is SubErr458 ? 1 : 0;
    return configure458(retries = 5) + configure458(name = "x") + o.retries + extend458(1, total = 2)
        + e.retries + s.area() + k;
}

type Options459 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended459 record {|
    *Options459;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err459 distinct error;

type SubErr459 distinct Err459;

type Shape459 distinct object {
    function area() returns int;
};

class Square459 {
    *Shape459;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure459(*Options459 opts) returns int => opts.retries;

function extend459(int base, *Extended459 opts) returns int => base + opts.total;

function fail459(boolean b) returns int|Err459 {
    if b {
        return error SubErr459("x");
    }
    return 1;
}

function run459() returns int {
    Options459 o = {};
    Extended459 e = {retries: 4};
    Shape459 s = new Square459();
    int|Err459 r = fail459(true);
    int k = r is SubErr459 ? 1 : 0;
    return configure459(retries = 5) + configure459(name = "x") + o.retries + extend459(1, total = 2)
        + e.retries + s.area() + k;
}

type Options460 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended460 record {|
    *Options460;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err460 distinct error;

type SubErr460 distinct Err460;

type Shape460 distinct object {
    function area() returns int;
};

class Square460 {
    *Shape460;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure460(*Options460 opts) returns int => opts.retries;

function extend460(int base, *Extended460 opts) returns int => base + opts.total;

function fail460(boolean b) returns int|Err460 {
    if b {
        return error SubErr460("x");
    }
    return 1;
}

function run460() returns int {
    Options460 o = {};
    Extended460 e = {retries: 4};
    Shape460 s = new Square460();
    int|Err460 r = fail460(true);
    int k = r is SubErr460 ? 1 : 0;
    return configure460(retries = 5) + configure460(name = "x") + o.retries + extend460(1, total = 2)
        + e.retries + s.area() + k;
}

type Options461 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended461 record {|
    *Options461;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err461 distinct error;

type SubErr461 distinct Err461;

type Shape461 distinct object {
    function area() returns int;
};

class Square461 {
    *Shape461;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure461(*Options461 opts) returns int => opts.retries;

function extend461(int base, *Extended461 opts) returns int => base + opts.total;

function fail461(boolean b) returns int|Err461 {
    if b {
        return error SubErr461("x");
    }
    return 1;
}

function run461() returns int {
    Options461 o = {};
    Extended461 e = {retries: 4};
    Shape461 s = new Square461();
    int|Err461 r = fail461(true);
    int k = r is SubErr461 ? 1 : 0;
    return configure461(retries = 5) + configure461(name = "x") + o.retries + extend461(1, total = 2)
        + e.retries + s.area() + k;
}

type Options462 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended462 record {|
    *Options462;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err462 distinct error;

type SubErr462 distinct Err462;

type Shape462 distinct object {
    function area() returns int;
};

class Square462 {
    *Shape462;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure462(*Options462 opts) returns int => opts.retries;

function extend462(int base, *Extended462 opts) returns int => base + opts.total;

function fail462(boolean b) returns int|Err462 {
    if b {
        return error SubErr462("x");
    }
    return 1;
}

function run462() returns int {
    Options462 o = {};
    Extended462 e = {retries: 4};
    Shape462 s = new Square462();
    int|Err462 r = fail462(true);
    int k = r is SubErr462 ? 1 : 0;
    return configure462(retries = 5) + configure462(name = "x") + o.retries + extend462(1, total = 2)
        + e.retries + s.area() + k;
}

type Options463 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended463 record {|
    *Options463;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err463 distinct error;

type SubErr463 distinct Err463;

type Shape463 distinct object {
    function area() returns int;
};

class Square463 {
    *Shape463;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure463(*Options463 opts) returns int => opts.retries;

function extend463(int base, *Extended463 opts) returns int => base + opts.total;

function fail463(boolean b) returns int|Err463 {
    if b {
        return error SubErr463("x");
    }
    return 1;
}

function run463() returns int {
    Options463 o = {};
    Extended463 e = {retries: 4};
    Shape463 s = new Square463();
    int|Err463 r = fail463(true);
    int k = r is SubErr463 ? 1 : 0;
    return configure463(retries = 5) + configure463(name = "x") + o.retries + extend463(1, total = 2)
        + e.retries + s.area() + k;
}

type Options464 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended464 record {|
    *Options464;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err464 distinct error;

type SubErr464 distinct Err464;

type Shape464 distinct object {
    function area() returns int;
};

class Square464 {
    *Shape464;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure464(*Options464 opts) returns int => opts.retries;

function extend464(int base, *Extended464 opts) returns int => base + opts.total;

function fail464(boolean b) returns int|Err464 {
    if b {
        return error SubErr464("x");
    }
    return 1;
}

function run464() returns int {
    Options464 o = {};
    Extended464 e = {retries: 4};
    Shape464 s = new Square464();
    int|Err464 r = fail464(true);
    int k = r is SubErr464 ? 1 : 0;
    return configure464(retries = 5) + configure464(name = "x") + o.retries + extend464(1, total = 2)
        + e.retries + s.area() + k;
}

type Options465 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended465 record {|
    *Options465;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err465 distinct error;

type SubErr465 distinct Err465;

type Shape465 distinct object {
    function area() returns int;
};

class Square465 {
    *Shape465;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure465(*Options465 opts) returns int => opts.retries;

function extend465(int base, *Extended465 opts) returns int => base + opts.total;

function fail465(boolean b) returns int|Err465 {
    if b {
        return error SubErr465("x");
    }
    return 1;
}

function run465() returns int {
    Options465 o = {};
    Extended465 e = {retries: 4};
    Shape465 s = new Square465();
    int|Err465 r = fail465(true);
    int k = r is SubErr465 ? 1 : 0;
    return configure465(retries = 5) + configure465(name = "x") + o.retries + extend465(1, total = 2)
        + e.retries + s.area() + k;
}

type Options466 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended466 record {|
    *Options466;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err466 distinct error;

type SubErr466 distinct Err466;

type Shape466 distinct object {
    function area() returns int;
};

class Square466 {
    *Shape466;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure466(*Options466 opts) returns int => opts.retries;

function extend466(int base, *Extended466 opts) returns int => base + opts.total;

function fail466(boolean b) returns int|Err466 {
    if b {
        return error SubErr466("x");
    }
    return 1;
}

function run466() returns int {
    Options466 o = {};
    Extended466 e = {retries: 4};
    Shape466 s = new Square466();
    int|Err466 r = fail466(true);
    int k = r is SubErr466 ? 1 : 0;
    return configure466(retries = 5) + configure466(name = "x") + o.retries + extend466(1, total = 2)
        + e.retries + s.area() + k;
}

type Options467 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended467 record {|
    *Options467;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err467 distinct error;

type SubErr467 distinct Err467;

type Shape467 distinct object {
    function area() returns int;
};

class Square467 {
    *Shape467;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure467(*Options467 opts) returns int => opts.retries;

function extend467(int base, *Extended467 opts) returns int => base + opts.total;

function fail467(boolean b) returns int|Err467 {
    if b {
        return error SubErr467("x");
    }
    return 1;
}

function run467() returns int {
    Options467 o = {};
    Extended467 e = {retries: 4};
    Shape467 s = new Square467();
    int|Err467 r = fail467(true);
    int k = r is SubErr467 ? 1 : 0;
    return configure467(retries = 5) + configure467(name = "x") + o.retries + extend467(1, total = 2)
        + e.retries + s.area() + k;
}

type Options468 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended468 record {|
    *Options468;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err468 distinct error;

type SubErr468 distinct Err468;

type Shape468 distinct object {
    function area() returns int;
};

class Square468 {
    *Shape468;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure468(*Options468 opts) returns int => opts.retries;

function extend468(int base, *Extended468 opts) returns int => base + opts.total;

function fail468(boolean b) returns int|Err468 {
    if b {
        return error SubErr468("x");
    }
    return 1;
}

function run468() returns int {
    Options468 o = {};
    Extended468 e = {retries: 4};
    Shape468 s = new Square468();
    int|Err468 r = fail468(true);
    int k = r is SubErr468 ? 1 : 0;
    return configure468(retries = 5) + configure468(name = "x") + o.retries + extend468(1, total = 2)
        + e.retries + s.area() + k;
}

type Options469 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended469 record {|
    *Options469;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err469 distinct error;

type SubErr469 distinct Err469;

type Shape469 distinct object {
    function area() returns int;
};

class Square469 {
    *Shape469;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure469(*Options469 opts) returns int => opts.retries;

function extend469(int base, *Extended469 opts) returns int => base + opts.total;

function fail469(boolean b) returns int|Err469 {
    if b {
        return error SubErr469("x");
    }
    return 1;
}

function run469() returns int {
    Options469 o = {};
    Extended469 e = {retries: 4};
    Shape469 s = new Square469();
    int|Err469 r = fail469(true);
    int k = r is SubErr469 ? 1 : 0;
    return configure469(retries = 5) + configure469(name = "x") + o.retries + extend469(1, total = 2)
        + e.retries + s.area() + k;
}

type Options470 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended470 record {|
    *Options470;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err470 distinct error;

type SubErr470 distinct Err470;

type Shape470 distinct object {
    function area() returns int;
};

class Square470 {
    *Shape470;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure470(*Options470 opts) returns int => opts.retries;

function extend470(int base, *Extended470 opts) returns int => base + opts.total;

function fail470(boolean b) returns int|Err470 {
    if b {
        return error SubErr470("x");
    }
    return 1;
}

function run470() returns int {
    Options470 o = {};
    Extended470 e = {retries: 4};
    Shape470 s = new Square470();
    int|Err470 r = fail470(true);
    int k = r is SubErr470 ? 1 : 0;
    return configure470(retries = 5) + configure470(name = "x") + o.retries + extend470(1, total = 2)
        + e.retries + s.area() + k;
}

type Options471 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended471 record {|
    *Options471;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err471 distinct error;

type SubErr471 distinct Err471;

type Shape471 distinct object {
    function area() returns int;
};

class Square471 {
    *Shape471;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure471(*Options471 opts) returns int => opts.retries;

function extend471(int base, *Extended471 opts) returns int => base + opts.total;

function fail471(boolean b) returns int|Err471 {
    if b {
        return error SubErr471("x");
    }
    return 1;
}

function run471() returns int {
    Options471 o = {};
    Extended471 e = {retries: 4};
    Shape471 s = new Square471();
    int|Err471 r = fail471(true);
    int k = r is SubErr471 ? 1 : 0;
    return configure471(retries = 5) + configure471(name = "x") + o.retries + extend471(1, total = 2)
        + e.retries + s.area() + k;
}

type Options472 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended472 record {|
    *Options472;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err472 distinct error;

type SubErr472 distinct Err472;

type Shape472 distinct object {
    function area() returns int;
};

class Square472 {
    *Shape472;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure472(*Options472 opts) returns int => opts.retries;

function extend472(int base, *Extended472 opts) returns int => base + opts.total;

function fail472(boolean b) returns int|Err472 {
    if b {
        return error SubErr472("x");
    }
    return 1;
}

function run472() returns int {
    Options472 o = {};
    Extended472 e = {retries: 4};
    Shape472 s = new Square472();
    int|Err472 r = fail472(true);
    int k = r is SubErr472 ? 1 : 0;
    return configure472(retries = 5) + configure472(name = "x") + o.retries + extend472(1, total = 2)
        + e.retries + s.area() + k;
}

type Options473 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended473 record {|
    *Options473;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err473 distinct error;

type SubErr473 distinct Err473;

type Shape473 distinct object {
    function area() returns int;
};

class Square473 {
    *Shape473;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure473(*Options473 opts) returns int => opts.retries;

function extend473(int base, *Extended473 opts) returns int => base + opts.total;

function fail473(boolean b) returns int|Err473 {
    if b {
        return error SubErr473("x");
    }
    return 1;
}

function run473() returns int {
    Options473 o = {};
    Extended473 e = {retries: 4};
    Shape473 s = new Square473();
    int|Err473 r = fail473(true);
    int k = r is SubErr473 ? 1 : 0;
    return configure473(retries = 5) + configure473(name = "x") + o.retries + extend473(1, total = 2)
        + e.retries + s.area() + k;
}

type Options474 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended474 record {|
    *Options474;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err474 distinct error;

type SubErr474 distinct Err474;

type Shape474 distinct object {
    function area() returns int;
};

class Square474 {
    *Shape474;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure474(*Options474 opts) returns int => opts.retries;

function extend474(int base, *Extended474 opts) returns int => base + opts.total;

function fail474(boolean b) returns int|Err474 {
    if b {
        return error SubErr474("x");
    }
    return 1;
}

function run474() returns int {
    Options474 o = {};
    Extended474 e = {retries: 4};
    Shape474 s = new Square474();
    int|Err474 r = fail474(true);
    int k = r is SubErr474 ? 1 : 0;
    return configure474(retries = 5) + configure474(name = "x") + o.retries + extend474(1, total = 2)
        + e.retries + s.area() + k;
}

type Options475 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended475 record {|
    *Options475;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err475 distinct error;

type SubErr475 distinct Err475;

type Shape475 distinct object {
    function area() returns int;
};

class Square475 {
    *Shape475;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure475(*Options475 opts) returns int => opts.retries;

function extend475(int base, *Extended475 opts) returns int => base + opts.total;

function fail475(boolean b) returns int|Err475 {
    if b {
        return error SubErr475("x");
    }
    return 1;
}

function run475() returns int {
    Options475 o = {};
    Extended475 e = {retries: 4};
    Shape475 s = new Square475();
    int|Err475 r = fail475(true);
    int k = r is SubErr475 ? 1 : 0;
    return configure475(retries = 5) + configure475(name = "x") + o.retries + extend475(1, total = 2)
        + e.retries + s.area() + k;
}

type Options476 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended476 record {|
    *Options476;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err476 distinct error;

type SubErr476 distinct Err476;

type Shape476 distinct object {
    function area() returns int;
};

class Square476 {
    *Shape476;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure476(*Options476 opts) returns int => opts.retries;

function extend476(int base, *Extended476 opts) returns int => base + opts.total;

function fail476(boolean b) returns int|Err476 {
    if b {
        return error SubErr476("x");
    }
    return 1;
}

function run476() returns int {
    Options476 o = {};
    Extended476 e = {retries: 4};
    Shape476 s = new Square476();
    int|Err476 r = fail476(true);
    int k = r is SubErr476 ? 1 : 0;
    return configure476(retries = 5) + configure476(name = "x") + o.retries + extend476(1, total = 2)
        + e.retries + s.area() + k;
}

type Options477 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended477 record {|
    *Options477;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err477 distinct error;

type SubErr477 distinct Err477;

type Shape477 distinct object {
    function area() returns int;
};

class Square477 {
    *Shape477;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure477(*Options477 opts) returns int => opts.retries;

function extend477(int base, *Extended477 opts) returns int => base + opts.total;

function fail477(boolean b) returns int|Err477 {
    if b {
        return error SubErr477("x");
    }
    return 1;
}

function run477() returns int {
    Options477 o = {};
    Extended477 e = {retries: 4};
    Shape477 s = new Square477();
    int|Err477 r = fail477(true);
    int k = r is SubErr477 ? 1 : 0;
    return configure477(retries = 5) + configure477(name = "x") + o.retries + extend477(1, total = 2)
        + e.retries + s.area() + k;
}

type Options478 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended478 record {|
    *Options478;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err478 distinct error;

type SubErr478 distinct Err478;

type Shape478 distinct object {
    function area() returns int;
};

class Square478 {
    *Shape478;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure478(*Options478 opts) returns int => opts.retries;

function extend478(int base, *Extended478 opts) returns int => base + opts.total;

function fail478(boolean b) returns int|Err478 {
    if b {
        return error SubErr478("x");
    }
    return 1;
}

function run478() returns int {
    Options478 o = {};
    Extended478 e = {retries: 4};
    Shape478 s = new Square478();
    int|Err478 r = fail478(true);
    int k = r is SubErr478 ? 1 : 0;
    return configure478(retries = 5) + configure478(name = "x") + o.retries + extend478(1, total = 2)
        + e.retries + s.area() + k;
}

type Options479 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended479 record {|
    *Options479;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err479 distinct error;

type SubErr479 distinct Err479;

type Shape479 distinct object {
    function area() returns int;
};

class Square479 {
    *Shape479;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure479(*Options479 opts) returns int => opts.retries;

function extend479(int base, *Extended479 opts) returns int => base + opts.total;

function fail479(boolean b) returns int|Err479 {
    if b {
        return error SubErr479("x");
    }
    return 1;
}

function run479() returns int {
    Options479 o = {};
    Extended479 e = {retries: 4};
    Shape479 s = new Square479();
    int|Err479 r = fail479(true);
    int k = r is SubErr479 ? 1 : 0;
    return configure479(retries = 5) + configure479(name = "x") + o.retries + extend479(1, total = 2)
        + e.retries + s.area() + k;
}

type Options480 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended480 record {|
    *Options480;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err480 distinct error;

type SubErr480 distinct Err480;

type Shape480 distinct object {
    function area() returns int;
};

class Square480 {
    *Shape480;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure480(*Options480 opts) returns int => opts.retries;

function extend480(int base, *Extended480 opts) returns int => base + opts.total;

function fail480(boolean b) returns int|Err480 {
    if b {
        return error SubErr480("x");
    }
    return 1;
}

function run480() returns int {
    Options480 o = {};
    Extended480 e = {retries: 4};
    Shape480 s = new Square480();
    int|Err480 r = fail480(true);
    int k = r is SubErr480 ? 1 : 0;
    return configure480(retries = 5) + configure480(name = "x") + o.retries + extend480(1, total = 2)
        + e.retries + s.area() + k;
}

type Options481 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended481 record {|
    *Options481;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err481 distinct error;

type SubErr481 distinct Err481;

type Shape481 distinct object {
    function area() returns int;
};

class Square481 {
    *Shape481;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure481(*Options481 opts) returns int => opts.retries;

function extend481(int base, *Extended481 opts) returns int => base + opts.total;

function fail481(boolean b) returns int|Err481 {
    if b {
        return error SubErr481("x");
    }
    return 1;
}

function run481() returns int {
    Options481 o = {};
    Extended481 e = {retries: 4};
    Shape481 s = new Square481();
    int|Err481 r = fail481(true);
    int k = r is SubErr481 ? 1 : 0;
    return configure481(retries = 5) + configure481(name = "x") + o.retries + extend481(1, total = 2)
        + e.retries + s.area() + k;
}

type Options482 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended482 record {|
    *Options482;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err482 distinct error;

type SubErr482 distinct Err482;

type Shape482 distinct object {
    function area() returns int;
};

class Square482 {
    *Shape482;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure482(*Options482 opts) returns int => opts.retries;

function extend482(int base, *Extended482 opts) returns int => base + opts.total;

function fail482(boolean b) returns int|Err482 {
    if b {
        return error SubErr482("x");
    }
    return 1;
}

function run482() returns int {
    Options482 o = {};
    Extended482 e = {retries: 4};
    Shape482 s = new Square482();
    int|Err482 r = fail482(true);
    int k = r is SubErr482 ? 1 : 0;
    return configure482(retries = 5) + configure482(name = "x") + o.retries + extend482(1, total = 2)
        + e.retries + s.area() + k;
}

type Options483 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended483 record {|
    *Options483;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err483 distinct error;

type SubErr483 distinct Err483;

type Shape483 distinct object {
    function area() returns int;
};

class Square483 {
    *Shape483;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure483(*Options483 opts) returns int => opts.retries;

function extend483(int base, *Extended483 opts) returns int => base + opts.total;

function fail483(boolean b) returns int|Err483 {
    if b {
        return error SubErr483("x");
    }
    return 1;
}

function run483() returns int {
    Options483 o = {};
    Extended483 e = {retries: 4};
    Shape483 s = new Square483();
    int|Err483 r = fail483(true);
    int k = r is SubErr483 ? 1 : 0;
    return configure483(retries = 5) + configure483(name = "x") + o.retries + extend483(1, total = 2)
        + e.retries + s.area() + k;
}

type Options484 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended484 record {|
    *Options484;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err484 distinct error;

type SubErr484 distinct Err484;

type Shape484 distinct object {
    function area() returns int;
};

class Square484 {
    *Shape484;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure484(*Options484 opts) returns int => opts.retries;

function extend484(int base, *Extended484 opts) returns int => base + opts.total;

function fail484(boolean b) returns int|Err484 {
    if b {
        return error SubErr484("x");
    }
    return 1;
}

function run484() returns int {
    Options484 o = {};
    Extended484 e = {retries: 4};
    Shape484 s = new Square484();
    int|Err484 r = fail484(true);
    int k = r is SubErr484 ? 1 : 0;
    return configure484(retries = 5) + configure484(name = "x") + o.retries + extend484(1, total = 2)
        + e.retries + s.area() + k;
}

type Options485 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended485 record {|
    *Options485;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err485 distinct error;

type SubErr485 distinct Err485;

type Shape485 distinct object {
    function area() returns int;
};

class Square485 {
    *Shape485;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure485(*Options485 opts) returns int => opts.retries;

function extend485(int base, *Extended485 opts) returns int => base + opts.total;

function fail485(boolean b) returns int|Err485 {
    if b {
        return error SubErr485("x");
    }
    return 1;
}

function run485() returns int {
    Options485 o = {};
    Extended485 e = {retries: 4};
    Shape485 s = new Square485();
    int|Err485 r = fail485(true);
    int k = r is SubErr485 ? 1 : 0;
    return configure485(retries = 5) + configure485(name = "x") + o.retries + extend485(1, total = 2)
        + e.retries + s.area() + k;
}

type Options486 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended486 record {|
    *Options486;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err486 distinct error;

type SubErr486 distinct Err486;

type Shape486 distinct object {
    function area() returns int;
};

class Square486 {
    *Shape486;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure486(*Options486 opts) returns int => opts.retries;

function extend486(int base, *Extended486 opts) returns int => base + opts.total;

function fail486(boolean b) returns int|Err486 {
    if b {
        return error SubErr486("x");
    }
    return 1;
}

function run486() returns int {
    Options486 o = {};
    Extended486 e = {retries: 4};
    Shape486 s = new Square486();
    int|Err486 r = fail486(true);
    int k = r is SubErr486 ? 1 : 0;
    return configure486(retries = 5) + configure486(name = "x") + o.retries + extend486(1, total = 2)
        + e.retries + s.area() + k;
}

type Options487 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended487 record {|
    *Options487;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err487 distinct error;

type SubErr487 distinct Err487;

type Shape487 distinct object {
    function area() returns int;
};

class Square487 {
    *Shape487;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure487(*Options487 opts) returns int => opts.retries;

function extend487(int base, *Extended487 opts) returns int => base + opts.total;

function fail487(boolean b) returns int|Err487 {
    if b {
        return error SubErr487("x");
    }
    return 1;
}

function run487() returns int {
    Options487 o = {};
    Extended487 e = {retries: 4};
    Shape487 s = new Square487();
    int|Err487 r = fail487(true);
    int k = r is SubErr487 ? 1 : 0;
    return configure487(retries = 5) + configure487(name = "x") + o.retries + extend487(1, total = 2)
        + e.retries + s.area() + k;
}

type Options488 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended488 record {|
    *Options488;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err488 distinct error;

type SubErr488 distinct Err488;

type Shape488 distinct object {
    function area() returns int;
};

class Square488 {
    *Shape488;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure488(*Options488 opts) returns int => opts.retries;

function extend488(int base, *Extended488 opts) returns int => base + opts.total;

function fail488(boolean b) returns int|Err488 {
    if b {
        return error SubErr488("x");
    }
    return 1;
}

function run488() returns int {
    Options488 o = {};
    Extended488 e = {retries: 4};
    Shape488 s = new Square488();
    int|Err488 r = fail488(true);
    int k = r is SubErr488 ? 1 : 0;
    return configure488(retries = 5) + configure488(name = "x") + o.retries + extend488(1, total = 2)
        + e.retries + s.area() + k;
}

type Options489 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended489 record {|
    *Options489;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err489 distinct error;

type SubErr489 distinct Err489;

type Shape489 distinct object {
    function area() returns int;
};

class Square489 {
    *Shape489;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure489(*Options489 opts) returns int => opts.retries;

function extend489(int base, *Extended489 opts) returns int => base + opts.total;

function fail489(boolean b) returns int|Err489 {
    if b {
        return error SubErr489("x");
    }
    return 1;
}

function run489() returns int {
    Options489 o = {};
    Extended489 e = {retries: 4};
    Shape489 s = new Square489();
    int|Err489 r = fail489(true);
    int k = r is SubErr489 ? 1 : 0;
    return configure489(retries = 5) + configure489(name = "x") + o.retries + extend489(1, total = 2)
        + e.retries + s.area() + k;
}

type Options490 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended490 record {|
    *Options490;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err490 distinct error;

type SubErr490 distinct Err490;

type Shape490 distinct object {
    function area() returns int;
};

class Square490 {
    *Shape490;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure490(*Options490 opts) returns int => opts.retries;

function extend490(int base, *Extended490 opts) returns int => base + opts.total;

function fail490(boolean b) returns int|Err490 {
    if b {
        return error SubErr490("x");
    }
    return 1;
}

function run490() returns int {
    Options490 o = {};
    Extended490 e = {retries: 4};
    Shape490 s = new Square490();
    int|Err490 r = fail490(true);
    int k = r is SubErr490 ? 1 : 0;
    return configure490(retries = 5) + configure490(name = "x") + o.retries + extend490(1, total = 2)
        + e.retries + s.area() + k;
}

type Options491 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended491 record {|
    *Options491;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err491 distinct error;

type SubErr491 distinct Err491;

type Shape491 distinct object {
    function area() returns int;
};

class Square491 {
    *Shape491;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure491(*Options491 opts) returns int => opts.retries;

function extend491(int base, *Extended491 opts) returns int => base + opts.total;

function fail491(boolean b) returns int|Err491 {
    if b {
        return error SubErr491("x");
    }
    return 1;
}

function run491() returns int {
    Options491 o = {};
    Extended491 e = {retries: 4};
    Shape491 s = new Square491();
    int|Err491 r = fail491(true);
    int k = r is SubErr491 ? 1 : 0;
    return configure491(retries = 5) + configure491(name = "x") + o.retries + extend491(1, total = 2)
        + e.retries + s.area() + k;
}

type Options492 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended492 record {|
    *Options492;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err492 distinct error;

type SubErr492 distinct Err492;

type Shape492 distinct object {
    function area() returns int;
};

class Square492 {
    *Shape492;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure492(*Options492 opts) returns int => opts.retries;

function extend492(int base, *Extended492 opts) returns int => base + opts.total;

function fail492(boolean b) returns int|Err492 {
    if b {
        return error SubErr492("x");
    }
    return 1;
}

function run492() returns int {
    Options492 o = {};
    Extended492 e = {retries: 4};
    Shape492 s = new Square492();
    int|Err492 r = fail492(true);
    int k = r is SubErr492 ? 1 : 0;
    return configure492(retries = 5) + configure492(name = "x") + o.retries + extend492(1, total = 2)
        + e.retries + s.area() + k;
}

type Options493 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended493 record {|
    *Options493;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err493 distinct error;

type SubErr493 distinct Err493;

type Shape493 distinct object {
    function area() returns int;
};

class Square493 {
    *Shape493;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure493(*Options493 opts) returns int => opts.retries;

function extend493(int base, *Extended493 opts) returns int => base + opts.total;

function fail493(boolean b) returns int|Err493 {
    if b {
        return error SubErr493("x");
    }
    return 1;
}

function run493() returns int {
    Options493 o = {};
    Extended493 e = {retries: 4};
    Shape493 s = new Square493();
    int|Err493 r = fail493(true);
    int k = r is SubErr493 ? 1 : 0;
    return configure493(retries = 5) + configure493(name = "x") + o.retries + extend493(1, total = 2)
        + e.retries + s.area() + k;
}

type Options494 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended494 record {|
    *Options494;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err494 distinct error;

type SubErr494 distinct Err494;

type Shape494 distinct object {
    function area() returns int;
};

class Square494 {
    *Shape494;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure494(*Options494 opts) returns int => opts.retries;

function extend494(int base, *Extended494 opts) returns int => base + opts.total;

function fail494(boolean b) returns int|Err494 {
    if b {
        return error SubErr494("x");
    }
    return 1;
}

function run494() returns int {
    Options494 o = {};
    Extended494 e = {retries: 4};
    Shape494 s = new Square494();
    int|Err494 r = fail494(true);
    int k = r is SubErr494 ? 1 : 0;
    return configure494(retries = 5) + configure494(name = "x") + o.retries + extend494(1, total = 2)
        + e.retries + s.area() + k;
}

type Options495 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended495 record {|
    *Options495;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err495 distinct error;

type SubErr495 distinct Err495;

type Shape495 distinct object {
    function area() returns int;
};

class Square495 {
    *Shape495;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure495(*Options495 opts) returns int => opts.retries;

function extend495(int base, *Extended495 opts) returns int => base + opts.total;

function fail495(boolean b) returns int|Err495 {
    if b {
        return error SubErr495("x");
    }
    return 1;
}

function run495() returns int {
    Options495 o = {};
    Extended495 e = {retries: 4};
    Shape495 s = new Square495();
    int|Err495 r = fail495(true);
    int k = r is SubErr495 ? 1 : 0;
    return configure495(retries = 5) + configure495(name = "x") + o.retries + extend495(1, total = 2)
        + e.retries + s.area() + k;
}

type Options496 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended496 record {|
    *Options496;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err496 distinct error;

type SubErr496 distinct Err496;

type Shape496 distinct object {
    function area() returns int;
};

class Square496 {
    *Shape496;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure496(*Options496 opts) returns int => opts.retries;

function extend496(int base, *Extended496 opts) returns int => base + opts.total;

function fail496(boolean b) returns int|Err496 {
    if b {
        return error SubErr496("x");
    }
    return 1;
}

function run496() returns int {
    Options496 o = {};
    Extended496 e = {retries: 4};
    Shape496 s = new Square496();
    int|Err496 r = fail496(true);
    int k = r is SubErr496 ? 1 : 0;
    return configure496(retries = 5) + configure496(name = "x") + o.retries + extend496(1, total = 2)
        + e.retries + s.area() + k;
}

type Options497 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended497 record {|
    *Options497;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err497 distinct error;

type SubErr497 distinct Err497;

type Shape497 distinct object {
    function area() returns int;
};

class Square497 {
    *Shape497;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure497(*Options497 opts) returns int => opts.retries;

function extend497(int base, *Extended497 opts) returns int => base + opts.total;

function fail497(boolean b) returns int|Err497 {
    if b {
        return error SubErr497("x");
    }
    return 1;
}

function run497() returns int {
    Options497 o = {};
    Extended497 e = {retries: 4};
    Shape497 s = new Square497();
    int|Err497 r = fail497(true);
    int k = r is SubErr497 ? 1 : 0;
    return configure497(retries = 5) + configure497(name = "x") + o.retries + extend497(1, total = 2)
        + e.retries + s.area() + k;
}

type Options498 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended498 record {|
    *Options498;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err498 distinct error;

type SubErr498 distinct Err498;

type Shape498 distinct object {
    function area() returns int;
};

class Square498 {
    *Shape498;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure498(*Options498 opts) returns int => opts.retries;

function extend498(int base, *Extended498 opts) returns int => base + opts.total;

function fail498(boolean b) returns int|Err498 {
    if b {
        return error SubErr498("x");
    }
    return 1;
}

function run498() returns int {
    Options498 o = {};
    Extended498 e = {retries: 4};
    Shape498 s = new Square498();
    int|Err498 r = fail498(true);
    int k = r is SubErr498 ? 1 : 0;
    return configure498(retries = 5) + configure498(name = "x") + o.retries + extend498(1, total = 2)
        + e.retries + s.area() + k;
}

type Options499 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended499 record {|
    *Options499;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err499 distinct error;

type SubErr499 distinct Err499;

type Shape499 distinct object {
    function area() returns int;
};

class Square499 {
    *Shape499;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure499(*Options499 opts) returns int => opts.retries;

function extend499(int base, *Extended499 opts) returns int => base + opts.total;

function fail499(boolean b) returns int|Err499 {
    if b {
        return error SubErr499("x");
    }
    return 1;
}

function run499() returns int {
    Options499 o = {};
    Extended499 e = {retries: 4};
    Shape499 s = new Square499();
    int|Err499 r = fail499(true);
    int k = r is SubErr499 ? 1 : 0;
    return configure499(retries = 5) + configure499(name = "x") + o.retries + extend499(1, total = 2)
        + e.retries + s.area() + k;
}

type Options500 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended500 record {|
    *Options500;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err500 distinct error;

type SubErr500 distinct Err500;

type Shape500 distinct object {
    function area() returns int;
};

class Square500 {
    *Shape500;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure500(*Options500 opts) returns int => opts.retries;

function extend500(int base, *Extended500 opts) returns int => base + opts.total;

function fail500(boolean b) returns int|Err500 {
    if b {
        return error SubErr500("x");
    }
    return 1;
}

function run500() returns int {
    Options500 o = {};
    Extended500 e = {retries: 4};
    Shape500 s = new Square500();
    int|Err500 r = fail500(true);
    int k = r is SubErr500 ? 1 : 0;
    return configure500(retries = 5) + configure500(name = "x") + o.retries + extend500(1, total = 2)
        + e.retries + s.area() + k;
}

type Options501 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended501 record {|
    *Options501;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err501 distinct error;

type SubErr501 distinct Err501;

type Shape501 distinct object {
    function area() returns int;
};

class Square501 {
    *Shape501;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure501(*Options501 opts) returns int => opts.retries;

function extend501(int base, *Extended501 opts) returns int => base + opts.total;

function fail501(boolean b) returns int|Err501 {
    if b {
        return error SubErr501("x");
    }
    return 1;
}

function run501() returns int {
    Options501 o = {};
    Extended501 e = {retries: 4};
    Shape501 s = new Square501();
    int|Err501 r = fail501(true);
    int k = r is SubErr501 ? 1 : 0;
    return configure501(retries = 5) + configure501(name = "x") + o.retries + extend501(1, total = 2)
        + e.retries + s.area() + k;
}

type Options502 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended502 record {|
    *Options502;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err502 distinct error;

type SubErr502 distinct Err502;

type Shape502 distinct object {
    function area() returns int;
};

class Square502 {
    *Shape502;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure502(*Options502 opts) returns int => opts.retries;

function extend502(int base, *Extended502 opts) returns int => base + opts.total;

function fail502(boolean b) returns int|Err502 {
    if b {
        return error SubErr502("x");
    }
    return 1;
}

function run502() returns int {
    Options502 o = {};
    Extended502 e = {retries: 4};
    Shape502 s = new Square502();
    int|Err502 r = fail502(true);
    int k = r is SubErr502 ? 1 : 0;
    return configure502(retries = 5) + configure502(name = "x") + o.retries + extend502(1, total = 2)
        + e.retries + s.area() + k;
}

type Options503 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended503 record {|
    *Options503;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err503 distinct error;

type SubErr503 distinct Err503;

type Shape503 distinct object {
    function area() returns int;
};

class Square503 {
    *Shape503;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure503(*Options503 opts) returns int => opts.retries;

function extend503(int base, *Extended503 opts) returns int => base + opts.total;

function fail503(boolean b) returns int|Err503 {
    if b {
        return error SubErr503("x");
    }
    return 1;
}

function run503() returns int {
    Options503 o = {};
    Extended503 e = {retries: 4};
    Shape503 s = new Square503();
    int|Err503 r = fail503(true);
    int k = r is SubErr503 ? 1 : 0;
    return configure503(retries = 5) + configure503(name = "x") + o.retries + extend503(1, total = 2)
        + e.retries + s.area() + k;
}

type Options504 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended504 record {|
    *Options504;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err504 distinct error;

type SubErr504 distinct Err504;

type Shape504 distinct object {
    function area() returns int;
};

class Square504 {
    *Shape504;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure504(*Options504 opts) returns int => opts.retries;

function extend504(int base, *Extended504 opts) returns int => base + opts.total;

function fail504(boolean b) returns int|Err504 {
    if b {
        return error SubErr504("x");
    }
    return 1;
}

function run504() returns int {
    Options504 o = {};
    Extended504 e = {retries: 4};
    Shape504 s = new Square504();
    int|Err504 r = fail504(true);
    int k = r is SubErr504 ? 1 : 0;
    return configure504(retries = 5) + configure504(name = "x") + o.retries + extend504(1, total = 2)
        + e.retries + s.area() + k;
}

type Options505 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended505 record {|
    *Options505;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err505 distinct error;

type SubErr505 distinct Err505;

type Shape505 distinct object {
    function area() returns int;
};

class Square505 {
    *Shape505;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure505(*Options505 opts) returns int => opts.retries;

function extend505(int base, *Extended505 opts) returns int => base + opts.total;

function fail505(boolean b) returns int|Err505 {
    if b {
        return error SubErr505("x");
    }
    return 1;
}

function run505() returns int {
    Options505 o = {};
    Extended505 e = {retries: 4};
    Shape505 s = new Square505();
    int|Err505 r = fail505(true);
    int k = r is SubErr505 ? 1 : 0;
    return configure505(retries = 5) + configure505(name = "x") + o.retries + extend505(1, total = 2)
        + e.retries + s.area() + k;
}

type Options506 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended506 record {|
    *Options506;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err506 distinct error;

type SubErr506 distinct Err506;

type Shape506 distinct object {
    function area() returns int;
};

class Square506 {
    *Shape506;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure506(*Options506 opts) returns int => opts.retries;

function extend506(int base, *Extended506 opts) returns int => base + opts.total;

function fail506(boolean b) returns int|Err506 {
    if b {
        return error SubErr506("x");
    }
    return 1;
}

function run506() returns int {
    Options506 o = {};
    Extended506 e = {retries: 4};
    Shape506 s = new Square506();
    int|Err506 r = fail506(true);
    int k = r is SubErr506 ? 1 : 0;
    return configure506(retries = 5) + configure506(name = "x") + o.retries + extend506(1, total = 2)
        + e.retries + s.area() + k;
}

type Options507 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended507 record {|
    *Options507;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err507 distinct error;

type SubErr507 distinct Err507;

type Shape507 distinct object {
    function area() returns int;
};

class Square507 {
    *Shape507;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure507(*Options507 opts) returns int => opts.retries;

function extend507(int base, *Extended507 opts) returns int => base + opts.total;

function fail507(boolean b) returns int|Err507 {
    if b {
        return error SubErr507("x");
    }
    return 1;
}

function run507() returns int {
    Options507 o = {};
    Extended507 e = {retries: 4};
    Shape507 s = new Square507();
    int|Err507 r = fail507(true);
    int k = r is SubErr507 ? 1 : 0;
    return configure507(retries = 5) + configure507(name = "x") + o.retries + extend507(1, total = 2)
        + e.retries + s.area() + k;
}

type Options508 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended508 record {|
    *Options508;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err508 distinct error;

type SubErr508 distinct Err508;

type Shape508 distinct object {
    function area() returns int;
};

class Square508 {
    *Shape508;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure508(*Options508 opts) returns int => opts.retries;

function extend508(int base, *Extended508 opts) returns int => base + opts.total;

function fail508(boolean b) returns int|Err508 {
    if b {
        return error SubErr508("x");
    }
    return 1;
}

function run508() returns int {
    Options508 o = {};
    Extended508 e = {retries: 4};
    Shape508 s = new Square508();
    int|Err508 r = fail508(true);
    int k = r is SubErr508 ? 1 : 0;
    return configure508(retries = 5) + configure508(name = "x") + o.retries + extend508(1, total = 2)
        + e.retries + s.area() + k;
}

type Options509 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended509 record {|
    *Options509;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err509 distinct error;

type SubErr509 distinct Err509;

type Shape509 distinct object {
    function area() returns int;
};

class Square509 {
    *Shape509;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure509(*Options509 opts) returns int => opts.retries;

function extend509(int base, *Extended509 opts) returns int => base + opts.total;

function fail509(boolean b) returns int|Err509 {
    if b {
        return error SubErr509("x");
    }
    return 1;
}

function run509() returns int {
    Options509 o = {};
    Extended509 e = {retries: 4};
    Shape509 s = new Square509();
    int|Err509 r = fail509(true);
    int k = r is SubErr509 ? 1 : 0;
    return configure509(retries = 5) + configure509(name = "x") + o.retries + extend509(1, total = 2)
        + e.retries + s.area() + k;
}

type Options510 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended510 record {|
    *Options510;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err510 distinct error;

type SubErr510 distinct Err510;

type Shape510 distinct object {
    function area() returns int;
};

class Square510 {
    *Shape510;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure510(*Options510 opts) returns int => opts.retries;

function extend510(int base, *Extended510 opts) returns int => base + opts.total;

function fail510(boolean b) returns int|Err510 {
    if b {
        return error SubErr510("x");
    }
    return 1;
}

function run510() returns int {
    Options510 o = {};
    Extended510 e = {retries: 4};
    Shape510 s = new Square510();
    int|Err510 r = fail510(true);
    int k = r is SubErr510 ? 1 : 0;
    return configure510(retries = 5) + configure510(name = "x") + o.retries + extend510(1, total = 2)
        + e.retries + s.area() + k;
}

type Options511 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended511 record {|
    *Options511;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err511 distinct error;

type SubErr511 distinct Err511;

type Shape511 distinct object {
    function area() returns int;
};

class Square511 {
    *Shape511;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure511(*Options511 opts) returns int => opts.retries;

function extend511(int base, *Extended511 opts) returns int => base + opts.total;

function fail511(boolean b) returns int|Err511 {
    if b {
        return error SubErr511("x");
    }
    return 1;
}

function run511() returns int {
    Options511 o = {};
    Extended511 e = {retries: 4};
    Shape511 s = new Square511();
    int|Err511 r = fail511(true);
    int k = r is SubErr511 ? 1 : 0;
    return configure511(retries = 5) + configure511(name = "x") + o.retries + extend511(1, total = 2)
        + e.retries + s.area() + k;
}

type Options512 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended512 record {|
    *Options512;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err512 distinct error;

type SubErr512 distinct Err512;

type Shape512 distinct object {
    function area() returns int;
};

class Square512 {
    *Shape512;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure512(*Options512 opts) returns int => opts.retries;

function extend512(int base, *Extended512 opts) returns int => base + opts.total;

function fail512(boolean b) returns int|Err512 {
    if b {
        return error SubErr512("x");
    }
    return 1;
}

function run512() returns int {
    Options512 o = {};
    Extended512 e = {retries: 4};
    Shape512 s = new Square512();
    int|Err512 r = fail512(true);
    int k = r is SubErr512 ? 1 : 0;
    return configure512(retries = 5) + configure512(name = "x") + o.retries + extend512(1, total = 2)
        + e.retries + s.area() + k;
}

type Options513 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended513 record {|
    *Options513;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err513 distinct error;

type SubErr513 distinct Err513;

type Shape513 distinct object {
    function area() returns int;
};

class Square513 {
    *Shape513;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure513(*Options513 opts) returns int => opts.retries;

function extend513(int base, *Extended513 opts) returns int => base + opts.total;

function fail513(boolean b) returns int|Err513 {
    if b {
        return error SubErr513("x");
    }
    return 1;
}

function run513() returns int {
    Options513 o = {};
    Extended513 e = {retries: 4};
    Shape513 s = new Square513();
    int|Err513 r = fail513(true);
    int k = r is SubErr513 ? 1 : 0;
    return configure513(retries = 5) + configure513(name = "x") + o.retries + extend513(1, total = 2)
        + e.retries + s.area() + k;
}

type Options514 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended514 record {|
    *Options514;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err514 distinct error;

type SubErr514 distinct Err514;

type Shape514 distinct object {
    function area() returns int;
};

class Square514 {
    *Shape514;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure514(*Options514 opts) returns int => opts.retries;

function extend514(int base, *Extended514 opts) returns int => base + opts.total;

function fail514(boolean b) returns int|Err514 {
    if b {
        return error SubErr514("x");
    }
    return 1;
}

function run514() returns int {
    Options514 o = {};
    Extended514 e = {retries: 4};
    Shape514 s = new Square514();
    int|Err514 r = fail514(true);
    int k = r is SubErr514 ? 1 : 0;
    return configure514(retries = 5) + configure514(name = "x") + o.retries + extend514(1, total = 2)
        + e.retries + s.area() + k;
}

type Options515 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended515 record {|
    *Options515;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err515 distinct error;

type SubErr515 distinct Err515;

type Shape515 distinct object {
    function area() returns int;
};

class Square515 {
    *Shape515;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure515(*Options515 opts) returns int => opts.retries;

function extend515(int base, *Extended515 opts) returns int => base + opts.total;

function fail515(boolean b) returns int|Err515 {
    if b {
        return error SubErr515("x");
    }
    return 1;
}

function run515() returns int {
    Options515 o = {};
    Extended515 e = {retries: 4};
    Shape515 s = new Square515();
    int|Err515 r = fail515(true);
    int k = r is SubErr515 ? 1 : 0;
    return configure515(retries = 5) + configure515(name = "x") + o.retries + extend515(1, total = 2)
        + e.retries + s.area() + k;
}

type Options516 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended516 record {|
    *Options516;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err516 distinct error;

type SubErr516 distinct Err516;

type Shape516 distinct object {
    function area() returns int;
};

class Square516 {
    *Shape516;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure516(*Options516 opts) returns int => opts.retries;

function extend516(int base, *Extended516 opts) returns int => base + opts.total;

function fail516(boolean b) returns int|Err516 {
    if b {
        return error SubErr516("x");
    }
    return 1;
}

function run516() returns int {
    Options516 o = {};
    Extended516 e = {retries: 4};
    Shape516 s = new Square516();
    int|Err516 r = fail516(true);
    int k = r is SubErr516 ? 1 : 0;
    return configure516(retries = 5) + configure516(name = "x") + o.retries + extend516(1, total = 2)
        + e.retries + s.area() + k;
}

type Options517 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended517 record {|
    *Options517;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err517 distinct error;

type SubErr517 distinct Err517;

type Shape517 distinct object {
    function area() returns int;
};

class Square517 {
    *Shape517;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure517(*Options517 opts) returns int => opts.retries;

function extend517(int base, *Extended517 opts) returns int => base + opts.total;

function fail517(boolean b) returns int|Err517 {
    if b {
        return error SubErr517("x");
    }
    return 1;
}

function run517() returns int {
    Options517 o = {};
    Extended517 e = {retries: 4};
    Shape517 s = new Square517();
    int|Err517 r = fail517(true);
    int k = r is SubErr517 ? 1 : 0;
    return configure517(retries = 5) + configure517(name = "x") + o.retries + extend517(1, total = 2)
        + e.retries + s.area() + k;
}

type Options518 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended518 record {|
    *Options518;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err518 distinct error;

type SubErr518 distinct Err518;

type Shape518 distinct object {
    function area() returns int;
};

class Square518 {
    *Shape518;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure518(*Options518 opts) returns int => opts.retries;

function extend518(int base, *Extended518 opts) returns int => base + opts.total;

function fail518(boolean b) returns int|Err518 {
    if b {
        return error SubErr518("x");
    }
    return 1;
}

function run518() returns int {
    Options518 o = {};
    Extended518 e = {retries: 4};
    Shape518 s = new Square518();
    int|Err518 r = fail518(true);
    int k = r is SubErr518 ? 1 : 0;
    return configure518(retries = 5) + configure518(name = "x") + o.retries + extend518(1, total = 2)
        + e.retries + s.area() + k;
}

type Options519 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended519 record {|
    *Options519;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err519 distinct error;

type SubErr519 distinct Err519;

type Shape519 distinct object {
    function area() returns int;
};

class Square519 {
    *Shape519;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure519(*Options519 opts) returns int => opts.retries;

function extend519(int base, *Extended519 opts) returns int => base + opts.total;

function fail519(boolean b) returns int|Err519 {
    if b {
        return error SubErr519("x");
    }
    return 1;
}

function run519() returns int {
    Options519 o = {};
    Extended519 e = {retries: 4};
    Shape519 s = new Square519();
    int|Err519 r = fail519(true);
    int k = r is SubErr519 ? 1 : 0;
    return configure519(retries = 5) + configure519(name = "x") + o.retries + extend519(1, total = 2)
        + e.retries + s.area() + k;
}

type Options520 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended520 record {|
    *Options520;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err520 distinct error;

type SubErr520 distinct Err520;

type Shape520 distinct object {
    function area() returns int;
};

class Square520 {
    *Shape520;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure520(*Options520 opts) returns int => opts.retries;

function extend520(int base, *Extended520 opts) returns int => base + opts.total;

function fail520(boolean b) returns int|Err520 {
    if b {
        return error SubErr520("x");
    }
    return 1;
}

function run520() returns int {
    Options520 o = {};
    Extended520 e = {retries: 4};
    Shape520 s = new Square520();
    int|Err520 r = fail520(true);
    int k = r is SubErr520 ? 1 : 0;
    return configure520(retries = 5) + configure520(name = "x") + o.retries + extend520(1, total = 2)
        + e.retries + s.area() + k;
}

type Options521 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended521 record {|
    *Options521;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err521 distinct error;

type SubErr521 distinct Err521;

type Shape521 distinct object {
    function area() returns int;
};

class Square521 {
    *Shape521;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure521(*Options521 opts) returns int => opts.retries;

function extend521(int base, *Extended521 opts) returns int => base + opts.total;

function fail521(boolean b) returns int|Err521 {
    if b {
        return error SubErr521("x");
    }
    return 1;
}

function run521() returns int {
    Options521 o = {};
    Extended521 e = {retries: 4};
    Shape521 s = new Square521();
    int|Err521 r = fail521(true);
    int k = r is SubErr521 ? 1 : 0;
    return configure521(retries = 5) + configure521(name = "x") + o.retries + extend521(1, total = 2)
        + e.retries + s.area() + k;
}

type Options522 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended522 record {|
    *Options522;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err522 distinct error;

type SubErr522 distinct Err522;

type Shape522 distinct object {
    function area() returns int;
};

class Square522 {
    *Shape522;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure522(*Options522 opts) returns int => opts.retries;

function extend522(int base, *Extended522 opts) returns int => base + opts.total;

function fail522(boolean b) returns int|Err522 {
    if b {
        return error SubErr522("x");
    }
    return 1;
}

function run522() returns int {
    Options522 o = {};
    Extended522 e = {retries: 4};
    Shape522 s = new Square522();
    int|Err522 r = fail522(true);
    int k = r is SubErr522 ? 1 : 0;
    return configure522(retries = 5) + configure522(name = "x") + o.retries + extend522(1, total = 2)
        + e.retries + s.area() + k;
}

type Options523 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended523 record {|
    *Options523;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err523 distinct error;

type SubErr523 distinct Err523;

type Shape523 distinct object {
    function area() returns int;
};

class Square523 {
    *Shape523;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure523(*Options523 opts) returns int => opts.retries;

function extend523(int base, *Extended523 opts) returns int => base + opts.total;

function fail523(boolean b) returns int|Err523 {
    if b {
        return error SubErr523("x");
    }
    return 1;
}

function run523() returns int {
    Options523 o = {};
    Extended523 e = {retries: 4};
    Shape523 s = new Square523();
    int|Err523 r = fail523(true);
    int k = r is SubErr523 ? 1 : 0;
    return configure523(retries = 5) + configure523(name = "x") + o.retries + extend523(1, total = 2)
        + e.retries + s.area() + k;
}

type Options524 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended524 record {|
    *Options524;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err524 distinct error;

type SubErr524 distinct Err524;

type Shape524 distinct object {
    function area() returns int;
};

class Square524 {
    *Shape524;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure524(*Options524 opts) returns int => opts.retries;

function extend524(int base, *Extended524 opts) returns int => base + opts.total;

function fail524(boolean b) returns int|Err524 {
    if b {
        return error SubErr524("x");
    }
    return 1;
}

function run524() returns int {
    Options524 o = {};
    Extended524 e = {retries: 4};
    Shape524 s = new Square524();
    int|Err524 r = fail524(true);
    int k = r is SubErr524 ? 1 : 0;
    return configure524(retries = 5) + configure524(name = "x") + o.retries + extend524(1, total = 2)
        + e.retries + s.area() + k;
}

type Options525 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended525 record {|
    *Options525;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err525 distinct error;

type SubErr525 distinct Err525;

type Shape525 distinct object {
    function area() returns int;
};

class Square525 {
    *Shape525;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure525(*Options525 opts) returns int => opts.retries;

function extend525(int base, *Extended525 opts) returns int => base + opts.total;

function fail525(boolean b) returns int|Err525 {
    if b {
        return error SubErr525("x");
    }
    return 1;
}

function run525() returns int {
    Options525 o = {};
    Extended525 e = {retries: 4};
    Shape525 s = new Square525();
    int|Err525 r = fail525(true);
    int k = r is SubErr525 ? 1 : 0;
    return configure525(retries = 5) + configure525(name = "x") + o.retries + extend525(1, total = 2)
        + e.retries + s.area() + k;
}

type Options526 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended526 record {|
    *Options526;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err526 distinct error;

type SubErr526 distinct Err526;

type Shape526 distinct object {
    function area() returns int;
};

class Square526 {
    *Shape526;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure526(*Options526 opts) returns int => opts.retries;

function extend526(int base, *Extended526 opts) returns int => base + opts.total;

function fail526(boolean b) returns int|Err526 {
    if b {
        return error SubErr526("x");
    }
    return 1;
}

function run526() returns int {
    Options526 o = {};
    Extended526 e = {retries: 4};
    Shape526 s = new Square526();
    int|Err526 r = fail526(true);
    int k = r is SubErr526 ? 1 : 0;
    return configure526(retries = 5) + configure526(name = "x") + o.retries + extend526(1, total = 2)
        + e.retries + s.area() + k;
}

type Options527 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended527 record {|
    *Options527;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err527 distinct error;

type SubErr527 distinct Err527;

type Shape527 distinct object {
    function area() returns int;
};

class Square527 {
    *Shape527;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure527(*Options527 opts) returns int => opts.retries;

function extend527(int base, *Extended527 opts) returns int => base + opts.total;

function fail527(boolean b) returns int|Err527 {
    if b {
        return error SubErr527("x");
    }
    return 1;
}

function run527() returns int {
    Options527 o = {};
    Extended527 e = {retries: 4};
    Shape527 s = new Square527();
    int|Err527 r = fail527(true);
    int k = r is SubErr527 ? 1 : 0;
    return configure527(retries = 5) + configure527(name = "x") + o.retries + extend527(1, total = 2)
        + e.retries + s.area() + k;
}

type Options528 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended528 record {|
    *Options528;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err528 distinct error;

type SubErr528 distinct Err528;

type Shape528 distinct object {
    function area() returns int;
};

class Square528 {
    *Shape528;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure528(*Options528 opts) returns int => opts.retries;

function extend528(int base, *Extended528 opts) returns int => base + opts.total;

function fail528(boolean b) returns int|Err528 {
    if b {
        return error SubErr528("x");
    }
    return 1;
}

function run528() returns int {
    Options528 o = {};
    Extended528 e = {retries: 4};
    Shape528 s = new Square528();
    int|Err528 r = fail528(true);
    int k = r is SubErr528 ? 1 : 0;
    return configure528(retries = 5) + configure528(name = "x") + o.retries + extend528(1, total = 2)
        + e.retries + s.area() + k;
}

type Options529 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended529 record {|
    *Options529;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err529 distinct error;

type SubErr529 distinct Err529;

type Shape529 distinct object {
    function area() returns int;
};

class Square529 {
    *Shape529;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure529(*Options529 opts) returns int => opts.retries;

function extend529(int base, *Extended529 opts) returns int => base + opts.total;

function fail529(boolean b) returns int|Err529 {
    if b {
        return error SubErr529("x");
    }
    return 1;
}

function run529() returns int {
    Options529 o = {};
    Extended529 e = {retries: 4};
    Shape529 s = new Square529();
    int|Err529 r = fail529(true);
    int k = r is SubErr529 ? 1 : 0;
    return configure529(retries = 5) + configure529(name = "x") + o.retries + extend529(1, total = 2)
        + e.retries + s.area() + k;
}

type Options530 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended530 record {|
    *Options530;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err530 distinct error;

type SubErr530 distinct Err530;

type Shape530 distinct object {
    function area() returns int;
};

class Square530 {
    *Shape530;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure530(*Options530 opts) returns int => opts.retries;

function extend530(int base, *Extended530 opts) returns int => base + opts.total;

function fail530(boolean b) returns int|Err530 {
    if b {
        return error SubErr530("x");
    }
    return 1;
}

function run530() returns int {
    Options530 o = {};
    Extended530 e = {retries: 4};
    Shape530 s = new Square530();
    int|Err530 r = fail530(true);
    int k = r is SubErr530 ? 1 : 0;
    return configure530(retries = 5) + configure530(name = "x") + o.retries + extend530(1, total = 2)
        + e.retries + s.area() + k;
}

type Options531 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended531 record {|
    *Options531;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err531 distinct error;

type SubErr531 distinct Err531;

type Shape531 distinct object {
    function area() returns int;
};

class Square531 {
    *Shape531;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure531(*Options531 opts) returns int => opts.retries;

function extend531(int base, *Extended531 opts) returns int => base + opts.total;

function fail531(boolean b) returns int|Err531 {
    if b {
        return error SubErr531("x");
    }
    return 1;
}

function run531() returns int {
    Options531 o = {};
    Extended531 e = {retries: 4};
    Shape531 s = new Square531();
    int|Err531 r = fail531(true);
    int k = r is SubErr531 ? 1 : 0;
    return configure531(retries = 5) + configure531(name = "x") + o.retries + extend531(1, total = 2)
        + e.retries + s.area() + k;
}

type Options532 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended532 record {|
    *Options532;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err532 distinct error;

type SubErr532 distinct Err532;

type Shape532 distinct object {
    function area() returns int;
};

class Square532 {
    *Shape532;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure532(*Options532 opts) returns int => opts.retries;

function extend532(int base, *Extended532 opts) returns int => base + opts.total;

function fail532(boolean b) returns int|Err532 {
    if b {
        return error SubErr532("x");
    }
    return 1;
}

function run532() returns int {
    Options532 o = {};
    Extended532 e = {retries: 4};
    Shape532 s = new Square532();
    int|Err532 r = fail532(true);
    int k = r is SubErr532 ? 1 : 0;
    return configure532(retries = 5) + configure532(name = "x") + o.retries + extend532(1, total = 2)
        + e.retries + s.area() + k;
}

type Options533 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended533 record {|
    *Options533;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err533 distinct error;

type SubErr533 distinct Err533;

type Shape533 distinct object {
    function area() returns int;
};

class Square533 {
    *Shape533;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure533(*Options533 opts) returns int => opts.retries;

function extend533(int base, *Extended533 opts) returns int => base + opts.total;

function fail533(boolean b) returns int|Err533 {
    if b {
        return error SubErr533("x");
    }
    return 1;
}

function run533() returns int {
    Options533 o = {};
    Extended533 e = {retries: 4};
    Shape533 s = new Square533();
    int|Err533 r = fail533(true);
    int k = r is SubErr533 ? 1 : 0;
    return configure533(retries = 5) + configure533(name = "x") + o.retries + extend533(1, total = 2)
        + e.retries + s.area() + k;
}

type Options534 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended534 record {|
    *Options534;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err534 distinct error;

type SubErr534 distinct Err534;

type Shape534 distinct object {
    function area() returns int;
};

class Square534 {
    *Shape534;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure534(*Options534 opts) returns int => opts.retries;

function extend534(int base, *Extended534 opts) returns int => base + opts.total;

function fail534(boolean b) returns int|Err534 {
    if b {
        return error SubErr534("x");
    }
    return 1;
}

function run534() returns int {
    Options534 o = {};
    Extended534 e = {retries: 4};
    Shape534 s = new Square534();
    int|Err534 r = fail534(true);
    int k = r is SubErr534 ? 1 : 0;
    return configure534(retries = 5) + configure534(name = "x") + o.retries + extend534(1, total = 2)
        + e.retries + s.area() + k;
}

type Options535 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended535 record {|
    *Options535;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err535 distinct error;

type SubErr535 distinct Err535;

type Shape535 distinct object {
    function area() returns int;
};

class Square535 {
    *Shape535;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure535(*Options535 opts) returns int => opts.retries;

function extend535(int base, *Extended535 opts) returns int => base + opts.total;

function fail535(boolean b) returns int|Err535 {
    if b {
        return error SubErr535("x");
    }
    return 1;
}

function run535() returns int {
    Options535 o = {};
    Extended535 e = {retries: 4};
    Shape535 s = new Square535();
    int|Err535 r = fail535(true);
    int k = r is SubErr535 ? 1 : 0;
    return configure535(retries = 5) + configure535(name = "x") + o.retries + extend535(1, total = 2)
        + e.retries + s.area() + k;
}

type Options536 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended536 record {|
    *Options536;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err536 distinct error;

type SubErr536 distinct Err536;

type Shape536 distinct object {
    function area() returns int;
};

class Square536 {
    *Shape536;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure536(*Options536 opts) returns int => opts.retries;

function extend536(int base, *Extended536 opts) returns int => base + opts.total;

function fail536(boolean b) returns int|Err536 {
    if b {
        return error SubErr536("x");
    }
    return 1;
}

function run536() returns int {
    Options536 o = {};
    Extended536 e = {retries: 4};
    Shape536 s = new Square536();
    int|Err536 r = fail536(true);
    int k = r is SubErr536 ? 1 : 0;
    return configure536(retries = 5) + configure536(name = "x") + o.retries + extend536(1, total = 2)
        + e.retries + s.area() + k;
}

type Options537 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended537 record {|
    *Options537;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err537 distinct error;

type SubErr537 distinct Err537;

type Shape537 distinct object {
    function area() returns int;
};

class Square537 {
    *Shape537;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure537(*Options537 opts) returns int => opts.retries;

function extend537(int base, *Extended537 opts) returns int => base + opts.total;

function fail537(boolean b) returns int|Err537 {
    if b {
        return error SubErr537("x");
    }
    return 1;
}

function run537() returns int {
    Options537 o = {};
    Extended537 e = {retries: 4};
    Shape537 s = new Square537();
    int|Err537 r = fail537(true);
    int k = r is SubErr537 ? 1 : 0;
    return configure537(retries = 5) + configure537(name = "x") + o.retries + extend537(1, total = 2)
        + e.retries + s.area() + k;
}

type Options538 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended538 record {|
    *Options538;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err538 distinct error;

type SubErr538 distinct Err538;

type Shape538 distinct object {
    function area() returns int;
};

class Square538 {
    *Shape538;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure538(*Options538 opts) returns int => opts.retries;

function extend538(int base, *Extended538 opts) returns int => base + opts.total;

function fail538(boolean b) returns int|Err538 {
    if b {
        return error SubErr538("x");
    }
    return 1;
}

function run538() returns int {
    Options538 o = {};
    Extended538 e = {retries: 4};
    Shape538 s = new Square538();
    int|Err538 r = fail538(true);
    int k = r is SubErr538 ? 1 : 0;
    return configure538(retries = 5) + configure538(name = "x") + o.retries + extend538(1, total = 2)
        + e.retries + s.area() + k;
}

type Options539 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended539 record {|
    *Options539;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err539 distinct error;

type SubErr539 distinct Err539;

type Shape539 distinct object {
    function area() returns int;
};

class Square539 {
    *Shape539;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure539(*Options539 opts) returns int => opts.retries;

function extend539(int base, *Extended539 opts) returns int => base + opts.total;

function fail539(boolean b) returns int|Err539 {
    if b {
        return error SubErr539("x");
    }
    return 1;
}

function run539() returns int {
    Options539 o = {};
    Extended539 e = {retries: 4};
    Shape539 s = new Square539();
    int|Err539 r = fail539(true);
    int k = r is SubErr539 ? 1 : 0;
    return configure539(retries = 5) + configure539(name = "x") + o.retries + extend539(1, total = 2)
        + e.retries + s.area() + k;
}

type Options540 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended540 record {|
    *Options540;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err540 distinct error;

type SubErr540 distinct Err540;

type Shape540 distinct object {
    function area() returns int;
};

class Square540 {
    *Shape540;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure540(*Options540 opts) returns int => opts.retries;

function extend540(int base, *Extended540 opts) returns int => base + opts.total;

function fail540(boolean b) returns int|Err540 {
    if b {
        return error SubErr540("x");
    }
    return 1;
}

function run540() returns int {
    Options540 o = {};
    Extended540 e = {retries: 4};
    Shape540 s = new Square540();
    int|Err540 r = fail540(true);
    int k = r is SubErr540 ? 1 : 0;
    return configure540(retries = 5) + configure540(name = "x") + o.retries + extend540(1, total = 2)
        + e.retries + s.area() + k;
}

type Options541 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended541 record {|
    *Options541;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err541 distinct error;

type SubErr541 distinct Err541;

type Shape541 distinct object {
    function area() returns int;
};

class Square541 {
    *Shape541;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure541(*Options541 opts) returns int => opts.retries;

function extend541(int base, *Extended541 opts) returns int => base + opts.total;

function fail541(boolean b) returns int|Err541 {
    if b {
        return error SubErr541("x");
    }
    return 1;
}

function run541() returns int {
    Options541 o = {};
    Extended541 e = {retries: 4};
    Shape541 s = new Square541();
    int|Err541 r = fail541(true);
    int k = r is SubErr541 ? 1 : 0;
    return configure541(retries = 5) + configure541(name = "x") + o.retries + extend541(1, total = 2)
        + e.retries + s.area() + k;
}

type Options542 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended542 record {|
    *Options542;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err542 distinct error;

type SubErr542 distinct Err542;

type Shape542 distinct object {
    function area() returns int;
};

class Square542 {
    *Shape542;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure542(*Options542 opts) returns int => opts.retries;

function extend542(int base, *Extended542 opts) returns int => base + opts.total;

function fail542(boolean b) returns int|Err542 {
    if b {
        return error SubErr542("x");
    }
    return 1;
}

function run542() returns int {
    Options542 o = {};
    Extended542 e = {retries: 4};
    Shape542 s = new Square542();
    int|Err542 r = fail542(true);
    int k = r is SubErr542 ? 1 : 0;
    return configure542(retries = 5) + configure542(name = "x") + o.retries + extend542(1, total = 2)
        + e.retries + s.area() + k;
}

type Options543 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended543 record {|
    *Options543;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err543 distinct error;

type SubErr543 distinct Err543;

type Shape543 distinct object {
    function area() returns int;
};

class Square543 {
    *Shape543;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure543(*Options543 opts) returns int => opts.retries;

function extend543(int base, *Extended543 opts) returns int => base + opts.total;

function fail543(boolean b) returns int|Err543 {
    if b {
        return error SubErr543("x");
    }
    return 1;
}

function run543() returns int {
    Options543 o = {};
    Extended543 e = {retries: 4};
    Shape543 s = new Square543();
    int|Err543 r = fail543(true);
    int k = r is SubErr543 ? 1 : 0;
    return configure543(retries = 5) + configure543(name = "x") + o.retries + extend543(1, total = 2)
        + e.retries + s.area() + k;
}

type Options544 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended544 record {|
    *Options544;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err544 distinct error;

type SubErr544 distinct Err544;

type Shape544 distinct object {
    function area() returns int;
};

class Square544 {
    *Shape544;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure544(*Options544 opts) returns int => opts.retries;

function extend544(int base, *Extended544 opts) returns int => base + opts.total;

function fail544(boolean b) returns int|Err544 {
    if b {
        return error SubErr544("x");
    }
    return 1;
}

function run544() returns int {
    Options544 o = {};
    Extended544 e = {retries: 4};
    Shape544 s = new Square544();
    int|Err544 r = fail544(true);
    int k = r is SubErr544 ? 1 : 0;
    return configure544(retries = 5) + configure544(name = "x") + o.retries + extend544(1, total = 2)
        + e.retries + s.area() + k;
}

type Options545 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended545 record {|
    *Options545;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err545 distinct error;

type SubErr545 distinct Err545;

type Shape545 distinct object {
    function area() returns int;
};

class Square545 {
    *Shape545;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure545(*Options545 opts) returns int => opts.retries;

function extend545(int base, *Extended545 opts) returns int => base + opts.total;

function fail545(boolean b) returns int|Err545 {
    if b {
        return error SubErr545("x");
    }
    return 1;
}

function run545() returns int {
    Options545 o = {};
    Extended545 e = {retries: 4};
    Shape545 s = new Square545();
    int|Err545 r = fail545(true);
    int k = r is SubErr545 ? 1 : 0;
    return configure545(retries = 5) + configure545(name = "x") + o.retries + extend545(1, total = 2)
        + e.retries + s.area() + k;
}

type Options546 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended546 record {|
    *Options546;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err546 distinct error;

type SubErr546 distinct Err546;

type Shape546 distinct object {
    function area() returns int;
};

class Square546 {
    *Shape546;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure546(*Options546 opts) returns int => opts.retries;

function extend546(int base, *Extended546 opts) returns int => base + opts.total;

function fail546(boolean b) returns int|Err546 {
    if b {
        return error SubErr546("x");
    }
    return 1;
}

function run546() returns int {
    Options546 o = {};
    Extended546 e = {retries: 4};
    Shape546 s = new Square546();
    int|Err546 r = fail546(true);
    int k = r is SubErr546 ? 1 : 0;
    return configure546(retries = 5) + configure546(name = "x") + o.retries + extend546(1, total = 2)
        + e.retries + s.area() + k;
}

type Options547 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended547 record {|
    *Options547;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err547 distinct error;

type SubErr547 distinct Err547;

type Shape547 distinct object {
    function area() returns int;
};

class Square547 {
    *Shape547;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure547(*Options547 opts) returns int => opts.retries;

function extend547(int base, *Extended547 opts) returns int => base + opts.total;

function fail547(boolean b) returns int|Err547 {
    if b {
        return error SubErr547("x");
    }
    return 1;
}

function run547() returns int {
    Options547 o = {};
    Extended547 e = {retries: 4};
    Shape547 s = new Square547();
    int|Err547 r = fail547(true);
    int k = r is SubErr547 ? 1 : 0;
    return configure547(retries = 5) + configure547(name = "x") + o.retries + extend547(1, total = 2)
        + e.retries + s.area() + k;
}

type Options548 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended548 record {|
    *Options548;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err548 distinct error;

type SubErr548 distinct Err548;

type Shape548 distinct object {
    function area() returns int;
};

class Square548 {
    *Shape548;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure548(*Options548 opts) returns int => opts.retries;

function extend548(int base, *Extended548 opts) returns int => base + opts.total;

function fail548(boolean b) returns int|Err548 {
    if b {
        return error SubErr548("x");
    }
    return 1;
}

function run548() returns int {
    Options548 o = {};
    Extended548 e = {retries: 4};
    Shape548 s = new Square548();
    int|Err548 r = fail548(true);
    int k = r is SubErr548 ? 1 : 0;
    return configure548(retries = 5) + configure548(name = "x") + o.retries + extend548(1, total = 2)
        + e.retries + s.area() + k;
}

type Options549 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended549 record {|
    *Options549;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err549 distinct error;

type SubErr549 distinct Err549;

type Shape549 distinct object {
    function area() returns int;
};

class Square549 {
    *Shape549;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure549(*Options549 opts) returns int => opts.retries;

function extend549(int base, *Extended549 opts) returns int => base + opts.total;

function fail549(boolean b) returns int|Err549 {
    if b {
        return error SubErr549("x");
    }
    return 1;
}

function run549() returns int {
    Options549 o = {};
    Extended549 e = {retries: 4};
    Shape549 s = new Square549();
    int|Err549 r = fail549(true);
    int k = r is SubErr549 ? 1 : 0;
    return configure549(retries = 5) + configure549(name = "x") + o.retries + extend549(1, total = 2)
        + e.retries + s.area() + k;
}

type Options550 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended550 record {|
    *Options550;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err550 distinct error;

type SubErr550 distinct Err550;

type Shape550 distinct object {
    function area() returns int;
};

class Square550 {
    *Shape550;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure550(*Options550 opts) returns int => opts.retries;

function extend550(int base, *Extended550 opts) returns int => base + opts.total;

function fail550(boolean b) returns int|Err550 {
    if b {
        return error SubErr550("x");
    }
    return 1;
}

function run550() returns int {
    Options550 o = {};
    Extended550 e = {retries: 4};
    Shape550 s = new Square550();
    int|Err550 r = fail550(true);
    int k = r is SubErr550 ? 1 : 0;
    return configure550(retries = 5) + configure550(name = "x") + o.retries + extend550(1, total = 2)
        + e.retries + s.area() + k;
}

type Options551 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended551 record {|
    *Options551;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err551 distinct error;

type SubErr551 distinct Err551;

type Shape551 distinct object {
    function area() returns int;
};

class Square551 {
    *Shape551;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure551(*Options551 opts) returns int => opts.retries;

function extend551(int base, *Extended551 opts) returns int => base + opts.total;

function fail551(boolean b) returns int|Err551 {
    if b {
        return error SubErr551("x");
    }
    return 1;
}

function run551() returns int {
    Options551 o = {};
    Extended551 e = {retries: 4};
    Shape551 s = new Square551();
    int|Err551 r = fail551(true);
    int k = r is SubErr551 ? 1 : 0;
    return configure551(retries = 5) + configure551(name = "x") + o.retries + extend551(1, total = 2)
        + e.retries + s.area() + k;
}

type Options552 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended552 record {|
    *Options552;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err552 distinct error;

type SubErr552 distinct Err552;

type Shape552 distinct object {
    function area() returns int;
};

class Square552 {
    *Shape552;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure552(*Options552 opts) returns int => opts.retries;

function extend552(int base, *Extended552 opts) returns int => base + opts.total;

function fail552(boolean b) returns int|Err552 {
    if b {
        return error SubErr552("x");
    }
    return 1;
}

function run552() returns int {
    Options552 o = {};
    Extended552 e = {retries: 4};
    Shape552 s = new Square552();
    int|Err552 r = fail552(true);
    int k = r is SubErr552 ? 1 : 0;
    return configure552(retries = 5) + configure552(name = "x") + o.retries + extend552(1, total = 2)
        + e.retries + s.area() + k;
}

type Options553 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended553 record {|
    *Options553;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err553 distinct error;

type SubErr553 distinct Err553;

type Shape553 distinct object {
    function area() returns int;
};

class Square553 {
    *Shape553;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure553(*Options553 opts) returns int => opts.retries;

function extend553(int base, *Extended553 opts) returns int => base + opts.total;

function fail553(boolean b) returns int|Err553 {
    if b {
        return error SubErr553("x");
    }
    return 1;
}

function run553() returns int {
    Options553 o = {};
    Extended553 e = {retries: 4};
    Shape553 s = new Square553();
    int|Err553 r = fail553(true);
    int k = r is SubErr553 ? 1 : 0;
    return configure553(retries = 5) + configure553(name = "x") + o.retries + extend553(1, total = 2)
        + e.retries + s.area() + k;
}

type Options554 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended554 record {|
    *Options554;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err554 distinct error;

type SubErr554 distinct Err554;

type Shape554 distinct object {
    function area() returns int;
};

class Square554 {
    *Shape554;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure554(*Options554 opts) returns int => opts.retries;

function extend554(int base, *Extended554 opts) returns int => base + opts.total;

function fail554(boolean b) returns int|Err554 {
    if b {
        return error SubErr554("x");
    }
    return 1;
}

function run554() returns int {
    Options554 o = {};
    Extended554 e = {retries: 4};
    Shape554 s = new Square554();
    int|Err554 r = fail554(true);
    int k = r is SubErr554 ? 1 : 0;
    return configure554(retries = 5) + configure554(name = "x") + o.retries + extend554(1, total = 2)
        + e.retries + s.area() + k;
}

type Options555 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended555 record {|
    *Options555;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err555 distinct error;

type SubErr555 distinct Err555;

type Shape555 distinct object {
    function area() returns int;
};

class Square555 {
    *Shape555;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure555(*Options555 opts) returns int => opts.retries;

function extend555(int base, *Extended555 opts) returns int => base + opts.total;

function fail555(boolean b) returns int|Err555 {
    if b {
        return error SubErr555("x");
    }
    return 1;
}

function run555() returns int {
    Options555 o = {};
    Extended555 e = {retries: 4};
    Shape555 s = new Square555();
    int|Err555 r = fail555(true);
    int k = r is SubErr555 ? 1 : 0;
    return configure555(retries = 5) + configure555(name = "x") + o.retries + extend555(1, total = 2)
        + e.retries + s.area() + k;
}

type Options556 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended556 record {|
    *Options556;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err556 distinct error;

type SubErr556 distinct Err556;

type Shape556 distinct object {
    function area() returns int;
};

class Square556 {
    *Shape556;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure556(*Options556 opts) returns int => opts.retries;

function extend556(int base, *Extended556 opts) returns int => base + opts.total;

function fail556(boolean b) returns int|Err556 {
    if b {
        return error SubErr556("x");
    }
    return 1;
}

function run556() returns int {
    Options556 o = {};
    Extended556 e = {retries: 4};
    Shape556 s = new Square556();
    int|Err556 r = fail556(true);
    int k = r is SubErr556 ? 1 : 0;
    return configure556(retries = 5) + configure556(name = "x") + o.retries + extend556(1, total = 2)
        + e.retries + s.area() + k;
}

type Options557 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended557 record {|
    *Options557;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err557 distinct error;

type SubErr557 distinct Err557;

type Shape557 distinct object {
    function area() returns int;
};

class Square557 {
    *Shape557;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure557(*Options557 opts) returns int => opts.retries;

function extend557(int base, *Extended557 opts) returns int => base + opts.total;

function fail557(boolean b) returns int|Err557 {
    if b {
        return error SubErr557("x");
    }
    return 1;
}

function run557() returns int {
    Options557 o = {};
    Extended557 e = {retries: 4};
    Shape557 s = new Square557();
    int|Err557 r = fail557(true);
    int k = r is SubErr557 ? 1 : 0;
    return configure557(retries = 5) + configure557(name = "x") + o.retries + extend557(1, total = 2)
        + e.retries + s.area() + k;
}

type Options558 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended558 record {|
    *Options558;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err558 distinct error;

type SubErr558 distinct Err558;

type Shape558 distinct object {
    function area() returns int;
};

class Square558 {
    *Shape558;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure558(*Options558 opts) returns int => opts.retries;

function extend558(int base, *Extended558 opts) returns int => base + opts.total;

function fail558(boolean b) returns int|Err558 {
    if b {
        return error SubErr558("x");
    }
    return 1;
}

function run558() returns int {
    Options558 o = {};
    Extended558 e = {retries: 4};
    Shape558 s = new Square558();
    int|Err558 r = fail558(true);
    int k = r is SubErr558 ? 1 : 0;
    return configure558(retries = 5) + configure558(name = "x") + o.retries + extend558(1, total = 2)
        + e.retries + s.area() + k;
}

type Options559 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended559 record {|
    *Options559;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err559 distinct error;

type SubErr559 distinct Err559;

type Shape559 distinct object {
    function area() returns int;
};

class Square559 {
    *Shape559;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure559(*Options559 opts) returns int => opts.retries;

function extend559(int base, *Extended559 opts) returns int => base + opts.total;

function fail559(boolean b) returns int|Err559 {
    if b {
        return error SubErr559("x");
    }
    return 1;
}

function run559() returns int {
    Options559 o = {};
    Extended559 e = {retries: 4};
    Shape559 s = new Square559();
    int|Err559 r = fail559(true);
    int k = r is SubErr559 ? 1 : 0;
    return configure559(retries = 5) + configure559(name = "x") + o.retries + extend559(1, total = 2)
        + e.retries + s.area() + k;
}

type Options560 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended560 record {|
    *Options560;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err560 distinct error;

type SubErr560 distinct Err560;

type Shape560 distinct object {
    function area() returns int;
};

class Square560 {
    *Shape560;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure560(*Options560 opts) returns int => opts.retries;

function extend560(int base, *Extended560 opts) returns int => base + opts.total;

function fail560(boolean b) returns int|Err560 {
    if b {
        return error SubErr560("x");
    }
    return 1;
}

function run560() returns int {
    Options560 o = {};
    Extended560 e = {retries: 4};
    Shape560 s = new Square560();
    int|Err560 r = fail560(true);
    int k = r is SubErr560 ? 1 : 0;
    return configure560(retries = 5) + configure560(name = "x") + o.retries + extend560(1, total = 2)
        + e.retries + s.area() + k;
}

type Options561 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended561 record {|
    *Options561;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err561 distinct error;

type SubErr561 distinct Err561;

type Shape561 distinct object {
    function area() returns int;
};

class Square561 {
    *Shape561;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure561(*Options561 opts) returns int => opts.retries;

function extend561(int base, *Extended561 opts) returns int => base + opts.total;

function fail561(boolean b) returns int|Err561 {
    if b {
        return error SubErr561("x");
    }
    return 1;
}

function run561() returns int {
    Options561 o = {};
    Extended561 e = {retries: 4};
    Shape561 s = new Square561();
    int|Err561 r = fail561(true);
    int k = r is SubErr561 ? 1 : 0;
    return configure561(retries = 5) + configure561(name = "x") + o.retries + extend561(1, total = 2)
        + e.retries + s.area() + k;
}

type Options562 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended562 record {|
    *Options562;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err562 distinct error;

type SubErr562 distinct Err562;

type Shape562 distinct object {
    function area() returns int;
};

class Square562 {
    *Shape562;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure562(*Options562 opts) returns int => opts.retries;

function extend562(int base, *Extended562 opts) returns int => base + opts.total;

function fail562(boolean b) returns int|Err562 {
    if b {
        return error SubErr562("x");
    }
    return 1;
}

function run562() returns int {
    Options562 o = {};
    Extended562 e = {retries: 4};
    Shape562 s = new Square562();
    int|Err562 r = fail562(true);
    int k = r is SubErr562 ? 1 : 0;
    return configure562(retries = 5) + configure562(name = "x") + o.retries + extend562(1, total = 2)
        + e.retries + s.area() + k;
}

type Options563 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended563 record {|
    *Options563;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err563 distinct error;

type SubErr563 distinct Err563;

type Shape563 distinct object {
    function area() returns int;
};

class Square563 {
    *Shape563;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure563(*Options563 opts) returns int => opts.retries;

function extend563(int base, *Extended563 opts) returns int => base + opts.total;

function fail563(boolean b) returns int|Err563 {
    if b {
        return error SubErr563("x");
    }
    return 1;
}

function run563() returns int {
    Options563 o = {};
    Extended563 e = {retries: 4};
    Shape563 s = new Square563();
    int|Err563 r = fail563(true);
    int k = r is SubErr563 ? 1 : 0;
    return configure563(retries = 5) + configure563(name = "x") + o.retries + extend563(1, total = 2)
        + e.retries + s.area() + k;
}

type Options564 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended564 record {|
    *Options564;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err564 distinct error;

type SubErr564 distinct Err564;

type Shape564 distinct object {
    function area() returns int;
};

class Square564 {
    *Shape564;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure564(*Options564 opts) returns int => opts.retries;

function extend564(int base, *Extended564 opts) returns int => base + opts.total;

function fail564(boolean b) returns int|Err564 {
    if b {
        return error SubErr564("x");
    }
    return 1;
}

function run564() returns int {
    Options564 o = {};
    Extended564 e = {retries: 4};
    Shape564 s = new Square564();
    int|Err564 r = fail564(true);
    int k = r is SubErr564 ? 1 : 0;
    return configure564(retries = 5) + configure564(name = "x") + o.retries + extend564(1, total = 2)
        + e.retries + s.area() + k;
}

type Options565 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended565 record {|
    *Options565;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err565 distinct error;

type SubErr565 distinct Err565;

type Shape565 distinct object {
    function area() returns int;
};

class Square565 {
    *Shape565;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure565(*Options565 opts) returns int => opts.retries;

function extend565(int base, *Extended565 opts) returns int => base + opts.total;

function fail565(boolean b) returns int|Err565 {
    if b {
        return error SubErr565("x");
    }
    return 1;
}

function run565() returns int {
    Options565 o = {};
    Extended565 e = {retries: 4};
    Shape565 s = new Square565();
    int|Err565 r = fail565(true);
    int k = r is SubErr565 ? 1 : 0;
    return configure565(retries = 5) + configure565(name = "x") + o.retries + extend565(1, total = 2)
        + e.retries + s.area() + k;
}

type Options566 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended566 record {|
    *Options566;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err566 distinct error;

type SubErr566 distinct Err566;

type Shape566 distinct object {
    function area() returns int;
};

class Square566 {
    *Shape566;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure566(*Options566 opts) returns int => opts.retries;

function extend566(int base, *Extended566 opts) returns int => base + opts.total;

function fail566(boolean b) returns int|Err566 {
    if b {
        return error SubErr566("x");
    }
    return 1;
}

function run566() returns int {
    Options566 o = {};
    Extended566 e = {retries: 4};
    Shape566 s = new Square566();
    int|Err566 r = fail566(true);
    int k = r is SubErr566 ? 1 : 0;
    return configure566(retries = 5) + configure566(name = "x") + o.retries + extend566(1, total = 2)
        + e.retries + s.area() + k;
}

type Options567 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended567 record {|
    *Options567;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err567 distinct error;

type SubErr567 distinct Err567;

type Shape567 distinct object {
    function area() returns int;
};

class Square567 {
    *Shape567;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure567(*Options567 opts) returns int => opts.retries;

function extend567(int base, *Extended567 opts) returns int => base + opts.total;

function fail567(boolean b) returns int|Err567 {
    if b {
        return error SubErr567("x");
    }
    return 1;
}

function run567() returns int {
    Options567 o = {};
    Extended567 e = {retries: 4};
    Shape567 s = new Square567();
    int|Err567 r = fail567(true);
    int k = r is SubErr567 ? 1 : 0;
    return configure567(retries = 5) + configure567(name = "x") + o.retries + extend567(1, total = 2)
        + e.retries + s.area() + k;
}

type Options568 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended568 record {|
    *Options568;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err568 distinct error;

type SubErr568 distinct Err568;

type Shape568 distinct object {
    function area() returns int;
};

class Square568 {
    *Shape568;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure568(*Options568 opts) returns int => opts.retries;

function extend568(int base, *Extended568 opts) returns int => base + opts.total;

function fail568(boolean b) returns int|Err568 {
    if b {
        return error SubErr568("x");
    }
    return 1;
}

function run568() returns int {
    Options568 o = {};
    Extended568 e = {retries: 4};
    Shape568 s = new Square568();
    int|Err568 r = fail568(true);
    int k = r is SubErr568 ? 1 : 0;
    return configure568(retries = 5) + configure568(name = "x") + o.retries + extend568(1, total = 2)
        + e.retries + s.area() + k;
}

type Options569 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended569 record {|
    *Options569;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err569 distinct error;

type SubErr569 distinct Err569;

type Shape569 distinct object {
    function area() returns int;
};

class Square569 {
    *Shape569;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure569(*Options569 opts) returns int => opts.retries;

function extend569(int base, *Extended569 opts) returns int => base + opts.total;

function fail569(boolean b) returns int|Err569 {
    if b {
        return error SubErr569("x");
    }
    return 1;
}

function run569() returns int {
    Options569 o = {};
    Extended569 e = {retries: 4};
    Shape569 s = new Square569();
    int|Err569 r = fail569(true);
    int k = r is SubErr569 ? 1 : 0;
    return configure569(retries = 5) + configure569(name = "x") + o.retries + extend569(1, total = 2)
        + e.retries + s.area() + k;
}

type Options570 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended570 record {|
    *Options570;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err570 distinct error;

type SubErr570 distinct Err570;

type Shape570 distinct object {
    function area() returns int;
};

class Square570 {
    *Shape570;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure570(*Options570 opts) returns int => opts.retries;

function extend570(int base, *Extended570 opts) returns int => base + opts.total;

function fail570(boolean b) returns int|Err570 {
    if b {
        return error SubErr570("x");
    }
    return 1;
}

function run570() returns int {
    Options570 o = {};
    Extended570 e = {retries: 4};
    Shape570 s = new Square570();
    int|Err570 r = fail570(true);
    int k = r is SubErr570 ? 1 : 0;
    return configure570(retries = 5) + configure570(name = "x") + o.retries + extend570(1, total = 2)
        + e.retries + s.area() + k;
}

type Options571 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended571 record {|
    *Options571;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err571 distinct error;

type SubErr571 distinct Err571;

type Shape571 distinct object {
    function area() returns int;
};

class Square571 {
    *Shape571;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure571(*Options571 opts) returns int => opts.retries;

function extend571(int base, *Extended571 opts) returns int => base + opts.total;

function fail571(boolean b) returns int|Err571 {
    if b {
        return error SubErr571("x");
    }
    return 1;
}

function run571() returns int {
    Options571 o = {};
    Extended571 e = {retries: 4};
    Shape571 s = new Square571();
    int|Err571 r = fail571(true);
    int k = r is SubErr571 ? 1 : 0;
    return configure571(retries = 5) + configure571(name = "x") + o.retries + extend571(1, total = 2)
        + e.retries + s.area() + k;
}

type Options572 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended572 record {|
    *Options572;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err572 distinct error;

type SubErr572 distinct Err572;

type Shape572 distinct object {
    function area() returns int;
};

class Square572 {
    *Shape572;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure572(*Options572 opts) returns int => opts.retries;

function extend572(int base, *Extended572 opts) returns int => base + opts.total;

function fail572(boolean b) returns int|Err572 {
    if b {
        return error SubErr572("x");
    }
    return 1;
}

function run572() returns int {
    Options572 o = {};
    Extended572 e = {retries: 4};
    Shape572 s = new Square572();
    int|Err572 r = fail572(true);
    int k = r is SubErr572 ? 1 : 0;
    return configure572(retries = 5) + configure572(name = "x") + o.retries + extend572(1, total = 2)
        + e.retries + s.area() + k;
}

type Options573 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended573 record {|
    *Options573;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err573 distinct error;

type SubErr573 distinct Err573;

type Shape573 distinct object {
    function area() returns int;
};

class Square573 {
    *Shape573;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure573(*Options573 opts) returns int => opts.retries;

function extend573(int base, *Extended573 opts) returns int => base + opts.total;

function fail573(boolean b) returns int|Err573 {
    if b {
        return error SubErr573("x");
    }
    return 1;
}

function run573() returns int {
    Options573 o = {};
    Extended573 e = {retries: 4};
    Shape573 s = new Square573();
    int|Err573 r = fail573(true);
    int k = r is SubErr573 ? 1 : 0;
    return configure573(retries = 5) + configure573(name = "x") + o.retries + extend573(1, total = 2)
        + e.retries + s.area() + k;
}

type Options574 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended574 record {|
    *Options574;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err574 distinct error;

type SubErr574 distinct Err574;

type Shape574 distinct object {
    function area() returns int;
};

class Square574 {
    *Shape574;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure574(*Options574 opts) returns int => opts.retries;

function extend574(int base, *Extended574 opts) returns int => base + opts.total;

function fail574(boolean b) returns int|Err574 {
    if b {
        return error SubErr574("x");
    }
    return 1;
}

function run574() returns int {
    Options574 o = {};
    Extended574 e = {retries: 4};
    Shape574 s = new Square574();
    int|Err574 r = fail574(true);
    int k = r is SubErr574 ? 1 : 0;
    return configure574(retries = 5) + configure574(name = "x") + o.retries + extend574(1, total = 2)
        + e.retries + s.area() + k;
}

type Options575 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended575 record {|
    *Options575;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err575 distinct error;

type SubErr575 distinct Err575;

type Shape575 distinct object {
    function area() returns int;
};

class Square575 {
    *Shape575;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure575(*Options575 opts) returns int => opts.retries;

function extend575(int base, *Extended575 opts) returns int => base + opts.total;

function fail575(boolean b) returns int|Err575 {
    if b {
        return error SubErr575("x");
    }
    return 1;
}

function run575() returns int {
    Options575 o = {};
    Extended575 e = {retries: 4};
    Shape575 s = new Square575();
    int|Err575 r = fail575(true);
    int k = r is SubErr575 ? 1 : 0;
    return configure575(retries = 5) + configure575(name = "x") + o.retries + extend575(1, total = 2)
        + e.retries + s.area() + k;
}

type Options576 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended576 record {|
    *Options576;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err576 distinct error;

type SubErr576 distinct Err576;

type Shape576 distinct object {
    function area() returns int;
};

class Square576 {
    *Shape576;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure576(*Options576 opts) returns int => opts.retries;

function extend576(int base, *Extended576 opts) returns int => base + opts.total;

function fail576(boolean b) returns int|Err576 {
    if b {
        return error SubErr576("x");
    }
    return 1;
}

function run576() returns int {
    Options576 o = {};
    Extended576 e = {retries: 4};
    Shape576 s = new Square576();
    int|Err576 r = fail576(true);
    int k = r is SubErr576 ? 1 : 0;
    return configure576(retries = 5) + configure576(name = "x") + o.retries + extend576(1, total = 2)
        + e.retries + s.area() + k;
}

type Options577 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended577 record {|
    *Options577;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err577 distinct error;

type SubErr577 distinct Err577;

type Shape577 distinct object {
    function area() returns int;
};

class Square577 {
    *Shape577;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure577(*Options577 opts) returns int => opts.retries;

function extend577(int base, *Extended577 opts) returns int => base + opts.total;

function fail577(boolean b) returns int|Err577 {
    if b {
        return error SubErr577("x");
    }
    return 1;
}

function run577() returns int {
    Options577 o = {};
    Extended577 e = {retries: 4};
    Shape577 s = new Square577();
    int|Err577 r = fail577(true);
    int k = r is SubErr577 ? 1 : 0;
    return configure577(retries = 5) + configure577(name = "x") + o.retries + extend577(1, total = 2)
        + e.retries + s.area() + k;
}

type Options578 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended578 record {|
    *Options578;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err578 distinct error;

type SubErr578 distinct Err578;

type Shape578 distinct object {
    function area() returns int;
};

class Square578 {
    *Shape578;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure578(*Options578 opts) returns int => opts.retries;

function extend578(int base, *Extended578 opts) returns int => base + opts.total;

function fail578(boolean b) returns int|Err578 {
    if b {
        return error SubErr578("x");
    }
    return 1;
}

function run578() returns int {
    Options578 o = {};
    Extended578 e = {retries: 4};
    Shape578 s = new Square578();
    int|Err578 r = fail578(true);
    int k = r is SubErr578 ? 1 : 0;
    return configure578(retries = 5) + configure578(name = "x") + o.retries + extend578(1, total = 2)
        + e.retries + s.area() + k;
}

type Options579 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended579 record {|
    *Options579;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err579 distinct error;

type SubErr579 distinct Err579;

type Shape579 distinct object {
    function area() returns int;
};

class Square579 {
    *Shape579;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure579(*Options579 opts) returns int => opts.retries;

function extend579(int base, *Extended579 opts) returns int => base + opts.total;

function fail579(boolean b) returns int|Err579 {
    if b {
        return error SubErr579("x");
    }
    return 1;
}

function run579() returns int {
    Options579 o = {};
    Extended579 e = {retries: 4};
    Shape579 s = new Square579();
    int|Err579 r = fail579(true);
    int k = r is SubErr579 ? 1 : 0;
    return configure579(retries = 5) + configure579(name = "x") + o.retries + extend579(1, total = 2)
        + e.retries + s.area() + k;
}

type Options580 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended580 record {|
    *Options580;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err580 distinct error;

type SubErr580 distinct Err580;

type Shape580 distinct object {
    function area() returns int;
};

class Square580 {
    *Shape580;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure580(*Options580 opts) returns int => opts.retries;

function extend580(int base, *Extended580 opts) returns int => base + opts.total;

function fail580(boolean b) returns int|Err580 {
    if b {
        return error SubErr580("x");
    }
    return 1;
}

function run580() returns int {
    Options580 o = {};
    Extended580 e = {retries: 4};
    Shape580 s = new Square580();
    int|Err580 r = fail580(true);
    int k = r is SubErr580 ? 1 : 0;
    return configure580(retries = 5) + configure580(name = "x") + o.retries + extend580(1, total = 2)
        + e.retries + s.area() + k;
}

type Options581 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended581 record {|
    *Options581;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err581 distinct error;

type SubErr581 distinct Err581;

type Shape581 distinct object {
    function area() returns int;
};

class Square581 {
    *Shape581;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure581(*Options581 opts) returns int => opts.retries;

function extend581(int base, *Extended581 opts) returns int => base + opts.total;

function fail581(boolean b) returns int|Err581 {
    if b {
        return error SubErr581("x");
    }
    return 1;
}

function run581() returns int {
    Options581 o = {};
    Extended581 e = {retries: 4};
    Shape581 s = new Square581();
    int|Err581 r = fail581(true);
    int k = r is SubErr581 ? 1 : 0;
    return configure581(retries = 5) + configure581(name = "x") + o.retries + extend581(1, total = 2)
        + e.retries + s.area() + k;
}

type Options582 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended582 record {|
    *Options582;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err582 distinct error;

type SubErr582 distinct Err582;

type Shape582 distinct object {
    function area() returns int;
};

class Square582 {
    *Shape582;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure582(*Options582 opts) returns int => opts.retries;

function extend582(int base, *Extended582 opts) returns int => base + opts.total;

function fail582(boolean b) returns int|Err582 {
    if b {
        return error SubErr582("x");
    }
    return 1;
}

function run582() returns int {
    Options582 o = {};
    Extended582 e = {retries: 4};
    Shape582 s = new Square582();
    int|Err582 r = fail582(true);
    int k = r is SubErr582 ? 1 : 0;
    return configure582(retries = 5) + configure582(name = "x") + o.retries + extend582(1, total = 2)
        + e.retries + s.area() + k;
}

type Options583 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended583 record {|
    *Options583;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err583 distinct error;

type SubErr583 distinct Err583;

type Shape583 distinct object {
    function area() returns int;
};

class Square583 {
    *Shape583;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure583(*Options583 opts) returns int => opts.retries;

function extend583(int base, *Extended583 opts) returns int => base + opts.total;

function fail583(boolean b) returns int|Err583 {
    if b {
        return error SubErr583("x");
    }
    return 1;
}

function run583() returns int {
    Options583 o = {};
    Extended583 e = {retries: 4};
    Shape583 s = new Square583();
    int|Err583 r = fail583(true);
    int k = r is SubErr583 ? 1 : 0;
    return configure583(retries = 5) + configure583(name = "x") + o.retries + extend583(1, total = 2)
        + e.retries + s.area() + k;
}

type Options584 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended584 record {|
    *Options584;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err584 distinct error;

type SubErr584 distinct Err584;

type Shape584 distinct object {
    function area() returns int;
};

class Square584 {
    *Shape584;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure584(*Options584 opts) returns int => opts.retries;

function extend584(int base, *Extended584 opts) returns int => base + opts.total;

function fail584(boolean b) returns int|Err584 {
    if b {
        return error SubErr584("x");
    }
    return 1;
}

function run584() returns int {
    Options584 o = {};
    Extended584 e = {retries: 4};
    Shape584 s = new Square584();
    int|Err584 r = fail584(true);
    int k = r is SubErr584 ? 1 : 0;
    return configure584(retries = 5) + configure584(name = "x") + o.retries + extend584(1, total = 2)
        + e.retries + s.area() + k;
}

type Options585 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended585 record {|
    *Options585;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err585 distinct error;

type SubErr585 distinct Err585;

type Shape585 distinct object {
    function area() returns int;
};

class Square585 {
    *Shape585;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure585(*Options585 opts) returns int => opts.retries;

function extend585(int base, *Extended585 opts) returns int => base + opts.total;

function fail585(boolean b) returns int|Err585 {
    if b {
        return error SubErr585("x");
    }
    return 1;
}

function run585() returns int {
    Options585 o = {};
    Extended585 e = {retries: 4};
    Shape585 s = new Square585();
    int|Err585 r = fail585(true);
    int k = r is SubErr585 ? 1 : 0;
    return configure585(retries = 5) + configure585(name = "x") + o.retries + extend585(1, total = 2)
        + e.retries + s.area() + k;
}

type Options586 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended586 record {|
    *Options586;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err586 distinct error;

type SubErr586 distinct Err586;

type Shape586 distinct object {
    function area() returns int;
};

class Square586 {
    *Shape586;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure586(*Options586 opts) returns int => opts.retries;

function extend586(int base, *Extended586 opts) returns int => base + opts.total;

function fail586(boolean b) returns int|Err586 {
    if b {
        return error SubErr586("x");
    }
    return 1;
}

function run586() returns int {
    Options586 o = {};
    Extended586 e = {retries: 4};
    Shape586 s = new Square586();
    int|Err586 r = fail586(true);
    int k = r is SubErr586 ? 1 : 0;
    return configure586(retries = 5) + configure586(name = "x") + o.retries + extend586(1, total = 2)
        + e.retries + s.area() + k;
}

type Options587 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended587 record {|
    *Options587;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err587 distinct error;

type SubErr587 distinct Err587;

type Shape587 distinct object {
    function area() returns int;
};

class Square587 {
    *Shape587;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure587(*Options587 opts) returns int => opts.retries;

function extend587(int base, *Extended587 opts) returns int => base + opts.total;

function fail587(boolean b) returns int|Err587 {
    if b {
        return error SubErr587("x");
    }
    return 1;
}

function run587() returns int {
    Options587 o = {};
    Extended587 e = {retries: 4};
    Shape587 s = new Square587();
    int|Err587 r = fail587(true);
    int k = r is SubErr587 ? 1 : 0;
    return configure587(retries = 5) + configure587(name = "x") + o.retries + extend587(1, total = 2)
        + e.retries + s.area() + k;
}

type Options588 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended588 record {|
    *Options588;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err588 distinct error;

type SubErr588 distinct Err588;

type Shape588 distinct object {
    function area() returns int;
};

class Square588 {
    *Shape588;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure588(*Options588 opts) returns int => opts.retries;

function extend588(int base, *Extended588 opts) returns int => base + opts.total;

function fail588(boolean b) returns int|Err588 {
    if b {
        return error SubErr588("x");
    }
    return 1;
}

function run588() returns int {
    Options588 o = {};
    Extended588 e = {retries: 4};
    Shape588 s = new Square588();
    int|Err588 r = fail588(true);
    int k = r is SubErr588 ? 1 : 0;
    return configure588(retries = 5) + configure588(name = "x") + o.retries + extend588(1, total = 2)
        + e.retries + s.area() + k;
}

type Options589 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended589 record {|
    *Options589;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err589 distinct error;

type SubErr589 distinct Err589;

type Shape589 distinct object {
    function area() returns int;
};

class Square589 {
    *Shape589;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure589(*Options589 opts) returns int => opts.retries;

function extend589(int base, *Extended589 opts) returns int => base + opts.total;

function fail589(boolean b) returns int|Err589 {
    if b {
        return error SubErr589("x");
    }
    return 1;
}

function run589() returns int {
    Options589 o = {};
    Extended589 e = {retries: 4};
    Shape589 s = new Square589();
    int|Err589 r = fail589(true);
    int k = r is SubErr589 ? 1 : 0;
    return configure589(retries = 5) + configure589(name = "x") + o.retries + extend589(1, total = 2)
        + e.retries + s.area() + k;
}

type Options590 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended590 record {|
    *Options590;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err590 distinct error;

type SubErr590 distinct Err590;

type Shape590 distinct object {
    function area() returns int;
};

class Square590 {
    *Shape590;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure590(*Options590 opts) returns int => opts.retries;

function extend590(int base, *Extended590 opts) returns int => base + opts.total;

function fail590(boolean b) returns int|Err590 {
    if b {
        return error SubErr590("x");
    }
    return 1;
}

function run590() returns int {
    Options590 o = {};
    Extended590 e = {retries: 4};
    Shape590 s = new Square590();
    int|Err590 r = fail590(true);
    int k = r is SubErr590 ? 1 : 0;
    return configure590(retries = 5) + configure590(name = "x") + o.retries + extend590(1, total = 2)
        + e.retries + s.area() + k;
}

type Options591 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended591 record {|
    *Options591;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err591 distinct error;

type SubErr591 distinct Err591;

type Shape591 distinct object {
    function area() returns int;
};

class Square591 {
    *Shape591;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure591(*Options591 opts) returns int => opts.retries;

function extend591(int base, *Extended591 opts) returns int => base + opts.total;

function fail591(boolean b) returns int|Err591 {
    if b {
        return error SubErr591("x");
    }
    return 1;
}

function run591() returns int {
    Options591 o = {};
    Extended591 e = {retries: 4};
    Shape591 s = new Square591();
    int|Err591 r = fail591(true);
    int k = r is SubErr591 ? 1 : 0;
    return configure591(retries = 5) + configure591(name = "x") + o.retries + extend591(1, total = 2)
        + e.retries + s.area() + k;
}

type Options592 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended592 record {|
    *Options592;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err592 distinct error;

type SubErr592 distinct Err592;

type Shape592 distinct object {
    function area() returns int;
};

class Square592 {
    *Shape592;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure592(*Options592 opts) returns int => opts.retries;

function extend592(int base, *Extended592 opts) returns int => base + opts.total;

function fail592(boolean b) returns int|Err592 {
    if b {
        return error SubErr592("x");
    }
    return 1;
}

function run592() returns int {
    Options592 o = {};
    Extended592 e = {retries: 4};
    Shape592 s = new Square592();
    int|Err592 r = fail592(true);
    int k = r is SubErr592 ? 1 : 0;
    return configure592(retries = 5) + configure592(name = "x") + o.retries + extend592(1, total = 2)
        + e.retries + s.area() + k;
}

type Options593 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended593 record {|
    *Options593;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err593 distinct error;

type SubErr593 distinct Err593;

type Shape593 distinct object {
    function area() returns int;
};

class Square593 {
    *Shape593;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure593(*Options593 opts) returns int => opts.retries;

function extend593(int base, *Extended593 opts) returns int => base + opts.total;

function fail593(boolean b) returns int|Err593 {
    if b {
        return error SubErr593("x");
    }
    return 1;
}

function run593() returns int {
    Options593 o = {};
    Extended593 e = {retries: 4};
    Shape593 s = new Square593();
    int|Err593 r = fail593(true);
    int k = r is SubErr593 ? 1 : 0;
    return configure593(retries = 5) + configure593(name = "x") + o.retries + extend593(1, total = 2)
        + e.retries + s.area() + k;
}

type Options594 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended594 record {|
    *Options594;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err594 distinct error;

type SubErr594 distinct Err594;

type Shape594 distinct object {
    function area() returns int;
};

class Square594 {
    *Shape594;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure594(*Options594 opts) returns int => opts.retries;

function extend594(int base, *Extended594 opts) returns int => base + opts.total;

function fail594(boolean b) returns int|Err594 {
    if b {
        return error SubErr594("x");
    }
    return 1;
}

function run594() returns int {
    Options594 o = {};
    Extended594 e = {retries: 4};
    Shape594 s = new Square594();
    int|Err594 r = fail594(true);
    int k = r is SubErr594 ? 1 : 0;
    return configure594(retries = 5) + configure594(name = "x") + o.retries + extend594(1, total = 2)
        + e.retries + s.area() + k;
}

type Options595 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended595 record {|
    *Options595;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err595 distinct error;

type SubErr595 distinct Err595;

type Shape595 distinct object {
    function area() returns int;
};

class Square595 {
    *Shape595;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure595(*Options595 opts) returns int => opts.retries;

function extend595(int base, *Extended595 opts) returns int => base + opts.total;

function fail595(boolean b) returns int|Err595 {
    if b {
        return error SubErr595("x");
    }
    return 1;
}

function run595() returns int {
    Options595 o = {};
    Extended595 e = {retries: 4};
    Shape595 s = new Square595();
    int|Err595 r = fail595(true);
    int k = r is SubErr595 ? 1 : 0;
    return configure595(retries = 5) + configure595(name = "x") + o.retries + extend595(1, total = 2)
        + e.retries + s.area() + k;
}

type Options596 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended596 record {|
    *Options596;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err596 distinct error;

type SubErr596 distinct Err596;

type Shape596 distinct object {
    function area() returns int;
};

class Square596 {
    *Shape596;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure596(*Options596 opts) returns int => opts.retries;

function extend596(int base, *Extended596 opts) returns int => base + opts.total;

function fail596(boolean b) returns int|Err596 {
    if b {
        return error SubErr596("x");
    }
    return 1;
}

function run596() returns int {
    Options596 o = {};
    Extended596 e = {retries: 4};
    Shape596 s = new Square596();
    int|Err596 r = fail596(true);
    int k = r is SubErr596 ? 1 : 0;
    return configure596(retries = 5) + configure596(name = "x") + o.retries + extend596(1, total = 2)
        + e.retries + s.area() + k;
}

type Options597 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended597 record {|
    *Options597;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err597 distinct error;

type SubErr597 distinct Err597;

type Shape597 distinct object {
    function area() returns int;
};

class Square597 {
    *Shape597;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure597(*Options597 opts) returns int => opts.retries;

function extend597(int base, *Extended597 opts) returns int => base + opts.total;

function fail597(boolean b) returns int|Err597 {
    if b {
        return error SubErr597("x");
    }
    return 1;
}

function run597() returns int {
    Options597 o = {};
    Extended597 e = {retries: 4};
    Shape597 s = new Square597();
    int|Err597 r = fail597(true);
    int k = r is SubErr597 ? 1 : 0;
    return configure597(retries = 5) + configure597(name = "x") + o.retries + extend597(1, total = 2)
        + e.retries + s.area() + k;
}

type Options598 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended598 record {|
    *Options598;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err598 distinct error;

type SubErr598 distinct Err598;

type Shape598 distinct object {
    function area() returns int;
};

class Square598 {
    *Shape598;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure598(*Options598 opts) returns int => opts.retries;

function extend598(int base, *Extended598 opts) returns int => base + opts.total;

function fail598(boolean b) returns int|Err598 {
    if b {
        return error SubErr598("x");
    }
    return 1;
}

function run598() returns int {
    Options598 o = {};
    Extended598 e = {retries: 4};
    Shape598 s = new Square598();
    int|Err598 r = fail598(true);
    int k = r is SubErr598 ? 1 : 0;
    return configure598(retries = 5) + configure598(name = "x") + o.retries + extend598(1, total = 2)
        + e.retries + s.area() + k;
}

type Options599 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended599 record {|
    *Options599;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err599 distinct error;

type SubErr599 distinct Err599;

type Shape599 distinct object {
    function area() returns int;
};

class Square599 {
    *Shape599;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure599(*Options599 opts) returns int => opts.retries;

function extend599(int base, *Extended599 opts) returns int => base + opts.total;

function fail599(boolean b) returns int|Err599 {
    if b {
        return error SubErr599("x");
    }
    return 1;
}

function run599() returns int {
    Options599 o = {};
    Extended599 e = {retries: 4};
    Shape599 s = new Square599();
    int|Err599 r = fail599(true);
    int k = r is SubErr599 ? 1 : 0;
    return configure599(retries = 5) + configure599(name = "x") + o.retries + extend599(1, total = 2)
        + e.retries + s.area() + k;
}

type Options600 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended600 record {|
    *Options600;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err600 distinct error;

type SubErr600 distinct Err600;

type Shape600 distinct object {
    function area() returns int;
};

class Square600 {
    *Shape600;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure600(*Options600 opts) returns int => opts.retries;

function extend600(int base, *Extended600 opts) returns int => base + opts.total;

function fail600(boolean b) returns int|Err600 {
    if b {
        return error SubErr600("x");
    }
    return 1;
}

function run600() returns int {
    Options600 o = {};
    Extended600 e = {retries: 4};
    Shape600 s = new Square600();
    int|Err600 r = fail600(true);
    int k = r is SubErr600 ? 1 : 0;
    return configure600(retries = 5) + configure600(name = "x") + o.retries + extend600(1, total = 2)
        + e.retries + s.area() + k;
}

type Options601 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended601 record {|
    *Options601;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err601 distinct error;

type SubErr601 distinct Err601;

type Shape601 distinct object {
    function area() returns int;
};

class Square601 {
    *Shape601;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure601(*Options601 opts) returns int => opts.retries;

function extend601(int base, *Extended601 opts) returns int => base + opts.total;

function fail601(boolean b) returns int|Err601 {
    if b {
        return error SubErr601("x");
    }
    return 1;
}

function run601() returns int {
    Options601 o = {};
    Extended601 e = {retries: 4};
    Shape601 s = new Square601();
    int|Err601 r = fail601(true);
    int k = r is SubErr601 ? 1 : 0;
    return configure601(retries = 5) + configure601(name = "x") + o.retries + extend601(1, total = 2)
        + e.retries + s.area() + k;
}

type Options602 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended602 record {|
    *Options602;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err602 distinct error;

type SubErr602 distinct Err602;

type Shape602 distinct object {
    function area() returns int;
};

class Square602 {
    *Shape602;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure602(*Options602 opts) returns int => opts.retries;

function extend602(int base, *Extended602 opts) returns int => base + opts.total;

function fail602(boolean b) returns int|Err602 {
    if b {
        return error SubErr602("x");
    }
    return 1;
}

function run602() returns int {
    Options602 o = {};
    Extended602 e = {retries: 4};
    Shape602 s = new Square602();
    int|Err602 r = fail602(true);
    int k = r is SubErr602 ? 1 : 0;
    return configure602(retries = 5) + configure602(name = "x") + o.retries + extend602(1, total = 2)
        + e.retries + s.area() + k;
}

type Options603 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended603 record {|
    *Options603;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err603 distinct error;

type SubErr603 distinct Err603;

type Shape603 distinct object {
    function area() returns int;
};

class Square603 {
    *Shape603;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure603(*Options603 opts) returns int => opts.retries;

function extend603(int base, *Extended603 opts) returns int => base + opts.total;

function fail603(boolean b) returns int|Err603 {
    if b {
        return error SubErr603("x");
    }
    return 1;
}

function run603() returns int {
    Options603 o = {};
    Extended603 e = {retries: 4};
    Shape603 s = new Square603();
    int|Err603 r = fail603(true);
    int k = r is SubErr603 ? 1 : 0;
    return configure603(retries = 5) + configure603(name = "x") + o.retries + extend603(1, total = 2)
        + e.retries + s.area() + k;
}

type Options604 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended604 record {|
    *Options604;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err604 distinct error;

type SubErr604 distinct Err604;

type Shape604 distinct object {
    function area() returns int;
};

class Square604 {
    *Shape604;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure604(*Options604 opts) returns int => opts.retries;

function extend604(int base, *Extended604 opts) returns int => base + opts.total;

function fail604(boolean b) returns int|Err604 {
    if b {
        return error SubErr604("x");
    }
    return 1;
}

function run604() returns int {
    Options604 o = {};
    Extended604 e = {retries: 4};
    Shape604 s = new Square604();
    int|Err604 r = fail604(true);
    int k = r is SubErr604 ? 1 : 0;
    return configure604(retries = 5) + configure604(name = "x") + o.retries + extend604(1, total = 2)
        + e.retries + s.area() + k;
}

type Options605 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended605 record {|
    *Options605;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err605 distinct error;

type SubErr605 distinct Err605;

type Shape605 distinct object {
    function area() returns int;
};

class Square605 {
    *Shape605;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure605(*Options605 opts) returns int => opts.retries;

function extend605(int base, *Extended605 opts) returns int => base + opts.total;

function fail605(boolean b) returns int|Err605 {
    if b {
        return error SubErr605("x");
    }
    return 1;
}

function run605() returns int {
    Options605 o = {};
    Extended605 e = {retries: 4};
    Shape605 s = new Square605();
    int|Err605 r = fail605(true);
    int k = r is SubErr605 ? 1 : 0;
    return configure605(retries = 5) + configure605(name = "x") + o.retries + extend605(1, total = 2)
        + e.retries + s.area() + k;
}

type Options606 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended606 record {|
    *Options606;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err606 distinct error;

type SubErr606 distinct Err606;

type Shape606 distinct object {
    function area() returns int;
};

class Square606 {
    *Shape606;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure606(*Options606 opts) returns int => opts.retries;

function extend606(int base, *Extended606 opts) returns int => base + opts.total;

function fail606(boolean b) returns int|Err606 {
    if b {
        return error SubErr606("x");
    }
    return 1;
}

function run606() returns int {
    Options606 o = {};
    Extended606 e = {retries: 4};
    Shape606 s = new Square606();
    int|Err606 r = fail606(true);
    int k = r is SubErr606 ? 1 : 0;
    return configure606(retries = 5) + configure606(name = "x") + o.retries + extend606(1, total = 2)
        + e.retries + s.area() + k;
}

type Options607 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended607 record {|
    *Options607;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err607 distinct error;

type SubErr607 distinct Err607;

type Shape607 distinct object {
    function area() returns int;
};

class Square607 {
    *Shape607;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure607(*Options607 opts) returns int => opts.retries;

function extend607(int base, *Extended607 opts) returns int => base + opts.total;

function fail607(boolean b) returns int|Err607 {
    if b {
        return error SubErr607("x");
    }
    return 1;
}

function run607() returns int {
    Options607 o = {};
    Extended607 e = {retries: 4};
    Shape607 s = new Square607();
    int|Err607 r = fail607(true);
    int k = r is SubErr607 ? 1 : 0;
    return configure607(retries = 5) + configure607(name = "x") + o.retries + extend607(1, total = 2)
        + e.retries + s.area() + k;
}

type Options608 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended608 record {|
    *Options608;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err608 distinct error;

type SubErr608 distinct Err608;

type Shape608 distinct object {
    function area() returns int;
};

class Square608 {
    *Shape608;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure608(*Options608 opts) returns int => opts.retries;

function extend608(int base, *Extended608 opts) returns int => base + opts.total;

function fail608(boolean b) returns int|Err608 {
    if b {
        return error SubErr608("x");
    }
    return 1;
}

function run608() returns int {
    Options608 o = {};
    Extended608 e = {retries: 4};
    Shape608 s = new Square608();
    int|Err608 r = fail608(true);
    int k = r is SubErr608 ? 1 : 0;
    return configure608(retries = 5) + configure608(name = "x") + o.retries + extend608(1, total = 2)
        + e.retries + s.area() + k;
}

type Options609 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended609 record {|
    *Options609;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err609 distinct error;

type SubErr609 distinct Err609;

type Shape609 distinct object {
    function area() returns int;
};

class Square609 {
    *Shape609;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure609(*Options609 opts) returns int => opts.retries;

function extend609(int base, *Extended609 opts) returns int => base + opts.total;

function fail609(boolean b) returns int|Err609 {
    if b {
        return error SubErr609("x");
    }
    return 1;
}

function run609() returns int {
    Options609 o = {};
    Extended609 e = {retries: 4};
    Shape609 s = new Square609();
    int|Err609 r = fail609(true);
    int k = r is SubErr609 ? 1 : 0;
    return configure609(retries = 5) + configure609(name = "x") + o.retries + extend609(1, total = 2)
        + e.retries + s.area() + k;
}

type Options610 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended610 record {|
    *Options610;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err610 distinct error;

type SubErr610 distinct Err610;

type Shape610 distinct object {
    function area() returns int;
};

class Square610 {
    *Shape610;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure610(*Options610 opts) returns int => opts.retries;

function extend610(int base, *Extended610 opts) returns int => base + opts.total;

function fail610(boolean b) returns int|Err610 {
    if b {
        return error SubErr610("x");
    }
    return 1;
}

function run610() returns int {
    Options610 o = {};
    Extended610 e = {retries: 4};
    Shape610 s = new Square610();
    int|Err610 r = fail610(true);
    int k = r is SubErr610 ? 1 : 0;
    return configure610(retries = 5) + configure610(name = "x") + o.retries + extend610(1, total = 2)
        + e.retries + s.area() + k;
}

type Options611 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended611 record {|
    *Options611;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err611 distinct error;

type SubErr611 distinct Err611;

type Shape611 distinct object {
    function area() returns int;
};

class Square611 {
    *Shape611;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure611(*Options611 opts) returns int => opts.retries;

function extend611(int base, *Extended611 opts) returns int => base + opts.total;

function fail611(boolean b) returns int|Err611 {
    if b {
        return error SubErr611("x");
    }
    return 1;
}

function run611() returns int {
    Options611 o = {};
    Extended611 e = {retries: 4};
    Shape611 s = new Square611();
    int|Err611 r = fail611(true);
    int k = r is SubErr611 ? 1 : 0;
    return configure611(retries = 5) + configure611(name = "x") + o.retries + extend611(1, total = 2)
        + e.retries + s.area() + k;
}

type Options612 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended612 record {|
    *Options612;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err612 distinct error;

type SubErr612 distinct Err612;

type Shape612 distinct object {
    function area() returns int;
};

class Square612 {
    *Shape612;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure612(*Options612 opts) returns int => opts.retries;

function extend612(int base, *Extended612 opts) returns int => base + opts.total;

function fail612(boolean b) returns int|Err612 {
    if b {
        return error SubErr612("x");
    }
    return 1;
}

function run612() returns int {
    Options612 o = {};
    Extended612 e = {retries: 4};
    Shape612 s = new Square612();
    int|Err612 r = fail612(true);
    int k = r is SubErr612 ? 1 : 0;
    return configure612(retries = 5) + configure612(name = "x") + o.retries + extend612(1, total = 2)
        + e.retries + s.area() + k;
}

type Options613 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended613 record {|
    *Options613;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err613 distinct error;

type SubErr613 distinct Err613;

type Shape613 distinct object {
    function area() returns int;
};

class Square613 {
    *Shape613;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure613(*Options613 opts) returns int => opts.retries;

function extend613(int base, *Extended613 opts) returns int => base + opts.total;

function fail613(boolean b) returns int|Err613 {
    if b {
        return error SubErr613("x");
    }
    return 1;
}

function run613() returns int {
    Options613 o = {};
    Extended613 e = {retries: 4};
    Shape613 s = new Square613();
    int|Err613 r = fail613(true);
    int k = r is SubErr613 ? 1 : 0;
    return configure613(retries = 5) + configure613(name = "x") + o.retries + extend613(1, total = 2)
        + e.retries + s.area() + k;
}

type Options614 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended614 record {|
    *Options614;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err614 distinct error;

type SubErr614 distinct Err614;

type Shape614 distinct object {
    function area() returns int;
};

class Square614 {
    *Shape614;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure614(*Options614 opts) returns int => opts.retries;

function extend614(int base, *Extended614 opts) returns int => base + opts.total;

function fail614(boolean b) returns int|Err614 {
    if b {
        return error SubErr614("x");
    }
    return 1;
}

function run614() returns int {
    Options614 o = {};
    Extended614 e = {retries: 4};
    Shape614 s = new Square614();
    int|Err614 r = fail614(true);
    int k = r is SubErr614 ? 1 : 0;
    return configure614(retries = 5) + configure614(name = "x") + o.retries + extend614(1, total = 2)
        + e.retries + s.area() + k;
}

type Options615 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended615 record {|
    *Options615;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err615 distinct error;

type SubErr615 distinct Err615;

type Shape615 distinct object {
    function area() returns int;
};

class Square615 {
    *Shape615;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure615(*Options615 opts) returns int => opts.retries;

function extend615(int base, *Extended615 opts) returns int => base + opts.total;

function fail615(boolean b) returns int|Err615 {
    if b {
        return error SubErr615("x");
    }
    return 1;
}

function run615() returns int {
    Options615 o = {};
    Extended615 e = {retries: 4};
    Shape615 s = new Square615();
    int|Err615 r = fail615(true);
    int k = r is SubErr615 ? 1 : 0;
    return configure615(retries = 5) + configure615(name = "x") + o.retries + extend615(1, total = 2)
        + e.retries + s.area() + k;
}

type Options616 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended616 record {|
    *Options616;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err616 distinct error;

type SubErr616 distinct Err616;

type Shape616 distinct object {
    function area() returns int;
};

class Square616 {
    *Shape616;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure616(*Options616 opts) returns int => opts.retries;

function extend616(int base, *Extended616 opts) returns int => base + opts.total;

function fail616(boolean b) returns int|Err616 {
    if b {
        return error SubErr616("x");
    }
    return 1;
}

function run616() returns int {
    Options616 o = {};
    Extended616 e = {retries: 4};
    Shape616 s = new Square616();
    int|Err616 r = fail616(true);
    int k = r is SubErr616 ? 1 : 0;
    return configure616(retries = 5) + configure616(name = "x") + o.retries + extend616(1, total = 2)
        + e.retries + s.area() + k;
}

type Options617 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended617 record {|
    *Options617;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err617 distinct error;

type SubErr617 distinct Err617;

type Shape617 distinct object {
    function area() returns int;
};

class Square617 {
    *Shape617;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure617(*Options617 opts) returns int => opts.retries;

function extend617(int base, *Extended617 opts) returns int => base + opts.total;

function fail617(boolean b) returns int|Err617 {
    if b {
        return error SubErr617("x");
    }
    return 1;
}

function run617() returns int {
    Options617 o = {};
    Extended617 e = {retries: 4};
    Shape617 s = new Square617();
    int|Err617 r = fail617(true);
    int k = r is SubErr617 ? 1 : 0;
    return configure617(retries = 5) + configure617(name = "x") + o.retries + extend617(1, total = 2)
        + e.retries + s.area() + k;
}

type Options618 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended618 record {|
    *Options618;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err618 distinct error;

type SubErr618 distinct Err618;

type Shape618 distinct object {
    function area() returns int;
};

class Square618 {
    *Shape618;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure618(*Options618 opts) returns int => opts.retries;

function extend618(int base, *Extended618 opts) returns int => base + opts.total;

function fail618(boolean b) returns int|Err618 {
    if b {
        return error SubErr618("x");
    }
    return 1;
}

function run618() returns int {
    Options618 o = {};
    Extended618 e = {retries: 4};
    Shape618 s = new Square618();
    int|Err618 r = fail618(true);
    int k = r is SubErr618 ? 1 : 0;
    return configure618(retries = 5) + configure618(name = "x") + o.retries + extend618(1, total = 2)
        + e.retries + s.area() + k;
}

type Options619 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended619 record {|
    *Options619;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err619 distinct error;

type SubErr619 distinct Err619;

type Shape619 distinct object {
    function area() returns int;
};

class Square619 {
    *Shape619;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure619(*Options619 opts) returns int => opts.retries;

function extend619(int base, *Extended619 opts) returns int => base + opts.total;

function fail619(boolean b) returns int|Err619 {
    if b {
        return error SubErr619("x");
    }
    return 1;
}

function run619() returns int {
    Options619 o = {};
    Extended619 e = {retries: 4};
    Shape619 s = new Square619();
    int|Err619 r = fail619(true);
    int k = r is SubErr619 ? 1 : 0;
    return configure619(retries = 5) + configure619(name = "x") + o.retries + extend619(1, total = 2)
        + e.retries + s.area() + k;
}

type Options620 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended620 record {|
    *Options620;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err620 distinct error;

type SubErr620 distinct Err620;

type Shape620 distinct object {
    function area() returns int;
};

class Square620 {
    *Shape620;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure620(*Options620 opts) returns int => opts.retries;

function extend620(int base, *Extended620 opts) returns int => base + opts.total;

function fail620(boolean b) returns int|Err620 {
    if b {
        return error SubErr620("x");
    }
    return 1;
}

function run620() returns int {
    Options620 o = {};
    Extended620 e = {retries: 4};
    Shape620 s = new Square620();
    int|Err620 r = fail620(true);
    int k = r is SubErr620 ? 1 : 0;
    return configure620(retries = 5) + configure620(name = "x") + o.retries + extend620(1, total = 2)
        + e.retries + s.area() + k;
}

type Options621 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended621 record {|
    *Options621;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err621 distinct error;

type SubErr621 distinct Err621;

type Shape621 distinct object {
    function area() returns int;
};

class Square621 {
    *Shape621;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure621(*Options621 opts) returns int => opts.retries;

function extend621(int base, *Extended621 opts) returns int => base + opts.total;

function fail621(boolean b) returns int|Err621 {
    if b {
        return error SubErr621("x");
    }
    return 1;
}

function run621() returns int {
    Options621 o = {};
    Extended621 e = {retries: 4};
    Shape621 s = new Square621();
    int|Err621 r = fail621(true);
    int k = r is SubErr621 ? 1 : 0;
    return configure621(retries = 5) + configure621(name = "x") + o.retries + extend621(1, total = 2)
        + e.retries + s.area() + k;
}

type Options622 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended622 record {|
    *Options622;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err622 distinct error;

type SubErr622 distinct Err622;

type Shape622 distinct object {
    function area() returns int;
};

class Square622 {
    *Shape622;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure622(*Options622 opts) returns int => opts.retries;

function extend622(int base, *Extended622 opts) returns int => base + opts.total;

function fail622(boolean b) returns int|Err622 {
    if b {
        return error SubErr622("x");
    }
    return 1;
}

function run622() returns int {
    Options622 o = {};
    Extended622 e = {retries: 4};
    Shape622 s = new Square622();
    int|Err622 r = fail622(true);
    int k = r is SubErr622 ? 1 : 0;
    return configure622(retries = 5) + configure622(name = "x") + o.retries + extend622(1, total = 2)
        + e.retries + s.area() + k;
}

type Options623 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended623 record {|
    *Options623;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err623 distinct error;

type SubErr623 distinct Err623;

type Shape623 distinct object {
    function area() returns int;
};

class Square623 {
    *Shape623;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure623(*Options623 opts) returns int => opts.retries;

function extend623(int base, *Extended623 opts) returns int => base + opts.total;

function fail623(boolean b) returns int|Err623 {
    if b {
        return error SubErr623("x");
    }
    return 1;
}

function run623() returns int {
    Options623 o = {};
    Extended623 e = {retries: 4};
    Shape623 s = new Square623();
    int|Err623 r = fail623(true);
    int k = r is SubErr623 ? 1 : 0;
    return configure623(retries = 5) + configure623(name = "x") + o.retries + extend623(1, total = 2)
        + e.retries + s.area() + k;
}

type Options624 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended624 record {|
    *Options624;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err624 distinct error;

type SubErr624 distinct Err624;

type Shape624 distinct object {
    function area() returns int;
};

class Square624 {
    *Shape624;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure624(*Options624 opts) returns int => opts.retries;

function extend624(int base, *Extended624 opts) returns int => base + opts.total;

function fail624(boolean b) returns int|Err624 {
    if b {
        return error SubErr624("x");
    }
    return 1;
}

function run624() returns int {
    Options624 o = {};
    Extended624 e = {retries: 4};
    Shape624 s = new Square624();
    int|Err624 r = fail624(true);
    int k = r is SubErr624 ? 1 : 0;
    return configure624(retries = 5) + configure624(name = "x") + o.retries + extend624(1, total = 2)
        + e.retries + s.area() + k;
}

type Options625 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended625 record {|
    *Options625;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err625 distinct error;

type SubErr625 distinct Err625;

type Shape625 distinct object {
    function area() returns int;
};

class Square625 {
    *Shape625;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure625(*Options625 opts) returns int => opts.retries;

function extend625(int base, *Extended625 opts) returns int => base + opts.total;

function fail625(boolean b) returns int|Err625 {
    if b {
        return error SubErr625("x");
    }
    return 1;
}

function run625() returns int {
    Options625 o = {};
    Extended625 e = {retries: 4};
    Shape625 s = new Square625();
    int|Err625 r = fail625(true);
    int k = r is SubErr625 ? 1 : 0;
    return configure625(retries = 5) + configure625(name = "x") + o.retries + extend625(1, total = 2)
        + e.retries + s.area() + k;
}

type Options626 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended626 record {|
    *Options626;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err626 distinct error;

type SubErr626 distinct Err626;

type Shape626 distinct object {
    function area() returns int;
};

class Square626 {
    *Shape626;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure626(*Options626 opts) returns int => opts.retries;

function extend626(int base, *Extended626 opts) returns int => base + opts.total;

function fail626(boolean b) returns int|Err626 {
    if b {
        return error SubErr626("x");
    }
    return 1;
}

function run626() returns int {
    Options626 o = {};
    Extended626 e = {retries: 4};
    Shape626 s = new Square626();
    int|Err626 r = fail626(true);
    int k = r is SubErr626 ? 1 : 0;
    return configure626(retries = 5) + configure626(name = "x") + o.retries + extend626(1, total = 2)
        + e.retries + s.area() + k;
}

type Options627 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended627 record {|
    *Options627;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err627 distinct error;

type SubErr627 distinct Err627;

type Shape627 distinct object {
    function area() returns int;
};

class Square627 {
    *Shape627;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure627(*Options627 opts) returns int => opts.retries;

function extend627(int base, *Extended627 opts) returns int => base + opts.total;

function fail627(boolean b) returns int|Err627 {
    if b {
        return error SubErr627("x");
    }
    return 1;
}

function run627() returns int {
    Options627 o = {};
    Extended627 e = {retries: 4};
    Shape627 s = new Square627();
    int|Err627 r = fail627(true);
    int k = r is SubErr627 ? 1 : 0;
    return configure627(retries = 5) + configure627(name = "x") + o.retries + extend627(1, total = 2)
        + e.retries + s.area() + k;
}

type Options628 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended628 record {|
    *Options628;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err628 distinct error;

type SubErr628 distinct Err628;

type Shape628 distinct object {
    function area() returns int;
};

class Square628 {
    *Shape628;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure628(*Options628 opts) returns int => opts.retries;

function extend628(int base, *Extended628 opts) returns int => base + opts.total;

function fail628(boolean b) returns int|Err628 {
    if b {
        return error SubErr628("x");
    }
    return 1;
}

function run628() returns int {
    Options628 o = {};
    Extended628 e = {retries: 4};
    Shape628 s = new Square628();
    int|Err628 r = fail628(true);
    int k = r is SubErr628 ? 1 : 0;
    return configure628(retries = 5) + configure628(name = "x") + o.retries + extend628(1, total = 2)
        + e.retries + s.area() + k;
}

type Options629 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended629 record {|
    *Options629;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err629 distinct error;

type SubErr629 distinct Err629;

type Shape629 distinct object {
    function area() returns int;
};

class Square629 {
    *Shape629;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure629(*Options629 opts) returns int => opts.retries;

function extend629(int base, *Extended629 opts) returns int => base + opts.total;

function fail629(boolean b) returns int|Err629 {
    if b {
        return error SubErr629("x");
    }
    return 1;
}

function run629() returns int {
    Options629 o = {};
    Extended629 e = {retries: 4};
    Shape629 s = new Square629();
    int|Err629 r = fail629(true);
    int k = r is SubErr629 ? 1 : 0;
    return configure629(retries = 5) + configure629(name = "x") + o.retries + extend629(1, total = 2)
        + e.retries + s.area() + k;
}

type Options630 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended630 record {|
    *Options630;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err630 distinct error;

type SubErr630 distinct Err630;

type Shape630 distinct object {
    function area() returns int;
};

class Square630 {
    *Shape630;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure630(*Options630 opts) returns int => opts.retries;

function extend630(int base, *Extended630 opts) returns int => base + opts.total;

function fail630(boolean b) returns int|Err630 {
    if b {
        return error SubErr630("x");
    }
    return 1;
}

function run630() returns int {
    Options630 o = {};
    Extended630 e = {retries: 4};
    Shape630 s = new Square630();
    int|Err630 r = fail630(true);
    int k = r is SubErr630 ? 1 : 0;
    return configure630(retries = 5) + configure630(name = "x") + o.retries + extend630(1, total = 2)
        + e.retries + s.area() + k;
}

type Options631 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended631 record {|
    *Options631;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err631 distinct error;

type SubErr631 distinct Err631;

type Shape631 distinct object {
    function area() returns int;
};

class Square631 {
    *Shape631;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure631(*Options631 opts) returns int => opts.retries;

function extend631(int base, *Extended631 opts) returns int => base + opts.total;

function fail631(boolean b) returns int|Err631 {
    if b {
        return error SubErr631("x");
    }
    return 1;
}

function run631() returns int {
    Options631 o = {};
    Extended631 e = {retries: 4};
    Shape631 s = new Square631();
    int|Err631 r = fail631(true);
    int k = r is SubErr631 ? 1 : 0;
    return configure631(retries = 5) + configure631(name = "x") + o.retries + extend631(1, total = 2)
        + e.retries + s.area() + k;
}

type Options632 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended632 record {|
    *Options632;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err632 distinct error;

type SubErr632 distinct Err632;

type Shape632 distinct object {
    function area() returns int;
};

class Square632 {
    *Shape632;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure632(*Options632 opts) returns int => opts.retries;

function extend632(int base, *Extended632 opts) returns int => base + opts.total;

function fail632(boolean b) returns int|Err632 {
    if b {
        return error SubErr632("x");
    }
    return 1;
}

function run632() returns int {
    Options632 o = {};
    Extended632 e = {retries: 4};
    Shape632 s = new Square632();
    int|Err632 r = fail632(true);
    int k = r is SubErr632 ? 1 : 0;
    return configure632(retries = 5) + configure632(name = "x") + o.retries + extend632(1, total = 2)
        + e.retries + s.area() + k;
}

type Options633 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended633 record {|
    *Options633;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err633 distinct error;

type SubErr633 distinct Err633;

type Shape633 distinct object {
    function area() returns int;
};

class Square633 {
    *Shape633;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure633(*Options633 opts) returns int => opts.retries;

function extend633(int base, *Extended633 opts) returns int => base + opts.total;

function fail633(boolean b) returns int|Err633 {
    if b {
        return error SubErr633("x");
    }
    return 1;
}

function run633() returns int {
    Options633 o = {};
    Extended633 e = {retries: 4};
    Shape633 s = new Square633();
    int|Err633 r = fail633(true);
    int k = r is SubErr633 ? 1 : 0;
    return configure633(retries = 5) + configure633(name = "x") + o.retries + extend633(1, total = 2)
        + e.retries + s.area() + k;
}

type Options634 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended634 record {|
    *Options634;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err634 distinct error;

type SubErr634 distinct Err634;

type Shape634 distinct object {
    function area() returns int;
};

class Square634 {
    *Shape634;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure634(*Options634 opts) returns int => opts.retries;

function extend634(int base, *Extended634 opts) returns int => base + opts.total;

function fail634(boolean b) returns int|Err634 {
    if b {
        return error SubErr634("x");
    }
    return 1;
}

function run634() returns int {
    Options634 o = {};
    Extended634 e = {retries: 4};
    Shape634 s = new Square634();
    int|Err634 r = fail634(true);
    int k = r is SubErr634 ? 1 : 0;
    return configure634(retries = 5) + configure634(name = "x") + o.retries + extend634(1, total = 2)
        + e.retries + s.area() + k;
}

type Options635 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended635 record {|
    *Options635;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err635 distinct error;

type SubErr635 distinct Err635;

type Shape635 distinct object {
    function area() returns int;
};

class Square635 {
    *Shape635;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure635(*Options635 opts) returns int => opts.retries;

function extend635(int base, *Extended635 opts) returns int => base + opts.total;

function fail635(boolean b) returns int|Err635 {
    if b {
        return error SubErr635("x");
    }
    return 1;
}

function run635() returns int {
    Options635 o = {};
    Extended635 e = {retries: 4};
    Shape635 s = new Square635();
    int|Err635 r = fail635(true);
    int k = r is SubErr635 ? 1 : 0;
    return configure635(retries = 5) + configure635(name = "x") + o.retries + extend635(1, total = 2)
        + e.retries + s.area() + k;
}

type Options636 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended636 record {|
    *Options636;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err636 distinct error;

type SubErr636 distinct Err636;

type Shape636 distinct object {
    function area() returns int;
};

class Square636 {
    *Shape636;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure636(*Options636 opts) returns int => opts.retries;

function extend636(int base, *Extended636 opts) returns int => base + opts.total;

function fail636(boolean b) returns int|Err636 {
    if b {
        return error SubErr636("x");
    }
    return 1;
}

function run636() returns int {
    Options636 o = {};
    Extended636 e = {retries: 4};
    Shape636 s = new Square636();
    int|Err636 r = fail636(true);
    int k = r is SubErr636 ? 1 : 0;
    return configure636(retries = 5) + configure636(name = "x") + o.retries + extend636(1, total = 2)
        + e.retries + s.area() + k;
}

type Options637 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended637 record {|
    *Options637;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err637 distinct error;

type SubErr637 distinct Err637;

type Shape637 distinct object {
    function area() returns int;
};

class Square637 {
    *Shape637;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure637(*Options637 opts) returns int => opts.retries;

function extend637(int base, *Extended637 opts) returns int => base + opts.total;

function fail637(boolean b) returns int|Err637 {
    if b {
        return error SubErr637("x");
    }
    return 1;
}

function run637() returns int {
    Options637 o = {};
    Extended637 e = {retries: 4};
    Shape637 s = new Square637();
    int|Err637 r = fail637(true);
    int k = r is SubErr637 ? 1 : 0;
    return configure637(retries = 5) + configure637(name = "x") + o.retries + extend637(1, total = 2)
        + e.retries + s.area() + k;
}

type Options638 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended638 record {|
    *Options638;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err638 distinct error;

type SubErr638 distinct Err638;

type Shape638 distinct object {
    function area() returns int;
};

class Square638 {
    *Shape638;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure638(*Options638 opts) returns int => opts.retries;

function extend638(int base, *Extended638 opts) returns int => base + opts.total;

function fail638(boolean b) returns int|Err638 {
    if b {
        return error SubErr638("x");
    }
    return 1;
}

function run638() returns int {
    Options638 o = {};
    Extended638 e = {retries: 4};
    Shape638 s = new Square638();
    int|Err638 r = fail638(true);
    int k = r is SubErr638 ? 1 : 0;
    return configure638(retries = 5) + configure638(name = "x") + o.retries + extend638(1, total = 2)
        + e.retries + s.area() + k;
}

type Options639 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended639 record {|
    *Options639;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err639 distinct error;

type SubErr639 distinct Err639;

type Shape639 distinct object {
    function area() returns int;
};

class Square639 {
    *Shape639;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure639(*Options639 opts) returns int => opts.retries;

function extend639(int base, *Extended639 opts) returns int => base + opts.total;

function fail639(boolean b) returns int|Err639 {
    if b {
        return error SubErr639("x");
    }
    return 1;
}

function run639() returns int {
    Options639 o = {};
    Extended639 e = {retries: 4};
    Shape639 s = new Square639();
    int|Err639 r = fail639(true);
    int k = r is SubErr639 ? 1 : 0;
    return configure639(retries = 5) + configure639(name = "x") + o.retries + extend639(1, total = 2)
        + e.retries + s.area() + k;
}

type Options640 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended640 record {|
    *Options640;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err640 distinct error;

type SubErr640 distinct Err640;

type Shape640 distinct object {
    function area() returns int;
};

class Square640 {
    *Shape640;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure640(*Options640 opts) returns int => opts.retries;

function extend640(int base, *Extended640 opts) returns int => base + opts.total;

function fail640(boolean b) returns int|Err640 {
    if b {
        return error SubErr640("x");
    }
    return 1;
}

function run640() returns int {
    Options640 o = {};
    Extended640 e = {retries: 4};
    Shape640 s = new Square640();
    int|Err640 r = fail640(true);
    int k = r is SubErr640 ? 1 : 0;
    return configure640(retries = 5) + configure640(name = "x") + o.retries + extend640(1, total = 2)
        + e.retries + s.area() + k;
}

type Options641 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended641 record {|
    *Options641;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err641 distinct error;

type SubErr641 distinct Err641;

type Shape641 distinct object {
    function area() returns int;
};

class Square641 {
    *Shape641;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure641(*Options641 opts) returns int => opts.retries;

function extend641(int base, *Extended641 opts) returns int => base + opts.total;

function fail641(boolean b) returns int|Err641 {
    if b {
        return error SubErr641("x");
    }
    return 1;
}

function run641() returns int {
    Options641 o = {};
    Extended641 e = {retries: 4};
    Shape641 s = new Square641();
    int|Err641 r = fail641(true);
    int k = r is SubErr641 ? 1 : 0;
    return configure641(retries = 5) + configure641(name = "x") + o.retries + extend641(1, total = 2)
        + e.retries + s.area() + k;
}

type Options642 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended642 record {|
    *Options642;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err642 distinct error;

type SubErr642 distinct Err642;

type Shape642 distinct object {
    function area() returns int;
};

class Square642 {
    *Shape642;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure642(*Options642 opts) returns int => opts.retries;

function extend642(int base, *Extended642 opts) returns int => base + opts.total;

function fail642(boolean b) returns int|Err642 {
    if b {
        return error SubErr642("x");
    }
    return 1;
}

function run642() returns int {
    Options642 o = {};
    Extended642 e = {retries: 4};
    Shape642 s = new Square642();
    int|Err642 r = fail642(true);
    int k = r is SubErr642 ? 1 : 0;
    return configure642(retries = 5) + configure642(name = "x") + o.retries + extend642(1, total = 2)
        + e.retries + s.area() + k;
}

type Options643 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended643 record {|
    *Options643;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err643 distinct error;

type SubErr643 distinct Err643;

type Shape643 distinct object {
    function area() returns int;
};

class Square643 {
    *Shape643;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure643(*Options643 opts) returns int => opts.retries;

function extend643(int base, *Extended643 opts) returns int => base + opts.total;

function fail643(boolean b) returns int|Err643 {
    if b {
        return error SubErr643("x");
    }
    return 1;
}

function run643() returns int {
    Options643 o = {};
    Extended643 e = {retries: 4};
    Shape643 s = new Square643();
    int|Err643 r = fail643(true);
    int k = r is SubErr643 ? 1 : 0;
    return configure643(retries = 5) + configure643(name = "x") + o.retries + extend643(1, total = 2)
        + e.retries + s.area() + k;
}

type Options644 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended644 record {|
    *Options644;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err644 distinct error;

type SubErr644 distinct Err644;

type Shape644 distinct object {
    function area() returns int;
};

class Square644 {
    *Shape644;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure644(*Options644 opts) returns int => opts.retries;

function extend644(int base, *Extended644 opts) returns int => base + opts.total;

function fail644(boolean b) returns int|Err644 {
    if b {
        return error SubErr644("x");
    }
    return 1;
}

function run644() returns int {
    Options644 o = {};
    Extended644 e = {retries: 4};
    Shape644 s = new Square644();
    int|Err644 r = fail644(true);
    int k = r is SubErr644 ? 1 : 0;
    return configure644(retries = 5) + configure644(name = "x") + o.retries + extend644(1, total = 2)
        + e.retries + s.area() + k;
}

type Options645 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended645 record {|
    *Options645;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err645 distinct error;

type SubErr645 distinct Err645;

type Shape645 distinct object {
    function area() returns int;
};

class Square645 {
    *Shape645;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure645(*Options645 opts) returns int => opts.retries;

function extend645(int base, *Extended645 opts) returns int => base + opts.total;

function fail645(boolean b) returns int|Err645 {
    if b {
        return error SubErr645("x");
    }
    return 1;
}

function run645() returns int {
    Options645 o = {};
    Extended645 e = {retries: 4};
    Shape645 s = new Square645();
    int|Err645 r = fail645(true);
    int k = r is SubErr645 ? 1 : 0;
    return configure645(retries = 5) + configure645(name = "x") + o.retries + extend645(1, total = 2)
        + e.retries + s.area() + k;
}

type Options646 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended646 record {|
    *Options646;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err646 distinct error;

type SubErr646 distinct Err646;

type Shape646 distinct object {
    function area() returns int;
};

class Square646 {
    *Shape646;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure646(*Options646 opts) returns int => opts.retries;

function extend646(int base, *Extended646 opts) returns int => base + opts.total;

function fail646(boolean b) returns int|Err646 {
    if b {
        return error SubErr646("x");
    }
    return 1;
}

function run646() returns int {
    Options646 o = {};
    Extended646 e = {retries: 4};
    Shape646 s = new Square646();
    int|Err646 r = fail646(true);
    int k = r is SubErr646 ? 1 : 0;
    return configure646(retries = 5) + configure646(name = "x") + o.retries + extend646(1, total = 2)
        + e.retries + s.area() + k;
}

type Options647 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended647 record {|
    *Options647;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err647 distinct error;

type SubErr647 distinct Err647;

type Shape647 distinct object {
    function area() returns int;
};

class Square647 {
    *Shape647;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure647(*Options647 opts) returns int => opts.retries;

function extend647(int base, *Extended647 opts) returns int => base + opts.total;

function fail647(boolean b) returns int|Err647 {
    if b {
        return error SubErr647("x");
    }
    return 1;
}

function run647() returns int {
    Options647 o = {};
    Extended647 e = {retries: 4};
    Shape647 s = new Square647();
    int|Err647 r = fail647(true);
    int k = r is SubErr647 ? 1 : 0;
    return configure647(retries = 5) + configure647(name = "x") + o.retries + extend647(1, total = 2)
        + e.retries + s.area() + k;
}

type Options648 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended648 record {|
    *Options648;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err648 distinct error;

type SubErr648 distinct Err648;

type Shape648 distinct object {
    function area() returns int;
};

class Square648 {
    *Shape648;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure648(*Options648 opts) returns int => opts.retries;

function extend648(int base, *Extended648 opts) returns int => base + opts.total;

function fail648(boolean b) returns int|Err648 {
    if b {
        return error SubErr648("x");
    }
    return 1;
}

function run648() returns int {
    Options648 o = {};
    Extended648 e = {retries: 4};
    Shape648 s = new Square648();
    int|Err648 r = fail648(true);
    int k = r is SubErr648 ? 1 : 0;
    return configure648(retries = 5) + configure648(name = "x") + o.retries + extend648(1, total = 2)
        + e.retries + s.area() + k;
}

type Options649 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended649 record {|
    *Options649;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err649 distinct error;

type SubErr649 distinct Err649;

type Shape649 distinct object {
    function area() returns int;
};

class Square649 {
    *Shape649;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure649(*Options649 opts) returns int => opts.retries;

function extend649(int base, *Extended649 opts) returns int => base + opts.total;

function fail649(boolean b) returns int|Err649 {
    if b {
        return error SubErr649("x");
    }
    return 1;
}

function run649() returns int {
    Options649 o = {};
    Extended649 e = {retries: 4};
    Shape649 s = new Square649();
    int|Err649 r = fail649(true);
    int k = r is SubErr649 ? 1 : 0;
    return configure649(retries = 5) + configure649(name = "x") + o.retries + extend649(1, total = 2)
        + e.retries + s.area() + k;
}

type Options650 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended650 record {|
    *Options650;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err650 distinct error;

type SubErr650 distinct Err650;

type Shape650 distinct object {
    function area() returns int;
};

class Square650 {
    *Shape650;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure650(*Options650 opts) returns int => opts.retries;

function extend650(int base, *Extended650 opts) returns int => base + opts.total;

function fail650(boolean b) returns int|Err650 {
    if b {
        return error SubErr650("x");
    }
    return 1;
}

function run650() returns int {
    Options650 o = {};
    Extended650 e = {retries: 4};
    Shape650 s = new Square650();
    int|Err650 r = fail650(true);
    int k = r is SubErr650 ? 1 : 0;
    return configure650(retries = 5) + configure650(name = "x") + o.retries + extend650(1, total = 2)
        + e.retries + s.area() + k;
}

type Options651 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended651 record {|
    *Options651;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err651 distinct error;

type SubErr651 distinct Err651;

type Shape651 distinct object {
    function area() returns int;
};

class Square651 {
    *Shape651;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure651(*Options651 opts) returns int => opts.retries;

function extend651(int base, *Extended651 opts) returns int => base + opts.total;

function fail651(boolean b) returns int|Err651 {
    if b {
        return error SubErr651("x");
    }
    return 1;
}

function run651() returns int {
    Options651 o = {};
    Extended651 e = {retries: 4};
    Shape651 s = new Square651();
    int|Err651 r = fail651(true);
    int k = r is SubErr651 ? 1 : 0;
    return configure651(retries = 5) + configure651(name = "x") + o.retries + extend651(1, total = 2)
        + e.retries + s.area() + k;
}

type Options652 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended652 record {|
    *Options652;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err652 distinct error;

type SubErr652 distinct Err652;

type Shape652 distinct object {
    function area() returns int;
};

class Square652 {
    *Shape652;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure652(*Options652 opts) returns int => opts.retries;

function extend652(int base, *Extended652 opts) returns int => base + opts.total;

function fail652(boolean b) returns int|Err652 {
    if b {
        return error SubErr652("x");
    }
    return 1;
}

function run652() returns int {
    Options652 o = {};
    Extended652 e = {retries: 4};
    Shape652 s = new Square652();
    int|Err652 r = fail652(true);
    int k = r is SubErr652 ? 1 : 0;
    return configure652(retries = 5) + configure652(name = "x") + o.retries + extend652(1, total = 2)
        + e.retries + s.area() + k;
}

type Options653 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended653 record {|
    *Options653;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err653 distinct error;

type SubErr653 distinct Err653;

type Shape653 distinct object {
    function area() returns int;
};

class Square653 {
    *Shape653;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure653(*Options653 opts) returns int => opts.retries;

function extend653(int base, *Extended653 opts) returns int => base + opts.total;

function fail653(boolean b) returns int|Err653 {
    if b {
        return error SubErr653("x");
    }
    return 1;
}

function run653() returns int {
    Options653 o = {};
    Extended653 e = {retries: 4};
    Shape653 s = new Square653();
    int|Err653 r = fail653(true);
    int k = r is SubErr653 ? 1 : 0;
    return configure653(retries = 5) + configure653(name = "x") + o.retries + extend653(1, total = 2)
        + e.retries + s.area() + k;
}

type Options654 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended654 record {|
    *Options654;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err654 distinct error;

type SubErr654 distinct Err654;

type Shape654 distinct object {
    function area() returns int;
};

class Square654 {
    *Shape654;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure654(*Options654 opts) returns int => opts.retries;

function extend654(int base, *Extended654 opts) returns int => base + opts.total;

function fail654(boolean b) returns int|Err654 {
    if b {
        return error SubErr654("x");
    }
    return 1;
}

function run654() returns int {
    Options654 o = {};
    Extended654 e = {retries: 4};
    Shape654 s = new Square654();
    int|Err654 r = fail654(true);
    int k = r is SubErr654 ? 1 : 0;
    return configure654(retries = 5) + configure654(name = "x") + o.retries + extend654(1, total = 2)
        + e.retries + s.area() + k;
}

type Options655 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended655 record {|
    *Options655;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err655 distinct error;

type SubErr655 distinct Err655;

type Shape655 distinct object {
    function area() returns int;
};

class Square655 {
    *Shape655;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure655(*Options655 opts) returns int => opts.retries;

function extend655(int base, *Extended655 opts) returns int => base + opts.total;

function fail655(boolean b) returns int|Err655 {
    if b {
        return error SubErr655("x");
    }
    return 1;
}

function run655() returns int {
    Options655 o = {};
    Extended655 e = {retries: 4};
    Shape655 s = new Square655();
    int|Err655 r = fail655(true);
    int k = r is SubErr655 ? 1 : 0;
    return configure655(retries = 5) + configure655(name = "x") + o.retries + extend655(1, total = 2)
        + e.retries + s.area() + k;
}

type Options656 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended656 record {|
    *Options656;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err656 distinct error;

type SubErr656 distinct Err656;

type Shape656 distinct object {
    function area() returns int;
};

class Square656 {
    *Shape656;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure656(*Options656 opts) returns int => opts.retries;

function extend656(int base, *Extended656 opts) returns int => base + opts.total;

function fail656(boolean b) returns int|Err656 {
    if b {
        return error SubErr656("x");
    }
    return 1;
}

function run656() returns int {
    Options656 o = {};
    Extended656 e = {retries: 4};
    Shape656 s = new Square656();
    int|Err656 r = fail656(true);
    int k = r is SubErr656 ? 1 : 0;
    return configure656(retries = 5) + configure656(name = "x") + o.retries + extend656(1, total = 2)
        + e.retries + s.area() + k;
}

type Options657 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended657 record {|
    *Options657;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err657 distinct error;

type SubErr657 distinct Err657;

type Shape657 distinct object {
    function area() returns int;
};

class Square657 {
    *Shape657;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure657(*Options657 opts) returns int => opts.retries;

function extend657(int base, *Extended657 opts) returns int => base + opts.total;

function fail657(boolean b) returns int|Err657 {
    if b {
        return error SubErr657("x");
    }
    return 1;
}

function run657() returns int {
    Options657 o = {};
    Extended657 e = {retries: 4};
    Shape657 s = new Square657();
    int|Err657 r = fail657(true);
    int k = r is SubErr657 ? 1 : 0;
    return configure657(retries = 5) + configure657(name = "x") + o.retries + extend657(1, total = 2)
        + e.retries + s.area() + k;
}

type Options658 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended658 record {|
    *Options658;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err658 distinct error;

type SubErr658 distinct Err658;

type Shape658 distinct object {
    function area() returns int;
};

class Square658 {
    *Shape658;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure658(*Options658 opts) returns int => opts.retries;

function extend658(int base, *Extended658 opts) returns int => base + opts.total;

function fail658(boolean b) returns int|Err658 {
    if b {
        return error SubErr658("x");
    }
    return 1;
}

function run658() returns int {
    Options658 o = {};
    Extended658 e = {retries: 4};
    Shape658 s = new Square658();
    int|Err658 r = fail658(true);
    int k = r is SubErr658 ? 1 : 0;
    return configure658(retries = 5) + configure658(name = "x") + o.retries + extend658(1, total = 2)
        + e.retries + s.area() + k;
}

type Options659 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended659 record {|
    *Options659;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err659 distinct error;

type SubErr659 distinct Err659;

type Shape659 distinct object {
    function area() returns int;
};

class Square659 {
    *Shape659;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure659(*Options659 opts) returns int => opts.retries;

function extend659(int base, *Extended659 opts) returns int => base + opts.total;

function fail659(boolean b) returns int|Err659 {
    if b {
        return error SubErr659("x");
    }
    return 1;
}

function run659() returns int {
    Options659 o = {};
    Extended659 e = {retries: 4};
    Shape659 s = new Square659();
    int|Err659 r = fail659(true);
    int k = r is SubErr659 ? 1 : 0;
    return configure659(retries = 5) + configure659(name = "x") + o.retries + extend659(1, total = 2)
        + e.retries + s.area() + k;
}

type Options660 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended660 record {|
    *Options660;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err660 distinct error;

type SubErr660 distinct Err660;

type Shape660 distinct object {
    function area() returns int;
};

class Square660 {
    *Shape660;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure660(*Options660 opts) returns int => opts.retries;

function extend660(int base, *Extended660 opts) returns int => base + opts.total;

function fail660(boolean b) returns int|Err660 {
    if b {
        return error SubErr660("x");
    }
    return 1;
}

function run660() returns int {
    Options660 o = {};
    Extended660 e = {retries: 4};
    Shape660 s = new Square660();
    int|Err660 r = fail660(true);
    int k = r is SubErr660 ? 1 : 0;
    return configure660(retries = 5) + configure660(name = "x") + o.retries + extend660(1, total = 2)
        + e.retries + s.area() + k;
}

type Options661 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended661 record {|
    *Options661;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err661 distinct error;

type SubErr661 distinct Err661;

type Shape661 distinct object {
    function area() returns int;
};

class Square661 {
    *Shape661;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure661(*Options661 opts) returns int => opts.retries;

function extend661(int base, *Extended661 opts) returns int => base + opts.total;

function fail661(boolean b) returns int|Err661 {
    if b {
        return error SubErr661("x");
    }
    return 1;
}

function run661() returns int {
    Options661 o = {};
    Extended661 e = {retries: 4};
    Shape661 s = new Square661();
    int|Err661 r = fail661(true);
    int k = r is SubErr661 ? 1 : 0;
    return configure661(retries = 5) + configure661(name = "x") + o.retries + extend661(1, total = 2)
        + e.retries + s.area() + k;
}

type Options662 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended662 record {|
    *Options662;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err662 distinct error;

type SubErr662 distinct Err662;

type Shape662 distinct object {
    function area() returns int;
};

class Square662 {
    *Shape662;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure662(*Options662 opts) returns int => opts.retries;

function extend662(int base, *Extended662 opts) returns int => base + opts.total;

function fail662(boolean b) returns int|Err662 {
    if b {
        return error SubErr662("x");
    }
    return 1;
}

function run662() returns int {
    Options662 o = {};
    Extended662 e = {retries: 4};
    Shape662 s = new Square662();
    int|Err662 r = fail662(true);
    int k = r is SubErr662 ? 1 : 0;
    return configure662(retries = 5) + configure662(name = "x") + o.retries + extend662(1, total = 2)
        + e.retries + s.area() + k;
}

type Options663 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended663 record {|
    *Options663;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err663 distinct error;

type SubErr663 distinct Err663;

type Shape663 distinct object {
    function area() returns int;
};

class Square663 {
    *Shape663;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure663(*Options663 opts) returns int => opts.retries;

function extend663(int base, *Extended663 opts) returns int => base + opts.total;

function fail663(boolean b) returns int|Err663 {
    if b {
        return error SubErr663("x");
    }
    return 1;
}

function run663() returns int {
    Options663 o = {};
    Extended663 e = {retries: 4};
    Shape663 s = new Square663();
    int|Err663 r = fail663(true);
    int k = r is SubErr663 ? 1 : 0;
    return configure663(retries = 5) + configure663(name = "x") + o.retries + extend663(1, total = 2)
        + e.retries + s.area() + k;
}

type Options664 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended664 record {|
    *Options664;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err664 distinct error;

type SubErr664 distinct Err664;

type Shape664 distinct object {
    function area() returns int;
};

class Square664 {
    *Shape664;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure664(*Options664 opts) returns int => opts.retries;

function extend664(int base, *Extended664 opts) returns int => base + opts.total;

function fail664(boolean b) returns int|Err664 {
    if b {
        return error SubErr664("x");
    }
    return 1;
}

function run664() returns int {
    Options664 o = {};
    Extended664 e = {retries: 4};
    Shape664 s = new Square664();
    int|Err664 r = fail664(true);
    int k = r is SubErr664 ? 1 : 0;
    return configure664(retries = 5) + configure664(name = "x") + o.retries + extend664(1, total = 2)
        + e.retries + s.area() + k;
}

type Options665 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended665 record {|
    *Options665;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err665 distinct error;

type SubErr665 distinct Err665;

type Shape665 distinct object {
    function area() returns int;
};

class Square665 {
    *Shape665;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure665(*Options665 opts) returns int => opts.retries;

function extend665(int base, *Extended665 opts) returns int => base + opts.total;

function fail665(boolean b) returns int|Err665 {
    if b {
        return error SubErr665("x");
    }
    return 1;
}

function run665() returns int {
    Options665 o = {};
    Extended665 e = {retries: 4};
    Shape665 s = new Square665();
    int|Err665 r = fail665(true);
    int k = r is SubErr665 ? 1 : 0;
    return configure665(retries = 5) + configure665(name = "x") + o.retries + extend665(1, total = 2)
        + e.retries + s.area() + k;
}

type Options666 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended666 record {|
    *Options666;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err666 distinct error;

type SubErr666 distinct Err666;

type Shape666 distinct object {
    function area() returns int;
};

class Square666 {
    *Shape666;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure666(*Options666 opts) returns int => opts.retries;

function extend666(int base, *Extended666 opts) returns int => base + opts.total;

function fail666(boolean b) returns int|Err666 {
    if b {
        return error SubErr666("x");
    }
    return 1;
}

function run666() returns int {
    Options666 o = {};
    Extended666 e = {retries: 4};
    Shape666 s = new Square666();
    int|Err666 r = fail666(true);
    int k = r is SubErr666 ? 1 : 0;
    return configure666(retries = 5) + configure666(name = "x") + o.retries + extend666(1, total = 2)
        + e.retries + s.area() + k;
}

type Options667 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended667 record {|
    *Options667;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err667 distinct error;

type SubErr667 distinct Err667;

type Shape667 distinct object {
    function area() returns int;
};

class Square667 {
    *Shape667;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure667(*Options667 opts) returns int => opts.retries;

function extend667(int base, *Extended667 opts) returns int => base + opts.total;

function fail667(boolean b) returns int|Err667 {
    if b {
        return error SubErr667("x");
    }
    return 1;
}

function run667() returns int {
    Options667 o = {};
    Extended667 e = {retries: 4};
    Shape667 s = new Square667();
    int|Err667 r = fail667(true);
    int k = r is SubErr667 ? 1 : 0;
    return configure667(retries = 5) + configure667(name = "x") + o.retries + extend667(1, total = 2)
        + e.retries + s.area() + k;
}

type Options668 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended668 record {|
    *Options668;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err668 distinct error;

type SubErr668 distinct Err668;

type Shape668 distinct object {
    function area() returns int;
};

class Square668 {
    *Shape668;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure668(*Options668 opts) returns int => opts.retries;

function extend668(int base, *Extended668 opts) returns int => base + opts.total;

function fail668(boolean b) returns int|Err668 {
    if b {
        return error SubErr668("x");
    }
    return 1;
}

function run668() returns int {
    Options668 o = {};
    Extended668 e = {retries: 4};
    Shape668 s = new Square668();
    int|Err668 r = fail668(true);
    int k = r is SubErr668 ? 1 : 0;
    return configure668(retries = 5) + configure668(name = "x") + o.retries + extend668(1, total = 2)
        + e.retries + s.area() + k;
}

type Options669 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended669 record {|
    *Options669;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err669 distinct error;

type SubErr669 distinct Err669;

type Shape669 distinct object {
    function area() returns int;
};

class Square669 {
    *Shape669;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure669(*Options669 opts) returns int => opts.retries;

function extend669(int base, *Extended669 opts) returns int => base + opts.total;

function fail669(boolean b) returns int|Err669 {
    if b {
        return error SubErr669("x");
    }
    return 1;
}

function run669() returns int {
    Options669 o = {};
    Extended669 e = {retries: 4};
    Shape669 s = new Square669();
    int|Err669 r = fail669(true);
    int k = r is SubErr669 ? 1 : 0;
    return configure669(retries = 5) + configure669(name = "x") + o.retries + extend669(1, total = 2)
        + e.retries + s.area() + k;
}

type Options670 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended670 record {|
    *Options670;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err670 distinct error;

type SubErr670 distinct Err670;

type Shape670 distinct object {
    function area() returns int;
};

class Square670 {
    *Shape670;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure670(*Options670 opts) returns int => opts.retries;

function extend670(int base, *Extended670 opts) returns int => base + opts.total;

function fail670(boolean b) returns int|Err670 {
    if b {
        return error SubErr670("x");
    }
    return 1;
}

function run670() returns int {
    Options670 o = {};
    Extended670 e = {retries: 4};
    Shape670 s = new Square670();
    int|Err670 r = fail670(true);
    int k = r is SubErr670 ? 1 : 0;
    return configure670(retries = 5) + configure670(name = "x") + o.retries + extend670(1, total = 2)
        + e.retries + s.area() + k;
}

type Options671 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended671 record {|
    *Options671;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err671 distinct error;

type SubErr671 distinct Err671;

type Shape671 distinct object {
    function area() returns int;
};

class Square671 {
    *Shape671;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure671(*Options671 opts) returns int => opts.retries;

function extend671(int base, *Extended671 opts) returns int => base + opts.total;

function fail671(boolean b) returns int|Err671 {
    if b {
        return error SubErr671("x");
    }
    return 1;
}

function run671() returns int {
    Options671 o = {};
    Extended671 e = {retries: 4};
    Shape671 s = new Square671();
    int|Err671 r = fail671(true);
    int k = r is SubErr671 ? 1 : 0;
    return configure671(retries = 5) + configure671(name = "x") + o.retries + extend671(1, total = 2)
        + e.retries + s.area() + k;
}

type Options672 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended672 record {|
    *Options672;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err672 distinct error;

type SubErr672 distinct Err672;

type Shape672 distinct object {
    function area() returns int;
};

class Square672 {
    *Shape672;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure672(*Options672 opts) returns int => opts.retries;

function extend672(int base, *Extended672 opts) returns int => base + opts.total;

function fail672(boolean b) returns int|Err672 {
    if b {
        return error SubErr672("x");
    }
    return 1;
}

function run672() returns int {
    Options672 o = {};
    Extended672 e = {retries: 4};
    Shape672 s = new Square672();
    int|Err672 r = fail672(true);
    int k = r is SubErr672 ? 1 : 0;
    return configure672(retries = 5) + configure672(name = "x") + o.retries + extend672(1, total = 2)
        + e.retries + s.area() + k;
}

type Options673 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended673 record {|
    *Options673;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err673 distinct error;

type SubErr673 distinct Err673;

type Shape673 distinct object {
    function area() returns int;
};

class Square673 {
    *Shape673;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure673(*Options673 opts) returns int => opts.retries;

function extend673(int base, *Extended673 opts) returns int => base + opts.total;

function fail673(boolean b) returns int|Err673 {
    if b {
        return error SubErr673("x");
    }
    return 1;
}

function run673() returns int {
    Options673 o = {};
    Extended673 e = {retries: 4};
    Shape673 s = new Square673();
    int|Err673 r = fail673(true);
    int k = r is SubErr673 ? 1 : 0;
    return configure673(retries = 5) + configure673(name = "x") + o.retries + extend673(1, total = 2)
        + e.retries + s.area() + k;
}

type Options674 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended674 record {|
    *Options674;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err674 distinct error;

type SubErr674 distinct Err674;

type Shape674 distinct object {
    function area() returns int;
};

class Square674 {
    *Shape674;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure674(*Options674 opts) returns int => opts.retries;

function extend674(int base, *Extended674 opts) returns int => base + opts.total;

function fail674(boolean b) returns int|Err674 {
    if b {
        return error SubErr674("x");
    }
    return 1;
}

function run674() returns int {
    Options674 o = {};
    Extended674 e = {retries: 4};
    Shape674 s = new Square674();
    int|Err674 r = fail674(true);
    int k = r is SubErr674 ? 1 : 0;
    return configure674(retries = 5) + configure674(name = "x") + o.retries + extend674(1, total = 2)
        + e.retries + s.area() + k;
}

type Options675 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended675 record {|
    *Options675;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err675 distinct error;

type SubErr675 distinct Err675;

type Shape675 distinct object {
    function area() returns int;
};

class Square675 {
    *Shape675;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure675(*Options675 opts) returns int => opts.retries;

function extend675(int base, *Extended675 opts) returns int => base + opts.total;

function fail675(boolean b) returns int|Err675 {
    if b {
        return error SubErr675("x");
    }
    return 1;
}

function run675() returns int {
    Options675 o = {};
    Extended675 e = {retries: 4};
    Shape675 s = new Square675();
    int|Err675 r = fail675(true);
    int k = r is SubErr675 ? 1 : 0;
    return configure675(retries = 5) + configure675(name = "x") + o.retries + extend675(1, total = 2)
        + e.retries + s.area() + k;
}

type Options676 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended676 record {|
    *Options676;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err676 distinct error;

type SubErr676 distinct Err676;

type Shape676 distinct object {
    function area() returns int;
};

class Square676 {
    *Shape676;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure676(*Options676 opts) returns int => opts.retries;

function extend676(int base, *Extended676 opts) returns int => base + opts.total;

function fail676(boolean b) returns int|Err676 {
    if b {
        return error SubErr676("x");
    }
    return 1;
}

function run676() returns int {
    Options676 o = {};
    Extended676 e = {retries: 4};
    Shape676 s = new Square676();
    int|Err676 r = fail676(true);
    int k = r is SubErr676 ? 1 : 0;
    return configure676(retries = 5) + configure676(name = "x") + o.retries + extend676(1, total = 2)
        + e.retries + s.area() + k;
}

type Options677 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended677 record {|
    *Options677;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err677 distinct error;

type SubErr677 distinct Err677;

type Shape677 distinct object {
    function area() returns int;
};

class Square677 {
    *Shape677;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure677(*Options677 opts) returns int => opts.retries;

function extend677(int base, *Extended677 opts) returns int => base + opts.total;

function fail677(boolean b) returns int|Err677 {
    if b {
        return error SubErr677("x");
    }
    return 1;
}

function run677() returns int {
    Options677 o = {};
    Extended677 e = {retries: 4};
    Shape677 s = new Square677();
    int|Err677 r = fail677(true);
    int k = r is SubErr677 ? 1 : 0;
    return configure677(retries = 5) + configure677(name = "x") + o.retries + extend677(1, total = 2)
        + e.retries + s.area() + k;
}

type Options678 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended678 record {|
    *Options678;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err678 distinct error;

type SubErr678 distinct Err678;

type Shape678 distinct object {
    function area() returns int;
};

class Square678 {
    *Shape678;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure678(*Options678 opts) returns int => opts.retries;

function extend678(int base, *Extended678 opts) returns int => base + opts.total;

function fail678(boolean b) returns int|Err678 {
    if b {
        return error SubErr678("x");
    }
    return 1;
}

function run678() returns int {
    Options678 o = {};
    Extended678 e = {retries: 4};
    Shape678 s = new Square678();
    int|Err678 r = fail678(true);
    int k = r is SubErr678 ? 1 : 0;
    return configure678(retries = 5) + configure678(name = "x") + o.retries + extend678(1, total = 2)
        + e.retries + s.area() + k;
}

type Options679 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended679 record {|
    *Options679;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err679 distinct error;

type SubErr679 distinct Err679;

type Shape679 distinct object {
    function area() returns int;
};

class Square679 {
    *Shape679;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure679(*Options679 opts) returns int => opts.retries;

function extend679(int base, *Extended679 opts) returns int => base + opts.total;

function fail679(boolean b) returns int|Err679 {
    if b {
        return error SubErr679("x");
    }
    return 1;
}

function run679() returns int {
    Options679 o = {};
    Extended679 e = {retries: 4};
    Shape679 s = new Square679();
    int|Err679 r = fail679(true);
    int k = r is SubErr679 ? 1 : 0;
    return configure679(retries = 5) + configure679(name = "x") + o.retries + extend679(1, total = 2)
        + e.retries + s.area() + k;
}

type Options680 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended680 record {|
    *Options680;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err680 distinct error;

type SubErr680 distinct Err680;

type Shape680 distinct object {
    function area() returns int;
};

class Square680 {
    *Shape680;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure680(*Options680 opts) returns int => opts.retries;

function extend680(int base, *Extended680 opts) returns int => base + opts.total;

function fail680(boolean b) returns int|Err680 {
    if b {
        return error SubErr680("x");
    }
    return 1;
}

function run680() returns int {
    Options680 o = {};
    Extended680 e = {retries: 4};
    Shape680 s = new Square680();
    int|Err680 r = fail680(true);
    int k = r is SubErr680 ? 1 : 0;
    return configure680(retries = 5) + configure680(name = "x") + o.retries + extend680(1, total = 2)
        + e.retries + s.area() + k;
}

type Options681 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended681 record {|
    *Options681;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err681 distinct error;

type SubErr681 distinct Err681;

type Shape681 distinct object {
    function area() returns int;
};

class Square681 {
    *Shape681;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure681(*Options681 opts) returns int => opts.retries;

function extend681(int base, *Extended681 opts) returns int => base + opts.total;

function fail681(boolean b) returns int|Err681 {
    if b {
        return error SubErr681("x");
    }
    return 1;
}

function run681() returns int {
    Options681 o = {};
    Extended681 e = {retries: 4};
    Shape681 s = new Square681();
    int|Err681 r = fail681(true);
    int k = r is SubErr681 ? 1 : 0;
    return configure681(retries = 5) + configure681(name = "x") + o.retries + extend681(1, total = 2)
        + e.retries + s.area() + k;
}

type Options682 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended682 record {|
    *Options682;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err682 distinct error;

type SubErr682 distinct Err682;

type Shape682 distinct object {
    function area() returns int;
};

class Square682 {
    *Shape682;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure682(*Options682 opts) returns int => opts.retries;

function extend682(int base, *Extended682 opts) returns int => base + opts.total;

function fail682(boolean b) returns int|Err682 {
    if b {
        return error SubErr682("x");
    }
    return 1;
}

function run682() returns int {
    Options682 o = {};
    Extended682 e = {retries: 4};
    Shape682 s = new Square682();
    int|Err682 r = fail682(true);
    int k = r is SubErr682 ? 1 : 0;
    return configure682(retries = 5) + configure682(name = "x") + o.retries + extend682(1, total = 2)
        + e.retries + s.area() + k;
}

type Options683 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended683 record {|
    *Options683;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err683 distinct error;

type SubErr683 distinct Err683;

type Shape683 distinct object {
    function area() returns int;
};

class Square683 {
    *Shape683;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure683(*Options683 opts) returns int => opts.retries;

function extend683(int base, *Extended683 opts) returns int => base + opts.total;

function fail683(boolean b) returns int|Err683 {
    if b {
        return error SubErr683("x");
    }
    return 1;
}

function run683() returns int {
    Options683 o = {};
    Extended683 e = {retries: 4};
    Shape683 s = new Square683();
    int|Err683 r = fail683(true);
    int k = r is SubErr683 ? 1 : 0;
    return configure683(retries = 5) + configure683(name = "x") + o.retries + extend683(1, total = 2)
        + e.retries + s.area() + k;
}

type Options684 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended684 record {|
    *Options684;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err684 distinct error;

type SubErr684 distinct Err684;

type Shape684 distinct object {
    function area() returns int;
};

class Square684 {
    *Shape684;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure684(*Options684 opts) returns int => opts.retries;

function extend684(int base, *Extended684 opts) returns int => base + opts.total;

function fail684(boolean b) returns int|Err684 {
    if b {
        return error SubErr684("x");
    }
    return 1;
}

function run684() returns int {
    Options684 o = {};
    Extended684 e = {retries: 4};
    Shape684 s = new Square684();
    int|Err684 r = fail684(true);
    int k = r is SubErr684 ? 1 : 0;
    return configure684(retries = 5) + configure684(name = "x") + o.retries + extend684(1, total = 2)
        + e.retries + s.area() + k;
}

type Options685 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended685 record {|
    *Options685;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err685 distinct error;

type SubErr685 distinct Err685;

type Shape685 distinct object {
    function area() returns int;
};

class Square685 {
    *Shape685;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure685(*Options685 opts) returns int => opts.retries;

function extend685(int base, *Extended685 opts) returns int => base + opts.total;

function fail685(boolean b) returns int|Err685 {
    if b {
        return error SubErr685("x");
    }
    return 1;
}

function run685() returns int {
    Options685 o = {};
    Extended685 e = {retries: 4};
    Shape685 s = new Square685();
    int|Err685 r = fail685(true);
    int k = r is SubErr685 ? 1 : 0;
    return configure685(retries = 5) + configure685(name = "x") + o.retries + extend685(1, total = 2)
        + e.retries + s.area() + k;
}

type Options686 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended686 record {|
    *Options686;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err686 distinct error;

type SubErr686 distinct Err686;

type Shape686 distinct object {
    function area() returns int;
};

class Square686 {
    *Shape686;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure686(*Options686 opts) returns int => opts.retries;

function extend686(int base, *Extended686 opts) returns int => base + opts.total;

function fail686(boolean b) returns int|Err686 {
    if b {
        return error SubErr686("x");
    }
    return 1;
}

function run686() returns int {
    Options686 o = {};
    Extended686 e = {retries: 4};
    Shape686 s = new Square686();
    int|Err686 r = fail686(true);
    int k = r is SubErr686 ? 1 : 0;
    return configure686(retries = 5) + configure686(name = "x") + o.retries + extend686(1, total = 2)
        + e.retries + s.area() + k;
}

type Options687 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended687 record {|
    *Options687;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err687 distinct error;

type SubErr687 distinct Err687;

type Shape687 distinct object {
    function area() returns int;
};

class Square687 {
    *Shape687;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure687(*Options687 opts) returns int => opts.retries;

function extend687(int base, *Extended687 opts) returns int => base + opts.total;

function fail687(boolean b) returns int|Err687 {
    if b {
        return error SubErr687("x");
    }
    return 1;
}

function run687() returns int {
    Options687 o = {};
    Extended687 e = {retries: 4};
    Shape687 s = new Square687();
    int|Err687 r = fail687(true);
    int k = r is SubErr687 ? 1 : 0;
    return configure687(retries = 5) + configure687(name = "x") + o.retries + extend687(1, total = 2)
        + e.retries + s.area() + k;
}

type Options688 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended688 record {|
    *Options688;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err688 distinct error;

type SubErr688 distinct Err688;

type Shape688 distinct object {
    function area() returns int;
};

class Square688 {
    *Shape688;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure688(*Options688 opts) returns int => opts.retries;

function extend688(int base, *Extended688 opts) returns int => base + opts.total;

function fail688(boolean b) returns int|Err688 {
    if b {
        return error SubErr688("x");
    }
    return 1;
}

function run688() returns int {
    Options688 o = {};
    Extended688 e = {retries: 4};
    Shape688 s = new Square688();
    int|Err688 r = fail688(true);
    int k = r is SubErr688 ? 1 : 0;
    return configure688(retries = 5) + configure688(name = "x") + o.retries + extend688(1, total = 2)
        + e.retries + s.area() + k;
}

type Options689 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended689 record {|
    *Options689;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err689 distinct error;

type SubErr689 distinct Err689;

type Shape689 distinct object {
    function area() returns int;
};

class Square689 {
    *Shape689;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure689(*Options689 opts) returns int => opts.retries;

function extend689(int base, *Extended689 opts) returns int => base + opts.total;

function fail689(boolean b) returns int|Err689 {
    if b {
        return error SubErr689("x");
    }
    return 1;
}

function run689() returns int {
    Options689 o = {};
    Extended689 e = {retries: 4};
    Shape689 s = new Square689();
    int|Err689 r = fail689(true);
    int k = r is SubErr689 ? 1 : 0;
    return configure689(retries = 5) + configure689(name = "x") + o.retries + extend689(1, total = 2)
        + e.retries + s.area() + k;
}

type Options690 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended690 record {|
    *Options690;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err690 distinct error;

type SubErr690 distinct Err690;

type Shape690 distinct object {
    function area() returns int;
};

class Square690 {
    *Shape690;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure690(*Options690 opts) returns int => opts.retries;

function extend690(int base, *Extended690 opts) returns int => base + opts.total;

function fail690(boolean b) returns int|Err690 {
    if b {
        return error SubErr690("x");
    }
    return 1;
}

function run690() returns int {
    Options690 o = {};
    Extended690 e = {retries: 4};
    Shape690 s = new Square690();
    int|Err690 r = fail690(true);
    int k = r is SubErr690 ? 1 : 0;
    return configure690(retries = 5) + configure690(name = "x") + o.retries + extend690(1, total = 2)
        + e.retries + s.area() + k;
}

type Options691 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended691 record {|
    *Options691;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err691 distinct error;

type SubErr691 distinct Err691;

type Shape691 distinct object {
    function area() returns int;
};

class Square691 {
    *Shape691;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure691(*Options691 opts) returns int => opts.retries;

function extend691(int base, *Extended691 opts) returns int => base + opts.total;

function fail691(boolean b) returns int|Err691 {
    if b {
        return error SubErr691("x");
    }
    return 1;
}

function run691() returns int {
    Options691 o = {};
    Extended691 e = {retries: 4};
    Shape691 s = new Square691();
    int|Err691 r = fail691(true);
    int k = r is SubErr691 ? 1 : 0;
    return configure691(retries = 5) + configure691(name = "x") + o.retries + extend691(1, total = 2)
        + e.retries + s.area() + k;
}

type Options692 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended692 record {|
    *Options692;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err692 distinct error;

type SubErr692 distinct Err692;

type Shape692 distinct object {
    function area() returns int;
};

class Square692 {
    *Shape692;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure692(*Options692 opts) returns int => opts.retries;

function extend692(int base, *Extended692 opts) returns int => base + opts.total;

function fail692(boolean b) returns int|Err692 {
    if b {
        return error SubErr692("x");
    }
    return 1;
}

function run692() returns int {
    Options692 o = {};
    Extended692 e = {retries: 4};
    Shape692 s = new Square692();
    int|Err692 r = fail692(true);
    int k = r is SubErr692 ? 1 : 0;
    return configure692(retries = 5) + configure692(name = "x") + o.retries + extend692(1, total = 2)
        + e.retries + s.area() + k;
}

type Options693 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended693 record {|
    *Options693;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err693 distinct error;

type SubErr693 distinct Err693;

type Shape693 distinct object {
    function area() returns int;
};

class Square693 {
    *Shape693;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure693(*Options693 opts) returns int => opts.retries;

function extend693(int base, *Extended693 opts) returns int => base + opts.total;

function fail693(boolean b) returns int|Err693 {
    if b {
        return error SubErr693("x");
    }
    return 1;
}

function run693() returns int {
    Options693 o = {};
    Extended693 e = {retries: 4};
    Shape693 s = new Square693();
    int|Err693 r = fail693(true);
    int k = r is SubErr693 ? 1 : 0;
    return configure693(retries = 5) + configure693(name = "x") + o.retries + extend693(1, total = 2)
        + e.retries + s.area() + k;
}

type Options694 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended694 record {|
    *Options694;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err694 distinct error;

type SubErr694 distinct Err694;

type Shape694 distinct object {
    function area() returns int;
};

class Square694 {
    *Shape694;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure694(*Options694 opts) returns int => opts.retries;

function extend694(int base, *Extended694 opts) returns int => base + opts.total;

function fail694(boolean b) returns int|Err694 {
    if b {
        return error SubErr694("x");
    }
    return 1;
}

function run694() returns int {
    Options694 o = {};
    Extended694 e = {retries: 4};
    Shape694 s = new Square694();
    int|Err694 r = fail694(true);
    int k = r is SubErr694 ? 1 : 0;
    return configure694(retries = 5) + configure694(name = "x") + o.retries + extend694(1, total = 2)
        + e.retries + s.area() + k;
}

type Options695 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended695 record {|
    *Options695;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err695 distinct error;

type SubErr695 distinct Err695;

type Shape695 distinct object {
    function area() returns int;
};

class Square695 {
    *Shape695;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure695(*Options695 opts) returns int => opts.retries;

function extend695(int base, *Extended695 opts) returns int => base + opts.total;

function fail695(boolean b) returns int|Err695 {
    if b {
        return error SubErr695("x");
    }
    return 1;
}

function run695() returns int {
    Options695 o = {};
    Extended695 e = {retries: 4};
    Shape695 s = new Square695();
    int|Err695 r = fail695(true);
    int k = r is SubErr695 ? 1 : 0;
    return configure695(retries = 5) + configure695(name = "x") + o.retries + extend695(1, total = 2)
        + e.retries + s.area() + k;
}

type Options696 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended696 record {|
    *Options696;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err696 distinct error;

type SubErr696 distinct Err696;

type Shape696 distinct object {
    function area() returns int;
};

class Square696 {
    *Shape696;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure696(*Options696 opts) returns int => opts.retries;

function extend696(int base, *Extended696 opts) returns int => base + opts.total;

function fail696(boolean b) returns int|Err696 {
    if b {
        return error SubErr696("x");
    }
    return 1;
}

function run696() returns int {
    Options696 o = {};
    Extended696 e = {retries: 4};
    Shape696 s = new Square696();
    int|Err696 r = fail696(true);
    int k = r is SubErr696 ? 1 : 0;
    return configure696(retries = 5) + configure696(name = "x") + o.retries + extend696(1, total = 2)
        + e.retries + s.area() + k;
}

type Options697 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended697 record {|
    *Options697;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err697 distinct error;

type SubErr697 distinct Err697;

type Shape697 distinct object {
    function area() returns int;
};

class Square697 {
    *Shape697;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure697(*Options697 opts) returns int => opts.retries;

function extend697(int base, *Extended697 opts) returns int => base + opts.total;

function fail697(boolean b) returns int|Err697 {
    if b {
        return error SubErr697("x");
    }
    return 1;
}

function run697() returns int {
    Options697 o = {};
    Extended697 e = {retries: 4};
    Shape697 s = new Square697();
    int|Err697 r = fail697(true);
    int k = r is SubErr697 ? 1 : 0;
    return configure697(retries = 5) + configure697(name = "x") + o.retries + extend697(1, total = 2)
        + e.retries + s.area() + k;
}

type Options698 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended698 record {|
    *Options698;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err698 distinct error;

type SubErr698 distinct Err698;

type Shape698 distinct object {
    function area() returns int;
};

class Square698 {
    *Shape698;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure698(*Options698 opts) returns int => opts.retries;

function extend698(int base, *Extended698 opts) returns int => base + opts.total;

function fail698(boolean b) returns int|Err698 {
    if b {
        return error SubErr698("x");
    }
    return 1;
}

function run698() returns int {
    Options698 o = {};
    Extended698 e = {retries: 4};
    Shape698 s = new Square698();
    int|Err698 r = fail698(true);
    int k = r is SubErr698 ? 1 : 0;
    return configure698(retries = 5) + configure698(name = "x") + o.retries + extend698(1, total = 2)
        + e.retries + s.area() + k;
}

type Options699 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended699 record {|
    *Options699;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err699 distinct error;

type SubErr699 distinct Err699;

type Shape699 distinct object {
    function area() returns int;
};

class Square699 {
    *Shape699;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure699(*Options699 opts) returns int => opts.retries;

function extend699(int base, *Extended699 opts) returns int => base + opts.total;

function fail699(boolean b) returns int|Err699 {
    if b {
        return error SubErr699("x");
    }
    return 1;
}

function run699() returns int {
    Options699 o = {};
    Extended699 e = {retries: 4};
    Shape699 s = new Square699();
    int|Err699 r = fail699(true);
    int k = r is SubErr699 ? 1 : 0;
    return configure699(retries = 5) + configure699(name = "x") + o.retries + extend699(1, total = 2)
        + e.retries + s.area() + k;
}

type Options700 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended700 record {|
    *Options700;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err700 distinct error;

type SubErr700 distinct Err700;

type Shape700 distinct object {
    function area() returns int;
};

class Square700 {
    *Shape700;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure700(*Options700 opts) returns int => opts.retries;

function extend700(int base, *Extended700 opts) returns int => base + opts.total;

function fail700(boolean b) returns int|Err700 {
    if b {
        return error SubErr700("x");
    }
    return 1;
}

function run700() returns int {
    Options700 o = {};
    Extended700 e = {retries: 4};
    Shape700 s = new Square700();
    int|Err700 r = fail700(true);
    int k = r is SubErr700 ? 1 : 0;
    return configure700(retries = 5) + configure700(name = "x") + o.retries + extend700(1, total = 2)
        + e.retries + s.area() + k;
}

type Options701 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended701 record {|
    *Options701;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err701 distinct error;

type SubErr701 distinct Err701;

type Shape701 distinct object {
    function area() returns int;
};

class Square701 {
    *Shape701;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure701(*Options701 opts) returns int => opts.retries;

function extend701(int base, *Extended701 opts) returns int => base + opts.total;

function fail701(boolean b) returns int|Err701 {
    if b {
        return error SubErr701("x");
    }
    return 1;
}

function run701() returns int {
    Options701 o = {};
    Extended701 e = {retries: 4};
    Shape701 s = new Square701();
    int|Err701 r = fail701(true);
    int k = r is SubErr701 ? 1 : 0;
    return configure701(retries = 5) + configure701(name = "x") + o.retries + extend701(1, total = 2)
        + e.retries + s.area() + k;
}

type Options702 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended702 record {|
    *Options702;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err702 distinct error;

type SubErr702 distinct Err702;

type Shape702 distinct object {
    function area() returns int;
};

class Square702 {
    *Shape702;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure702(*Options702 opts) returns int => opts.retries;

function extend702(int base, *Extended702 opts) returns int => base + opts.total;

function fail702(boolean b) returns int|Err702 {
    if b {
        return error SubErr702("x");
    }
    return 1;
}

function run702() returns int {
    Options702 o = {};
    Extended702 e = {retries: 4};
    Shape702 s = new Square702();
    int|Err702 r = fail702(true);
    int k = r is SubErr702 ? 1 : 0;
    return configure702(retries = 5) + configure702(name = "x") + o.retries + extend702(1, total = 2)
        + e.retries + s.area() + k;
}

type Options703 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended703 record {|
    *Options703;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err703 distinct error;

type SubErr703 distinct Err703;

type Shape703 distinct object {
    function area() returns int;
};

class Square703 {
    *Shape703;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure703(*Options703 opts) returns int => opts.retries;

function extend703(int base, *Extended703 opts) returns int => base + opts.total;

function fail703(boolean b) returns int|Err703 {
    if b {
        return error SubErr703("x");
    }
    return 1;
}

function run703() returns int {
    Options703 o = {};
    Extended703 e = {retries: 4};
    Shape703 s = new Square703();
    int|Err703 r = fail703(true);
    int k = r is SubErr703 ? 1 : 0;
    return configure703(retries = 5) + configure703(name = "x") + o.retries + extend703(1, total = 2)
        + e.retries + s.area() + k;
}

type Options704 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended704 record {|
    *Options704;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err704 distinct error;

type SubErr704 distinct Err704;

type Shape704 distinct object {
    function area() returns int;
};

class Square704 {
    *Shape704;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure704(*Options704 opts) returns int => opts.retries;

function extend704(int base, *Extended704 opts) returns int => base + opts.total;

function fail704(boolean b) returns int|Err704 {
    if b {
        return error SubErr704("x");
    }
    return 1;
}

function run704() returns int {
    Options704 o = {};
    Extended704 e = {retries: 4};
    Shape704 s = new Square704();
    int|Err704 r = fail704(true);
    int k = r is SubErr704 ? 1 : 0;
    return configure704(retries = 5) + configure704(name = "x") + o.retries + extend704(1, total = 2)
        + e.retries + s.area() + k;
}

type Options705 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended705 record {|
    *Options705;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err705 distinct error;

type SubErr705 distinct Err705;

type Shape705 distinct object {
    function area() returns int;
};

class Square705 {
    *Shape705;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure705(*Options705 opts) returns int => opts.retries;

function extend705(int base, *Extended705 opts) returns int => base + opts.total;

function fail705(boolean b) returns int|Err705 {
    if b {
        return error SubErr705("x");
    }
    return 1;
}

function run705() returns int {
    Options705 o = {};
    Extended705 e = {retries: 4};
    Shape705 s = new Square705();
    int|Err705 r = fail705(true);
    int k = r is SubErr705 ? 1 : 0;
    return configure705(retries = 5) + configure705(name = "x") + o.retries + extend705(1, total = 2)
        + e.retries + s.area() + k;
}

type Options706 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended706 record {|
    *Options706;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err706 distinct error;

type SubErr706 distinct Err706;

type Shape706 distinct object {
    function area() returns int;
};

class Square706 {
    *Shape706;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure706(*Options706 opts) returns int => opts.retries;

function extend706(int base, *Extended706 opts) returns int => base + opts.total;

function fail706(boolean b) returns int|Err706 {
    if b {
        return error SubErr706("x");
    }
    return 1;
}

function run706() returns int {
    Options706 o = {};
    Extended706 e = {retries: 4};
    Shape706 s = new Square706();
    int|Err706 r = fail706(true);
    int k = r is SubErr706 ? 1 : 0;
    return configure706(retries = 5) + configure706(name = "x") + o.retries + extend706(1, total = 2)
        + e.retries + s.area() + k;
}

type Options707 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended707 record {|
    *Options707;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err707 distinct error;

type SubErr707 distinct Err707;

type Shape707 distinct object {
    function area() returns int;
};

class Square707 {
    *Shape707;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure707(*Options707 opts) returns int => opts.retries;

function extend707(int base, *Extended707 opts) returns int => base + opts.total;

function fail707(boolean b) returns int|Err707 {
    if b {
        return error SubErr707("x");
    }
    return 1;
}

function run707() returns int {
    Options707 o = {};
    Extended707 e = {retries: 4};
    Shape707 s = new Square707();
    int|Err707 r = fail707(true);
    int k = r is SubErr707 ? 1 : 0;
    return configure707(retries = 5) + configure707(name = "x") + o.retries + extend707(1, total = 2)
        + e.retries + s.area() + k;
}

type Options708 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended708 record {|
    *Options708;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err708 distinct error;

type SubErr708 distinct Err708;

type Shape708 distinct object {
    function area() returns int;
};

class Square708 {
    *Shape708;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure708(*Options708 opts) returns int => opts.retries;

function extend708(int base, *Extended708 opts) returns int => base + opts.total;

function fail708(boolean b) returns int|Err708 {
    if b {
        return error SubErr708("x");
    }
    return 1;
}

function run708() returns int {
    Options708 o = {};
    Extended708 e = {retries: 4};
    Shape708 s = new Square708();
    int|Err708 r = fail708(true);
    int k = r is SubErr708 ? 1 : 0;
    return configure708(retries = 5) + configure708(name = "x") + o.retries + extend708(1, total = 2)
        + e.retries + s.area() + k;
}

type Options709 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended709 record {|
    *Options709;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err709 distinct error;

type SubErr709 distinct Err709;

type Shape709 distinct object {
    function area() returns int;
};

class Square709 {
    *Shape709;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure709(*Options709 opts) returns int => opts.retries;

function extend709(int base, *Extended709 opts) returns int => base + opts.total;

function fail709(boolean b) returns int|Err709 {
    if b {
        return error SubErr709("x");
    }
    return 1;
}

function run709() returns int {
    Options709 o = {};
    Extended709 e = {retries: 4};
    Shape709 s = new Square709();
    int|Err709 r = fail709(true);
    int k = r is SubErr709 ? 1 : 0;
    return configure709(retries = 5) + configure709(name = "x") + o.retries + extend709(1, total = 2)
        + e.retries + s.area() + k;
}

type Options710 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended710 record {|
    *Options710;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err710 distinct error;

type SubErr710 distinct Err710;

type Shape710 distinct object {
    function area() returns int;
};

class Square710 {
    *Shape710;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure710(*Options710 opts) returns int => opts.retries;

function extend710(int base, *Extended710 opts) returns int => base + opts.total;

function fail710(boolean b) returns int|Err710 {
    if b {
        return error SubErr710("x");
    }
    return 1;
}

function run710() returns int {
    Options710 o = {};
    Extended710 e = {retries: 4};
    Shape710 s = new Square710();
    int|Err710 r = fail710(true);
    int k = r is SubErr710 ? 1 : 0;
    return configure710(retries = 5) + configure710(name = "x") + o.retries + extend710(1, total = 2)
        + e.retries + s.area() + k;
}

type Options711 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended711 record {|
    *Options711;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err711 distinct error;

type SubErr711 distinct Err711;

type Shape711 distinct object {
    function area() returns int;
};

class Square711 {
    *Shape711;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure711(*Options711 opts) returns int => opts.retries;

function extend711(int base, *Extended711 opts) returns int => base + opts.total;

function fail711(boolean b) returns int|Err711 {
    if b {
        return error SubErr711("x");
    }
    return 1;
}

function run711() returns int {
    Options711 o = {};
    Extended711 e = {retries: 4};
    Shape711 s = new Square711();
    int|Err711 r = fail711(true);
    int k = r is SubErr711 ? 1 : 0;
    return configure711(retries = 5) + configure711(name = "x") + o.retries + extend711(1, total = 2)
        + e.retries + s.area() + k;
}

type Options712 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended712 record {|
    *Options712;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err712 distinct error;

type SubErr712 distinct Err712;

type Shape712 distinct object {
    function area() returns int;
};

class Square712 {
    *Shape712;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure712(*Options712 opts) returns int => opts.retries;

function extend712(int base, *Extended712 opts) returns int => base + opts.total;

function fail712(boolean b) returns int|Err712 {
    if b {
        return error SubErr712("x");
    }
    return 1;
}

function run712() returns int {
    Options712 o = {};
    Extended712 e = {retries: 4};
    Shape712 s = new Square712();
    int|Err712 r = fail712(true);
    int k = r is SubErr712 ? 1 : 0;
    return configure712(retries = 5) + configure712(name = "x") + o.retries + extend712(1, total = 2)
        + e.retries + s.area() + k;
}

type Options713 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended713 record {|
    *Options713;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err713 distinct error;

type SubErr713 distinct Err713;

type Shape713 distinct object {
    function area() returns int;
};

class Square713 {
    *Shape713;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure713(*Options713 opts) returns int => opts.retries;

function extend713(int base, *Extended713 opts) returns int => base + opts.total;

function fail713(boolean b) returns int|Err713 {
    if b {
        return error SubErr713("x");
    }
    return 1;
}

function run713() returns int {
    Options713 o = {};
    Extended713 e = {retries: 4};
    Shape713 s = new Square713();
    int|Err713 r = fail713(true);
    int k = r is SubErr713 ? 1 : 0;
    return configure713(retries = 5) + configure713(name = "x") + o.retries + extend713(1, total = 2)
        + e.retries + s.area() + k;
}

type Options714 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended714 record {|
    *Options714;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err714 distinct error;

type SubErr714 distinct Err714;

type Shape714 distinct object {
    function area() returns int;
};

class Square714 {
    *Shape714;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure714(*Options714 opts) returns int => opts.retries;

function extend714(int base, *Extended714 opts) returns int => base + opts.total;

function fail714(boolean b) returns int|Err714 {
    if b {
        return error SubErr714("x");
    }
    return 1;
}

function run714() returns int {
    Options714 o = {};
    Extended714 e = {retries: 4};
    Shape714 s = new Square714();
    int|Err714 r = fail714(true);
    int k = r is SubErr714 ? 1 : 0;
    return configure714(retries = 5) + configure714(name = "x") + o.retries + extend714(1, total = 2)
        + e.retries + s.area() + k;
}

type Options715 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended715 record {|
    *Options715;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err715 distinct error;

type SubErr715 distinct Err715;

type Shape715 distinct object {
    function area() returns int;
};

class Square715 {
    *Shape715;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure715(*Options715 opts) returns int => opts.retries;

function extend715(int base, *Extended715 opts) returns int => base + opts.total;

function fail715(boolean b) returns int|Err715 {
    if b {
        return error SubErr715("x");
    }
    return 1;
}

function run715() returns int {
    Options715 o = {};
    Extended715 e = {retries: 4};
    Shape715 s = new Square715();
    int|Err715 r = fail715(true);
    int k = r is SubErr715 ? 1 : 0;
    return configure715(retries = 5) + configure715(name = "x") + o.retries + extend715(1, total = 2)
        + e.retries + s.area() + k;
}

type Options716 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended716 record {|
    *Options716;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err716 distinct error;

type SubErr716 distinct Err716;

type Shape716 distinct object {
    function area() returns int;
};

class Square716 {
    *Shape716;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure716(*Options716 opts) returns int => opts.retries;

function extend716(int base, *Extended716 opts) returns int => base + opts.total;

function fail716(boolean b) returns int|Err716 {
    if b {
        return error SubErr716("x");
    }
    return 1;
}

function run716() returns int {
    Options716 o = {};
    Extended716 e = {retries: 4};
    Shape716 s = new Square716();
    int|Err716 r = fail716(true);
    int k = r is SubErr716 ? 1 : 0;
    return configure716(retries = 5) + configure716(name = "x") + o.retries + extend716(1, total = 2)
        + e.retries + s.area() + k;
}

type Options717 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended717 record {|
    *Options717;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err717 distinct error;

type SubErr717 distinct Err717;

type Shape717 distinct object {
    function area() returns int;
};

class Square717 {
    *Shape717;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure717(*Options717 opts) returns int => opts.retries;

function extend717(int base, *Extended717 opts) returns int => base + opts.total;

function fail717(boolean b) returns int|Err717 {
    if b {
        return error SubErr717("x");
    }
    return 1;
}

function run717() returns int {
    Options717 o = {};
    Extended717 e = {retries: 4};
    Shape717 s = new Square717();
    int|Err717 r = fail717(true);
    int k = r is SubErr717 ? 1 : 0;
    return configure717(retries = 5) + configure717(name = "x") + o.retries + extend717(1, total = 2)
        + e.retries + s.area() + k;
}

type Options718 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended718 record {|
    *Options718;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err718 distinct error;

type SubErr718 distinct Err718;

type Shape718 distinct object {
    function area() returns int;
};

class Square718 {
    *Shape718;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure718(*Options718 opts) returns int => opts.retries;

function extend718(int base, *Extended718 opts) returns int => base + opts.total;

function fail718(boolean b) returns int|Err718 {
    if b {
        return error SubErr718("x");
    }
    return 1;
}

function run718() returns int {
    Options718 o = {};
    Extended718 e = {retries: 4};
    Shape718 s = new Square718();
    int|Err718 r = fail718(true);
    int k = r is SubErr718 ? 1 : 0;
    return configure718(retries = 5) + configure718(name = "x") + o.retries + extend718(1, total = 2)
        + e.retries + s.area() + k;
}

type Options719 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended719 record {|
    *Options719;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err719 distinct error;

type SubErr719 distinct Err719;

type Shape719 distinct object {
    function area() returns int;
};

class Square719 {
    *Shape719;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure719(*Options719 opts) returns int => opts.retries;

function extend719(int base, *Extended719 opts) returns int => base + opts.total;

function fail719(boolean b) returns int|Err719 {
    if b {
        return error SubErr719("x");
    }
    return 1;
}

function run719() returns int {
    Options719 o = {};
    Extended719 e = {retries: 4};
    Shape719 s = new Square719();
    int|Err719 r = fail719(true);
    int k = r is SubErr719 ? 1 : 0;
    return configure719(retries = 5) + configure719(name = "x") + o.retries + extend719(1, total = 2)
        + e.retries + s.area() + k;
}

type Options720 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended720 record {|
    *Options720;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err720 distinct error;

type SubErr720 distinct Err720;

type Shape720 distinct object {
    function area() returns int;
};

class Square720 {
    *Shape720;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure720(*Options720 opts) returns int => opts.retries;

function extend720(int base, *Extended720 opts) returns int => base + opts.total;

function fail720(boolean b) returns int|Err720 {
    if b {
        return error SubErr720("x");
    }
    return 1;
}

function run720() returns int {
    Options720 o = {};
    Extended720 e = {retries: 4};
    Shape720 s = new Square720();
    int|Err720 r = fail720(true);
    int k = r is SubErr720 ? 1 : 0;
    return configure720(retries = 5) + configure720(name = "x") + o.retries + extend720(1, total = 2)
        + e.retries + s.area() + k;
}

type Options721 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended721 record {|
    *Options721;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err721 distinct error;

type SubErr721 distinct Err721;

type Shape721 distinct object {
    function area() returns int;
};

class Square721 {
    *Shape721;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure721(*Options721 opts) returns int => opts.retries;

function extend721(int base, *Extended721 opts) returns int => base + opts.total;

function fail721(boolean b) returns int|Err721 {
    if b {
        return error SubErr721("x");
    }
    return 1;
}

function run721() returns int {
    Options721 o = {};
    Extended721 e = {retries: 4};
    Shape721 s = new Square721();
    int|Err721 r = fail721(true);
    int k = r is SubErr721 ? 1 : 0;
    return configure721(retries = 5) + configure721(name = "x") + o.retries + extend721(1, total = 2)
        + e.retries + s.area() + k;
}

type Options722 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended722 record {|
    *Options722;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err722 distinct error;

type SubErr722 distinct Err722;

type Shape722 distinct object {
    function area() returns int;
};

class Square722 {
    *Shape722;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure722(*Options722 opts) returns int => opts.retries;

function extend722(int base, *Extended722 opts) returns int => base + opts.total;

function fail722(boolean b) returns int|Err722 {
    if b {
        return error SubErr722("x");
    }
    return 1;
}

function run722() returns int {
    Options722 o = {};
    Extended722 e = {retries: 4};
    Shape722 s = new Square722();
    int|Err722 r = fail722(true);
    int k = r is SubErr722 ? 1 : 0;
    return configure722(retries = 5) + configure722(name = "x") + o.retries + extend722(1, total = 2)
        + e.retries + s.area() + k;
}

type Options723 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended723 record {|
    *Options723;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err723 distinct error;

type SubErr723 distinct Err723;

type Shape723 distinct object {
    function area() returns int;
};

class Square723 {
    *Shape723;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure723(*Options723 opts) returns int => opts.retries;

function extend723(int base, *Extended723 opts) returns int => base + opts.total;

function fail723(boolean b) returns int|Err723 {
    if b {
        return error SubErr723("x");
    }
    return 1;
}

function run723() returns int {
    Options723 o = {};
    Extended723 e = {retries: 4};
    Shape723 s = new Square723();
    int|Err723 r = fail723(true);
    int k = r is SubErr723 ? 1 : 0;
    return configure723(retries = 5) + configure723(name = "x") + o.retries + extend723(1, total = 2)
        + e.retries + s.area() + k;
}

type Options724 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended724 record {|
    *Options724;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err724 distinct error;

type SubErr724 distinct Err724;

type Shape724 distinct object {
    function area() returns int;
};

class Square724 {
    *Shape724;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure724(*Options724 opts) returns int => opts.retries;

function extend724(int base, *Extended724 opts) returns int => base + opts.total;

function fail724(boolean b) returns int|Err724 {
    if b {
        return error SubErr724("x");
    }
    return 1;
}

function run724() returns int {
    Options724 o = {};
    Extended724 e = {retries: 4};
    Shape724 s = new Square724();
    int|Err724 r = fail724(true);
    int k = r is SubErr724 ? 1 : 0;
    return configure724(retries = 5) + configure724(name = "x") + o.retries + extend724(1, total = 2)
        + e.retries + s.area() + k;
}

type Options725 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended725 record {|
    *Options725;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err725 distinct error;

type SubErr725 distinct Err725;

type Shape725 distinct object {
    function area() returns int;
};

class Square725 {
    *Shape725;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure725(*Options725 opts) returns int => opts.retries;

function extend725(int base, *Extended725 opts) returns int => base + opts.total;

function fail725(boolean b) returns int|Err725 {
    if b {
        return error SubErr725("x");
    }
    return 1;
}

function run725() returns int {
    Options725 o = {};
    Extended725 e = {retries: 4};
    Shape725 s = new Square725();
    int|Err725 r = fail725(true);
    int k = r is SubErr725 ? 1 : 0;
    return configure725(retries = 5) + configure725(name = "x") + o.retries + extend725(1, total = 2)
        + e.retries + s.area() + k;
}

type Options726 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended726 record {|
    *Options726;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err726 distinct error;

type SubErr726 distinct Err726;

type Shape726 distinct object {
    function area() returns int;
};

class Square726 {
    *Shape726;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure726(*Options726 opts) returns int => opts.retries;

function extend726(int base, *Extended726 opts) returns int => base + opts.total;

function fail726(boolean b) returns int|Err726 {
    if b {
        return error SubErr726("x");
    }
    return 1;
}

function run726() returns int {
    Options726 o = {};
    Extended726 e = {retries: 4};
    Shape726 s = new Square726();
    int|Err726 r = fail726(true);
    int k = r is SubErr726 ? 1 : 0;
    return configure726(retries = 5) + configure726(name = "x") + o.retries + extend726(1, total = 2)
        + e.retries + s.area() + k;
}

type Options727 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended727 record {|
    *Options727;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err727 distinct error;

type SubErr727 distinct Err727;

type Shape727 distinct object {
    function area() returns int;
};

class Square727 {
    *Shape727;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure727(*Options727 opts) returns int => opts.retries;

function extend727(int base, *Extended727 opts) returns int => base + opts.total;

function fail727(boolean b) returns int|Err727 {
    if b {
        return error SubErr727("x");
    }
    return 1;
}

function run727() returns int {
    Options727 o = {};
    Extended727 e = {retries: 4};
    Shape727 s = new Square727();
    int|Err727 r = fail727(true);
    int k = r is SubErr727 ? 1 : 0;
    return configure727(retries = 5) + configure727(name = "x") + o.retries + extend727(1, total = 2)
        + e.retries + s.area() + k;
}

type Options728 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended728 record {|
    *Options728;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err728 distinct error;

type SubErr728 distinct Err728;

type Shape728 distinct object {
    function area() returns int;
};

class Square728 {
    *Shape728;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure728(*Options728 opts) returns int => opts.retries;

function extend728(int base, *Extended728 opts) returns int => base + opts.total;

function fail728(boolean b) returns int|Err728 {
    if b {
        return error SubErr728("x");
    }
    return 1;
}

function run728() returns int {
    Options728 o = {};
    Extended728 e = {retries: 4};
    Shape728 s = new Square728();
    int|Err728 r = fail728(true);
    int k = r is SubErr728 ? 1 : 0;
    return configure728(retries = 5) + configure728(name = "x") + o.retries + extend728(1, total = 2)
        + e.retries + s.area() + k;
}

type Options729 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended729 record {|
    *Options729;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err729 distinct error;

type SubErr729 distinct Err729;

type Shape729 distinct object {
    function area() returns int;
};

class Square729 {
    *Shape729;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure729(*Options729 opts) returns int => opts.retries;

function extend729(int base, *Extended729 opts) returns int => base + opts.total;

function fail729(boolean b) returns int|Err729 {
    if b {
        return error SubErr729("x");
    }
    return 1;
}

function run729() returns int {
    Options729 o = {};
    Extended729 e = {retries: 4};
    Shape729 s = new Square729();
    int|Err729 r = fail729(true);
    int k = r is SubErr729 ? 1 : 0;
    return configure729(retries = 5) + configure729(name = "x") + o.retries + extend729(1, total = 2)
        + e.retries + s.area() + k;
}

type Options730 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended730 record {|
    *Options730;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err730 distinct error;

type SubErr730 distinct Err730;

type Shape730 distinct object {
    function area() returns int;
};

class Square730 {
    *Shape730;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure730(*Options730 opts) returns int => opts.retries;

function extend730(int base, *Extended730 opts) returns int => base + opts.total;

function fail730(boolean b) returns int|Err730 {
    if b {
        return error SubErr730("x");
    }
    return 1;
}

function run730() returns int {
    Options730 o = {};
    Extended730 e = {retries: 4};
    Shape730 s = new Square730();
    int|Err730 r = fail730(true);
    int k = r is SubErr730 ? 1 : 0;
    return configure730(retries = 5) + configure730(name = "x") + o.retries + extend730(1, total = 2)
        + e.retries + s.area() + k;
}

type Options731 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended731 record {|
    *Options731;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err731 distinct error;

type SubErr731 distinct Err731;

type Shape731 distinct object {
    function area() returns int;
};

class Square731 {
    *Shape731;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure731(*Options731 opts) returns int => opts.retries;

function extend731(int base, *Extended731 opts) returns int => base + opts.total;

function fail731(boolean b) returns int|Err731 {
    if b {
        return error SubErr731("x");
    }
    return 1;
}

function run731() returns int {
    Options731 o = {};
    Extended731 e = {retries: 4};
    Shape731 s = new Square731();
    int|Err731 r = fail731(true);
    int k = r is SubErr731 ? 1 : 0;
    return configure731(retries = 5) + configure731(name = "x") + o.retries + extend731(1, total = 2)
        + e.retries + s.area() + k;
}

type Options732 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended732 record {|
    *Options732;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err732 distinct error;

type SubErr732 distinct Err732;

type Shape732 distinct object {
    function area() returns int;
};

class Square732 {
    *Shape732;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure732(*Options732 opts) returns int => opts.retries;

function extend732(int base, *Extended732 opts) returns int => base + opts.total;

function fail732(boolean b) returns int|Err732 {
    if b {
        return error SubErr732("x");
    }
    return 1;
}

function run732() returns int {
    Options732 o = {};
    Extended732 e = {retries: 4};
    Shape732 s = new Square732();
    int|Err732 r = fail732(true);
    int k = r is SubErr732 ? 1 : 0;
    return configure732(retries = 5) + configure732(name = "x") + o.retries + extend732(1, total = 2)
        + e.retries + s.area() + k;
}

type Options733 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended733 record {|
    *Options733;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err733 distinct error;

type SubErr733 distinct Err733;

type Shape733 distinct object {
    function area() returns int;
};

class Square733 {
    *Shape733;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure733(*Options733 opts) returns int => opts.retries;

function extend733(int base, *Extended733 opts) returns int => base + opts.total;

function fail733(boolean b) returns int|Err733 {
    if b {
        return error SubErr733("x");
    }
    return 1;
}

function run733() returns int {
    Options733 o = {};
    Extended733 e = {retries: 4};
    Shape733 s = new Square733();
    int|Err733 r = fail733(true);
    int k = r is SubErr733 ? 1 : 0;
    return configure733(retries = 5) + configure733(name = "x") + o.retries + extend733(1, total = 2)
        + e.retries + s.area() + k;
}

type Options734 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended734 record {|
    *Options734;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err734 distinct error;

type SubErr734 distinct Err734;

type Shape734 distinct object {
    function area() returns int;
};

class Square734 {
    *Shape734;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure734(*Options734 opts) returns int => opts.retries;

function extend734(int base, *Extended734 opts) returns int => base + opts.total;

function fail734(boolean b) returns int|Err734 {
    if b {
        return error SubErr734("x");
    }
    return 1;
}

function run734() returns int {
    Options734 o = {};
    Extended734 e = {retries: 4};
    Shape734 s = new Square734();
    int|Err734 r = fail734(true);
    int k = r is SubErr734 ? 1 : 0;
    return configure734(retries = 5) + configure734(name = "x") + o.retries + extend734(1, total = 2)
        + e.retries + s.area() + k;
}

type Options735 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended735 record {|
    *Options735;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err735 distinct error;

type SubErr735 distinct Err735;

type Shape735 distinct object {
    function area() returns int;
};

class Square735 {
    *Shape735;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure735(*Options735 opts) returns int => opts.retries;

function extend735(int base, *Extended735 opts) returns int => base + opts.total;

function fail735(boolean b) returns int|Err735 {
    if b {
        return error SubErr735("x");
    }
    return 1;
}

function run735() returns int {
    Options735 o = {};
    Extended735 e = {retries: 4};
    Shape735 s = new Square735();
    int|Err735 r = fail735(true);
    int k = r is SubErr735 ? 1 : 0;
    return configure735(retries = 5) + configure735(name = "x") + o.retries + extend735(1, total = 2)
        + e.retries + s.area() + k;
}

type Options736 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended736 record {|
    *Options736;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err736 distinct error;

type SubErr736 distinct Err736;

type Shape736 distinct object {
    function area() returns int;
};

class Square736 {
    *Shape736;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure736(*Options736 opts) returns int => opts.retries;

function extend736(int base, *Extended736 opts) returns int => base + opts.total;

function fail736(boolean b) returns int|Err736 {
    if b {
        return error SubErr736("x");
    }
    return 1;
}

function run736() returns int {
    Options736 o = {};
    Extended736 e = {retries: 4};
    Shape736 s = new Square736();
    int|Err736 r = fail736(true);
    int k = r is SubErr736 ? 1 : 0;
    return configure736(retries = 5) + configure736(name = "x") + o.retries + extend736(1, total = 2)
        + e.retries + s.area() + k;
}

type Options737 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended737 record {|
    *Options737;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err737 distinct error;

type SubErr737 distinct Err737;

type Shape737 distinct object {
    function area() returns int;
};

class Square737 {
    *Shape737;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure737(*Options737 opts) returns int => opts.retries;

function extend737(int base, *Extended737 opts) returns int => base + opts.total;

function fail737(boolean b) returns int|Err737 {
    if b {
        return error SubErr737("x");
    }
    return 1;
}

function run737() returns int {
    Options737 o = {};
    Extended737 e = {retries: 4};
    Shape737 s = new Square737();
    int|Err737 r = fail737(true);
    int k = r is SubErr737 ? 1 : 0;
    return configure737(retries = 5) + configure737(name = "x") + o.retries + extend737(1, total = 2)
        + e.retries + s.area() + k;
}

type Options738 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended738 record {|
    *Options738;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err738 distinct error;

type SubErr738 distinct Err738;

type Shape738 distinct object {
    function area() returns int;
};

class Square738 {
    *Shape738;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure738(*Options738 opts) returns int => opts.retries;

function extend738(int base, *Extended738 opts) returns int => base + opts.total;

function fail738(boolean b) returns int|Err738 {
    if b {
        return error SubErr738("x");
    }
    return 1;
}

function run738() returns int {
    Options738 o = {};
    Extended738 e = {retries: 4};
    Shape738 s = new Square738();
    int|Err738 r = fail738(true);
    int k = r is SubErr738 ? 1 : 0;
    return configure738(retries = 5) + configure738(name = "x") + o.retries + extend738(1, total = 2)
        + e.retries + s.area() + k;
}

type Options739 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended739 record {|
    *Options739;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err739 distinct error;

type SubErr739 distinct Err739;

type Shape739 distinct object {
    function area() returns int;
};

class Square739 {
    *Shape739;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure739(*Options739 opts) returns int => opts.retries;

function extend739(int base, *Extended739 opts) returns int => base + opts.total;

function fail739(boolean b) returns int|Err739 {
    if b {
        return error SubErr739("x");
    }
    return 1;
}

function run739() returns int {
    Options739 o = {};
    Extended739 e = {retries: 4};
    Shape739 s = new Square739();
    int|Err739 r = fail739(true);
    int k = r is SubErr739 ? 1 : 0;
    return configure739(retries = 5) + configure739(name = "x") + o.retries + extend739(1, total = 2)
        + e.retries + s.area() + k;
}

type Options740 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended740 record {|
    *Options740;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err740 distinct error;

type SubErr740 distinct Err740;

type Shape740 distinct object {
    function area() returns int;
};

class Square740 {
    *Shape740;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure740(*Options740 opts) returns int => opts.retries;

function extend740(int base, *Extended740 opts) returns int => base + opts.total;

function fail740(boolean b) returns int|Err740 {
    if b {
        return error SubErr740("x");
    }
    return 1;
}

function run740() returns int {
    Options740 o = {};
    Extended740 e = {retries: 4};
    Shape740 s = new Square740();
    int|Err740 r = fail740(true);
    int k = r is SubErr740 ? 1 : 0;
    return configure740(retries = 5) + configure740(name = "x") + o.retries + extend740(1, total = 2)
        + e.retries + s.area() + k;
}

type Options741 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended741 record {|
    *Options741;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err741 distinct error;

type SubErr741 distinct Err741;

type Shape741 distinct object {
    function area() returns int;
};

class Square741 {
    *Shape741;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure741(*Options741 opts) returns int => opts.retries;

function extend741(int base, *Extended741 opts) returns int => base + opts.total;

function fail741(boolean b) returns int|Err741 {
    if b {
        return error SubErr741("x");
    }
    return 1;
}

function run741() returns int {
    Options741 o = {};
    Extended741 e = {retries: 4};
    Shape741 s = new Square741();
    int|Err741 r = fail741(true);
    int k = r is SubErr741 ? 1 : 0;
    return configure741(retries = 5) + configure741(name = "x") + o.retries + extend741(1, total = 2)
        + e.retries + s.area() + k;
}

type Options742 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended742 record {|
    *Options742;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err742 distinct error;

type SubErr742 distinct Err742;

type Shape742 distinct object {
    function area() returns int;
};

class Square742 {
    *Shape742;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure742(*Options742 opts) returns int => opts.retries;

function extend742(int base, *Extended742 opts) returns int => base + opts.total;

function fail742(boolean b) returns int|Err742 {
    if b {
        return error SubErr742("x");
    }
    return 1;
}

function run742() returns int {
    Options742 o = {};
    Extended742 e = {retries: 4};
    Shape742 s = new Square742();
    int|Err742 r = fail742(true);
    int k = r is SubErr742 ? 1 : 0;
    return configure742(retries = 5) + configure742(name = "x") + o.retries + extend742(1, total = 2)
        + e.retries + s.area() + k;
}

type Options743 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended743 record {|
    *Options743;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err743 distinct error;

type SubErr743 distinct Err743;

type Shape743 distinct object {
    function area() returns int;
};

class Square743 {
    *Shape743;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure743(*Options743 opts) returns int => opts.retries;

function extend743(int base, *Extended743 opts) returns int => base + opts.total;

function fail743(boolean b) returns int|Err743 {
    if b {
        return error SubErr743("x");
    }
    return 1;
}

function run743() returns int {
    Options743 o = {};
    Extended743 e = {retries: 4};
    Shape743 s = new Square743();
    int|Err743 r = fail743(true);
    int k = r is SubErr743 ? 1 : 0;
    return configure743(retries = 5) + configure743(name = "x") + o.retries + extend743(1, total = 2)
        + e.retries + s.area() + k;
}

type Options744 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended744 record {|
    *Options744;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err744 distinct error;

type SubErr744 distinct Err744;

type Shape744 distinct object {
    function area() returns int;
};

class Square744 {
    *Shape744;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure744(*Options744 opts) returns int => opts.retries;

function extend744(int base, *Extended744 opts) returns int => base + opts.total;

function fail744(boolean b) returns int|Err744 {
    if b {
        return error SubErr744("x");
    }
    return 1;
}

function run744() returns int {
    Options744 o = {};
    Extended744 e = {retries: 4};
    Shape744 s = new Square744();
    int|Err744 r = fail744(true);
    int k = r is SubErr744 ? 1 : 0;
    return configure744(retries = 5) + configure744(name = "x") + o.retries + extend744(1, total = 2)
        + e.retries + s.area() + k;
}

type Options745 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended745 record {|
    *Options745;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err745 distinct error;

type SubErr745 distinct Err745;

type Shape745 distinct object {
    function area() returns int;
};

class Square745 {
    *Shape745;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure745(*Options745 opts) returns int => opts.retries;

function extend745(int base, *Extended745 opts) returns int => base + opts.total;

function fail745(boolean b) returns int|Err745 {
    if b {
        return error SubErr745("x");
    }
    return 1;
}

function run745() returns int {
    Options745 o = {};
    Extended745 e = {retries: 4};
    Shape745 s = new Square745();
    int|Err745 r = fail745(true);
    int k = r is SubErr745 ? 1 : 0;
    return configure745(retries = 5) + configure745(name = "x") + o.retries + extend745(1, total = 2)
        + e.retries + s.area() + k;
}

type Options746 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended746 record {|
    *Options746;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err746 distinct error;

type SubErr746 distinct Err746;

type Shape746 distinct object {
    function area() returns int;
};

class Square746 {
    *Shape746;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure746(*Options746 opts) returns int => opts.retries;

function extend746(int base, *Extended746 opts) returns int => base + opts.total;

function fail746(boolean b) returns int|Err746 {
    if b {
        return error SubErr746("x");
    }
    return 1;
}

function run746() returns int {
    Options746 o = {};
    Extended746 e = {retries: 4};
    Shape746 s = new Square746();
    int|Err746 r = fail746(true);
    int k = r is SubErr746 ? 1 : 0;
    return configure746(retries = 5) + configure746(name = "x") + o.retries + extend746(1, total = 2)
        + e.retries + s.area() + k;
}

type Options747 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended747 record {|
    *Options747;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err747 distinct error;

type SubErr747 distinct Err747;

type Shape747 distinct object {
    function area() returns int;
};

class Square747 {
    *Shape747;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure747(*Options747 opts) returns int => opts.retries;

function extend747(int base, *Extended747 opts) returns int => base + opts.total;

function fail747(boolean b) returns int|Err747 {
    if b {
        return error SubErr747("x");
    }
    return 1;
}

function run747() returns int {
    Options747 o = {};
    Extended747 e = {retries: 4};
    Shape747 s = new Square747();
    int|Err747 r = fail747(true);
    int k = r is SubErr747 ? 1 : 0;
    return configure747(retries = 5) + configure747(name = "x") + o.retries + extend747(1, total = 2)
        + e.retries + s.area() + k;
}

type Options748 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended748 record {|
    *Options748;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err748 distinct error;

type SubErr748 distinct Err748;

type Shape748 distinct object {
    function area() returns int;
};

class Square748 {
    *Shape748;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure748(*Options748 opts) returns int => opts.retries;

function extend748(int base, *Extended748 opts) returns int => base + opts.total;

function fail748(boolean b) returns int|Err748 {
    if b {
        return error SubErr748("x");
    }
    return 1;
}

function run748() returns int {
    Options748 o = {};
    Extended748 e = {retries: 4};
    Shape748 s = new Square748();
    int|Err748 r = fail748(true);
    int k = r is SubErr748 ? 1 : 0;
    return configure748(retries = 5) + configure748(name = "x") + o.retries + extend748(1, total = 2)
        + e.retries + s.area() + k;
}

type Options749 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended749 record {|
    *Options749;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err749 distinct error;

type SubErr749 distinct Err749;

type Shape749 distinct object {
    function area() returns int;
};

class Square749 {
    *Shape749;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure749(*Options749 opts) returns int => opts.retries;

function extend749(int base, *Extended749 opts) returns int => base + opts.total;

function fail749(boolean b) returns int|Err749 {
    if b {
        return error SubErr749("x");
    }
    return 1;
}

function run749() returns int {
    Options749 o = {};
    Extended749 e = {retries: 4};
    Shape749 s = new Square749();
    int|Err749 r = fail749(true);
    int k = r is SubErr749 ? 1 : 0;
    return configure749(retries = 5) + configure749(name = "x") + o.retries + extend749(1, total = 2)
        + e.retries + s.area() + k;
}

type Options750 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended750 record {|
    *Options750;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err750 distinct error;

type SubErr750 distinct Err750;

type Shape750 distinct object {
    function area() returns int;
};

class Square750 {
    *Shape750;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure750(*Options750 opts) returns int => opts.retries;

function extend750(int base, *Extended750 opts) returns int => base + opts.total;

function fail750(boolean b) returns int|Err750 {
    if b {
        return error SubErr750("x");
    }
    return 1;
}

function run750() returns int {
    Options750 o = {};
    Extended750 e = {retries: 4};
    Shape750 s = new Square750();
    int|Err750 r = fail750(true);
    int k = r is SubErr750 ? 1 : 0;
    return configure750(retries = 5) + configure750(name = "x") + o.retries + extend750(1, total = 2)
        + e.retries + s.area() + k;
}

type Options751 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended751 record {|
    *Options751;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err751 distinct error;

type SubErr751 distinct Err751;

type Shape751 distinct object {
    function area() returns int;
};

class Square751 {
    *Shape751;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure751(*Options751 opts) returns int => opts.retries;

function extend751(int base, *Extended751 opts) returns int => base + opts.total;

function fail751(boolean b) returns int|Err751 {
    if b {
        return error SubErr751("x");
    }
    return 1;
}

function run751() returns int {
    Options751 o = {};
    Extended751 e = {retries: 4};
    Shape751 s = new Square751();
    int|Err751 r = fail751(true);
    int k = r is SubErr751 ? 1 : 0;
    return configure751(retries = 5) + configure751(name = "x") + o.retries + extend751(1, total = 2)
        + e.retries + s.area() + k;
}

type Options752 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended752 record {|
    *Options752;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err752 distinct error;

type SubErr752 distinct Err752;

type Shape752 distinct object {
    function area() returns int;
};

class Square752 {
    *Shape752;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure752(*Options752 opts) returns int => opts.retries;

function extend752(int base, *Extended752 opts) returns int => base + opts.total;

function fail752(boolean b) returns int|Err752 {
    if b {
        return error SubErr752("x");
    }
    return 1;
}

function run752() returns int {
    Options752 o = {};
    Extended752 e = {retries: 4};
    Shape752 s = new Square752();
    int|Err752 r = fail752(true);
    int k = r is SubErr752 ? 1 : 0;
    return configure752(retries = 5) + configure752(name = "x") + o.retries + extend752(1, total = 2)
        + e.retries + s.area() + k;
}

type Options753 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended753 record {|
    *Options753;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err753 distinct error;

type SubErr753 distinct Err753;

type Shape753 distinct object {
    function area() returns int;
};

class Square753 {
    *Shape753;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure753(*Options753 opts) returns int => opts.retries;

function extend753(int base, *Extended753 opts) returns int => base + opts.total;

function fail753(boolean b) returns int|Err753 {
    if b {
        return error SubErr753("x");
    }
    return 1;
}

function run753() returns int {
    Options753 o = {};
    Extended753 e = {retries: 4};
    Shape753 s = new Square753();
    int|Err753 r = fail753(true);
    int k = r is SubErr753 ? 1 : 0;
    return configure753(retries = 5) + configure753(name = "x") + o.retries + extend753(1, total = 2)
        + e.retries + s.area() + k;
}

type Options754 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended754 record {|
    *Options754;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err754 distinct error;

type SubErr754 distinct Err754;

type Shape754 distinct object {
    function area() returns int;
};

class Square754 {
    *Shape754;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure754(*Options754 opts) returns int => opts.retries;

function extend754(int base, *Extended754 opts) returns int => base + opts.total;

function fail754(boolean b) returns int|Err754 {
    if b {
        return error SubErr754("x");
    }
    return 1;
}

function run754() returns int {
    Options754 o = {};
    Extended754 e = {retries: 4};
    Shape754 s = new Square754();
    int|Err754 r = fail754(true);
    int k = r is SubErr754 ? 1 : 0;
    return configure754(retries = 5) + configure754(name = "x") + o.retries + extend754(1, total = 2)
        + e.retries + s.area() + k;
}

type Options755 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended755 record {|
    *Options755;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err755 distinct error;

type SubErr755 distinct Err755;

type Shape755 distinct object {
    function area() returns int;
};

class Square755 {
    *Shape755;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure755(*Options755 opts) returns int => opts.retries;

function extend755(int base, *Extended755 opts) returns int => base + opts.total;

function fail755(boolean b) returns int|Err755 {
    if b {
        return error SubErr755("x");
    }
    return 1;
}

function run755() returns int {
    Options755 o = {};
    Extended755 e = {retries: 4};
    Shape755 s = new Square755();
    int|Err755 r = fail755(true);
    int k = r is SubErr755 ? 1 : 0;
    return configure755(retries = 5) + configure755(name = "x") + o.retries + extend755(1, total = 2)
        + e.retries + s.area() + k;
}

type Options756 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended756 record {|
    *Options756;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err756 distinct error;

type SubErr756 distinct Err756;

type Shape756 distinct object {
    function area() returns int;
};

class Square756 {
    *Shape756;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure756(*Options756 opts) returns int => opts.retries;

function extend756(int base, *Extended756 opts) returns int => base + opts.total;

function fail756(boolean b) returns int|Err756 {
    if b {
        return error SubErr756("x");
    }
    return 1;
}

function run756() returns int {
    Options756 o = {};
    Extended756 e = {retries: 4};
    Shape756 s = new Square756();
    int|Err756 r = fail756(true);
    int k = r is SubErr756 ? 1 : 0;
    return configure756(retries = 5) + configure756(name = "x") + o.retries + extend756(1, total = 2)
        + e.retries + s.area() + k;
}

type Options757 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended757 record {|
    *Options757;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err757 distinct error;

type SubErr757 distinct Err757;

type Shape757 distinct object {
    function area() returns int;
};

class Square757 {
    *Shape757;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure757(*Options757 opts) returns int => opts.retries;

function extend757(int base, *Extended757 opts) returns int => base + opts.total;

function fail757(boolean b) returns int|Err757 {
    if b {
        return error SubErr757("x");
    }
    return 1;
}

function run757() returns int {
    Options757 o = {};
    Extended757 e = {retries: 4};
    Shape757 s = new Square757();
    int|Err757 r = fail757(true);
    int k = r is SubErr757 ? 1 : 0;
    return configure757(retries = 5) + configure757(name = "x") + o.retries + extend757(1, total = 2)
        + e.retries + s.area() + k;
}

type Options758 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended758 record {|
    *Options758;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err758 distinct error;

type SubErr758 distinct Err758;

type Shape758 distinct object {
    function area() returns int;
};

class Square758 {
    *Shape758;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure758(*Options758 opts) returns int => opts.retries;

function extend758(int base, *Extended758 opts) returns int => base + opts.total;

function fail758(boolean b) returns int|Err758 {
    if b {
        return error SubErr758("x");
    }
    return 1;
}

function run758() returns int {
    Options758 o = {};
    Extended758 e = {retries: 4};
    Shape758 s = new Square758();
    int|Err758 r = fail758(true);
    int k = r is SubErr758 ? 1 : 0;
    return configure758(retries = 5) + configure758(name = "x") + o.retries + extend758(1, total = 2)
        + e.retries + s.area() + k;
}

type Options759 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended759 record {|
    *Options759;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err759 distinct error;

type SubErr759 distinct Err759;

type Shape759 distinct object {
    function area() returns int;
};

class Square759 {
    *Shape759;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure759(*Options759 opts) returns int => opts.retries;

function extend759(int base, *Extended759 opts) returns int => base + opts.total;

function fail759(boolean b) returns int|Err759 {
    if b {
        return error SubErr759("x");
    }
    return 1;
}

function run759() returns int {
    Options759 o = {};
    Extended759 e = {retries: 4};
    Shape759 s = new Square759();
    int|Err759 r = fail759(true);
    int k = r is SubErr759 ? 1 : 0;
    return configure759(retries = 5) + configure759(name = "x") + o.retries + extend759(1, total = 2)
        + e.retries + s.area() + k;
}

type Options760 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended760 record {|
    *Options760;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err760 distinct error;

type SubErr760 distinct Err760;

type Shape760 distinct object {
    function area() returns int;
};

class Square760 {
    *Shape760;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure760(*Options760 opts) returns int => opts.retries;

function extend760(int base, *Extended760 opts) returns int => base + opts.total;

function fail760(boolean b) returns int|Err760 {
    if b {
        return error SubErr760("x");
    }
    return 1;
}

function run760() returns int {
    Options760 o = {};
    Extended760 e = {retries: 4};
    Shape760 s = new Square760();
    int|Err760 r = fail760(true);
    int k = r is SubErr760 ? 1 : 0;
    return configure760(retries = 5) + configure760(name = "x") + o.retries + extend760(1, total = 2)
        + e.retries + s.area() + k;
}

type Options761 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended761 record {|
    *Options761;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err761 distinct error;

type SubErr761 distinct Err761;

type Shape761 distinct object {
    function area() returns int;
};

class Square761 {
    *Shape761;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure761(*Options761 opts) returns int => opts.retries;

function extend761(int base, *Extended761 opts) returns int => base + opts.total;

function fail761(boolean b) returns int|Err761 {
    if b {
        return error SubErr761("x");
    }
    return 1;
}

function run761() returns int {
    Options761 o = {};
    Extended761 e = {retries: 4};
    Shape761 s = new Square761();
    int|Err761 r = fail761(true);
    int k = r is SubErr761 ? 1 : 0;
    return configure761(retries = 5) + configure761(name = "x") + o.retries + extend761(1, total = 2)
        + e.retries + s.area() + k;
}

type Options762 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended762 record {|
    *Options762;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err762 distinct error;

type SubErr762 distinct Err762;

type Shape762 distinct object {
    function area() returns int;
};

class Square762 {
    *Shape762;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure762(*Options762 opts) returns int => opts.retries;

function extend762(int base, *Extended762 opts) returns int => base + opts.total;

function fail762(boolean b) returns int|Err762 {
    if b {
        return error SubErr762("x");
    }
    return 1;
}

function run762() returns int {
    Options762 o = {};
    Extended762 e = {retries: 4};
    Shape762 s = new Square762();
    int|Err762 r = fail762(true);
    int k = r is SubErr762 ? 1 : 0;
    return configure762(retries = 5) + configure762(name = "x") + o.retries + extend762(1, total = 2)
        + e.retries + s.area() + k;
}

type Options763 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended763 record {|
    *Options763;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err763 distinct error;

type SubErr763 distinct Err763;

type Shape763 distinct object {
    function area() returns int;
};

class Square763 {
    *Shape763;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure763(*Options763 opts) returns int => opts.retries;

function extend763(int base, *Extended763 opts) returns int => base + opts.total;

function fail763(boolean b) returns int|Err763 {
    if b {
        return error SubErr763("x");
    }
    return 1;
}

function run763() returns int {
    Options763 o = {};
    Extended763 e = {retries: 4};
    Shape763 s = new Square763();
    int|Err763 r = fail763(true);
    int k = r is SubErr763 ? 1 : 0;
    return configure763(retries = 5) + configure763(name = "x") + o.retries + extend763(1, total = 2)
        + e.retries + s.area() + k;
}

type Options764 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended764 record {|
    *Options764;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err764 distinct error;

type SubErr764 distinct Err764;

type Shape764 distinct object {
    function area() returns int;
};

class Square764 {
    *Shape764;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure764(*Options764 opts) returns int => opts.retries;

function extend764(int base, *Extended764 opts) returns int => base + opts.total;

function fail764(boolean b) returns int|Err764 {
    if b {
        return error SubErr764("x");
    }
    return 1;
}

function run764() returns int {
    Options764 o = {};
    Extended764 e = {retries: 4};
    Shape764 s = new Square764();
    int|Err764 r = fail764(true);
    int k = r is SubErr764 ? 1 : 0;
    return configure764(retries = 5) + configure764(name = "x") + o.retries + extend764(1, total = 2)
        + e.retries + s.area() + k;
}

type Options765 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended765 record {|
    *Options765;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err765 distinct error;

type SubErr765 distinct Err765;

type Shape765 distinct object {
    function area() returns int;
};

class Square765 {
    *Shape765;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure765(*Options765 opts) returns int => opts.retries;

function extend765(int base, *Extended765 opts) returns int => base + opts.total;

function fail765(boolean b) returns int|Err765 {
    if b {
        return error SubErr765("x");
    }
    return 1;
}

function run765() returns int {
    Options765 o = {};
    Extended765 e = {retries: 4};
    Shape765 s = new Square765();
    int|Err765 r = fail765(true);
    int k = r is SubErr765 ? 1 : 0;
    return configure765(retries = 5) + configure765(name = "x") + o.retries + extend765(1, total = 2)
        + e.retries + s.area() + k;
}

type Options766 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended766 record {|
    *Options766;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err766 distinct error;

type SubErr766 distinct Err766;

type Shape766 distinct object {
    function area() returns int;
};

class Square766 {
    *Shape766;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure766(*Options766 opts) returns int => opts.retries;

function extend766(int base, *Extended766 opts) returns int => base + opts.total;

function fail766(boolean b) returns int|Err766 {
    if b {
        return error SubErr766("x");
    }
    return 1;
}

function run766() returns int {
    Options766 o = {};
    Extended766 e = {retries: 4};
    Shape766 s = new Square766();
    int|Err766 r = fail766(true);
    int k = r is SubErr766 ? 1 : 0;
    return configure766(retries = 5) + configure766(name = "x") + o.retries + extend766(1, total = 2)
        + e.retries + s.area() + k;
}

type Options767 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended767 record {|
    *Options767;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err767 distinct error;

type SubErr767 distinct Err767;

type Shape767 distinct object {
    function area() returns int;
};

class Square767 {
    *Shape767;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure767(*Options767 opts) returns int => opts.retries;

function extend767(int base, *Extended767 opts) returns int => base + opts.total;

function fail767(boolean b) returns int|Err767 {
    if b {
        return error SubErr767("x");
    }
    return 1;
}

function run767() returns int {
    Options767 o = {};
    Extended767 e = {retries: 4};
    Shape767 s = new Square767();
    int|Err767 r = fail767(true);
    int k = r is SubErr767 ? 1 : 0;
    return configure767(retries = 5) + configure767(name = "x") + o.retries + extend767(1, total = 2)
        + e.retries + s.area() + k;
}

type Options768 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended768 record {|
    *Options768;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err768 distinct error;

type SubErr768 distinct Err768;

type Shape768 distinct object {
    function area() returns int;
};

class Square768 {
    *Shape768;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure768(*Options768 opts) returns int => opts.retries;

function extend768(int base, *Extended768 opts) returns int => base + opts.total;

function fail768(boolean b) returns int|Err768 {
    if b {
        return error SubErr768("x");
    }
    return 1;
}

function run768() returns int {
    Options768 o = {};
    Extended768 e = {retries: 4};
    Shape768 s = new Square768();
    int|Err768 r = fail768(true);
    int k = r is SubErr768 ? 1 : 0;
    return configure768(retries = 5) + configure768(name = "x") + o.retries + extend768(1, total = 2)
        + e.retries + s.area() + k;
}

type Options769 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended769 record {|
    *Options769;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err769 distinct error;

type SubErr769 distinct Err769;

type Shape769 distinct object {
    function area() returns int;
};

class Square769 {
    *Shape769;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure769(*Options769 opts) returns int => opts.retries;

function extend769(int base, *Extended769 opts) returns int => base + opts.total;

function fail769(boolean b) returns int|Err769 {
    if b {
        return error SubErr769("x");
    }
    return 1;
}

function run769() returns int {
    Options769 o = {};
    Extended769 e = {retries: 4};
    Shape769 s = new Square769();
    int|Err769 r = fail769(true);
    int k = r is SubErr769 ? 1 : 0;
    return configure769(retries = 5) + configure769(name = "x") + o.retries + extend769(1, total = 2)
        + e.retries + s.area() + k;
}

type Options770 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended770 record {|
    *Options770;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err770 distinct error;

type SubErr770 distinct Err770;

type Shape770 distinct object {
    function area() returns int;
};

class Square770 {
    *Shape770;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure770(*Options770 opts) returns int => opts.retries;

function extend770(int base, *Extended770 opts) returns int => base + opts.total;

function fail770(boolean b) returns int|Err770 {
    if b {
        return error SubErr770("x");
    }
    return 1;
}

function run770() returns int {
    Options770 o = {};
    Extended770 e = {retries: 4};
    Shape770 s = new Square770();
    int|Err770 r = fail770(true);
    int k = r is SubErr770 ? 1 : 0;
    return configure770(retries = 5) + configure770(name = "x") + o.retries + extend770(1, total = 2)
        + e.retries + s.area() + k;
}

type Options771 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended771 record {|
    *Options771;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err771 distinct error;

type SubErr771 distinct Err771;

type Shape771 distinct object {
    function area() returns int;
};

class Square771 {
    *Shape771;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure771(*Options771 opts) returns int => opts.retries;

function extend771(int base, *Extended771 opts) returns int => base + opts.total;

function fail771(boolean b) returns int|Err771 {
    if b {
        return error SubErr771("x");
    }
    return 1;
}

function run771() returns int {
    Options771 o = {};
    Extended771 e = {retries: 4};
    Shape771 s = new Square771();
    int|Err771 r = fail771(true);
    int k = r is SubErr771 ? 1 : 0;
    return configure771(retries = 5) + configure771(name = "x") + o.retries + extend771(1, total = 2)
        + e.retries + s.area() + k;
}

type Options772 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended772 record {|
    *Options772;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err772 distinct error;

type SubErr772 distinct Err772;

type Shape772 distinct object {
    function area() returns int;
};

class Square772 {
    *Shape772;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure772(*Options772 opts) returns int => opts.retries;

function extend772(int base, *Extended772 opts) returns int => base + opts.total;

function fail772(boolean b) returns int|Err772 {
    if b {
        return error SubErr772("x");
    }
    return 1;
}

function run772() returns int {
    Options772 o = {};
    Extended772 e = {retries: 4};
    Shape772 s = new Square772();
    int|Err772 r = fail772(true);
    int k = r is SubErr772 ? 1 : 0;
    return configure772(retries = 5) + configure772(name = "x") + o.retries + extend772(1, total = 2)
        + e.retries + s.area() + k;
}

type Options773 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended773 record {|
    *Options773;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err773 distinct error;

type SubErr773 distinct Err773;

type Shape773 distinct object {
    function area() returns int;
};

class Square773 {
    *Shape773;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure773(*Options773 opts) returns int => opts.retries;

function extend773(int base, *Extended773 opts) returns int => base + opts.total;

function fail773(boolean b) returns int|Err773 {
    if b {
        return error SubErr773("x");
    }
    return 1;
}

function run773() returns int {
    Options773 o = {};
    Extended773 e = {retries: 4};
    Shape773 s = new Square773();
    int|Err773 r = fail773(true);
    int k = r is SubErr773 ? 1 : 0;
    return configure773(retries = 5) + configure773(name = "x") + o.retries + extend773(1, total = 2)
        + e.retries + s.area() + k;
}

type Options774 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended774 record {|
    *Options774;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err774 distinct error;

type SubErr774 distinct Err774;

type Shape774 distinct object {
    function area() returns int;
};

class Square774 {
    *Shape774;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure774(*Options774 opts) returns int => opts.retries;

function extend774(int base, *Extended774 opts) returns int => base + opts.total;

function fail774(boolean b) returns int|Err774 {
    if b {
        return error SubErr774("x");
    }
    return 1;
}

function run774() returns int {
    Options774 o = {};
    Extended774 e = {retries: 4};
    Shape774 s = new Square774();
    int|Err774 r = fail774(true);
    int k = r is SubErr774 ? 1 : 0;
    return configure774(retries = 5) + configure774(name = "x") + o.retries + extend774(1, total = 2)
        + e.retries + s.area() + k;
}

type Options775 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended775 record {|
    *Options775;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err775 distinct error;

type SubErr775 distinct Err775;

type Shape775 distinct object {
    function area() returns int;
};

class Square775 {
    *Shape775;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure775(*Options775 opts) returns int => opts.retries;

function extend775(int base, *Extended775 opts) returns int => base + opts.total;

function fail775(boolean b) returns int|Err775 {
    if b {
        return error SubErr775("x");
    }
    return 1;
}

function run775() returns int {
    Options775 o = {};
    Extended775 e = {retries: 4};
    Shape775 s = new Square775();
    int|Err775 r = fail775(true);
    int k = r is SubErr775 ? 1 : 0;
    return configure775(retries = 5) + configure775(name = "x") + o.retries + extend775(1, total = 2)
        + e.retries + s.area() + k;
}

type Options776 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended776 record {|
    *Options776;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err776 distinct error;

type SubErr776 distinct Err776;

type Shape776 distinct object {
    function area() returns int;
};

class Square776 {
    *Shape776;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure776(*Options776 opts) returns int => opts.retries;

function extend776(int base, *Extended776 opts) returns int => base + opts.total;

function fail776(boolean b) returns int|Err776 {
    if b {
        return error SubErr776("x");
    }
    return 1;
}

function run776() returns int {
    Options776 o = {};
    Extended776 e = {retries: 4};
    Shape776 s = new Square776();
    int|Err776 r = fail776(true);
    int k = r is SubErr776 ? 1 : 0;
    return configure776(retries = 5) + configure776(name = "x") + o.retries + extend776(1, total = 2)
        + e.retries + s.area() + k;
}

type Options777 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended777 record {|
    *Options777;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err777 distinct error;

type SubErr777 distinct Err777;

type Shape777 distinct object {
    function area() returns int;
};

class Square777 {
    *Shape777;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure777(*Options777 opts) returns int => opts.retries;

function extend777(int base, *Extended777 opts) returns int => base + opts.total;

function fail777(boolean b) returns int|Err777 {
    if b {
        return error SubErr777("x");
    }
    return 1;
}

function run777() returns int {
    Options777 o = {};
    Extended777 e = {retries: 4};
    Shape777 s = new Square777();
    int|Err777 r = fail777(true);
    int k = r is SubErr777 ? 1 : 0;
    return configure777(retries = 5) + configure777(name = "x") + o.retries + extend777(1, total = 2)
        + e.retries + s.area() + k;
}

type Options778 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended778 record {|
    *Options778;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err778 distinct error;

type SubErr778 distinct Err778;

type Shape778 distinct object {
    function area() returns int;
};

class Square778 {
    *Shape778;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure778(*Options778 opts) returns int => opts.retries;

function extend778(int base, *Extended778 opts) returns int => base + opts.total;

function fail778(boolean b) returns int|Err778 {
    if b {
        return error SubErr778("x");
    }
    return 1;
}

function run778() returns int {
    Options778 o = {};
    Extended778 e = {retries: 4};
    Shape778 s = new Square778();
    int|Err778 r = fail778(true);
    int k = r is SubErr778 ? 1 : 0;
    return configure778(retries = 5) + configure778(name = "x") + o.retries + extend778(1, total = 2)
        + e.retries + s.area() + k;
}

type Options779 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended779 record {|
    *Options779;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err779 distinct error;

type SubErr779 distinct Err779;

type Shape779 distinct object {
    function area() returns int;
};

class Square779 {
    *Shape779;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure779(*Options779 opts) returns int => opts.retries;

function extend779(int base, *Extended779 opts) returns int => base + opts.total;

function fail779(boolean b) returns int|Err779 {
    if b {
        return error SubErr779("x");
    }
    return 1;
}

function run779() returns int {
    Options779 o = {};
    Extended779 e = {retries: 4};
    Shape779 s = new Square779();
    int|Err779 r = fail779(true);
    int k = r is SubErr779 ? 1 : 0;
    return configure779(retries = 5) + configure779(name = "x") + o.retries + extend779(1, total = 2)
        + e.retries + s.area() + k;
}

type Options780 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended780 record {|
    *Options780;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err780 distinct error;

type SubErr780 distinct Err780;

type Shape780 distinct object {
    function area() returns int;
};

class Square780 {
    *Shape780;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure780(*Options780 opts) returns int => opts.retries;

function extend780(int base, *Extended780 opts) returns int => base + opts.total;

function fail780(boolean b) returns int|Err780 {
    if b {
        return error SubErr780("x");
    }
    return 1;
}

function run780() returns int {
    Options780 o = {};
    Extended780 e = {retries: 4};
    Shape780 s = new Square780();
    int|Err780 r = fail780(true);
    int k = r is SubErr780 ? 1 : 0;
    return configure780(retries = 5) + configure780(name = "x") + o.retries + extend780(1, total = 2)
        + e.retries + s.area() + k;
}

type Options781 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended781 record {|
    *Options781;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err781 distinct error;

type SubErr781 distinct Err781;

type Shape781 distinct object {
    function area() returns int;
};

class Square781 {
    *Shape781;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure781(*Options781 opts) returns int => opts.retries;

function extend781(int base, *Extended781 opts) returns int => base + opts.total;

function fail781(boolean b) returns int|Err781 {
    if b {
        return error SubErr781("x");
    }
    return 1;
}

function run781() returns int {
    Options781 o = {};
    Extended781 e = {retries: 4};
    Shape781 s = new Square781();
    int|Err781 r = fail781(true);
    int k = r is SubErr781 ? 1 : 0;
    return configure781(retries = 5) + configure781(name = "x") + o.retries + extend781(1, total = 2)
        + e.retries + s.area() + k;
}

type Options782 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended782 record {|
    *Options782;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err782 distinct error;

type SubErr782 distinct Err782;

type Shape782 distinct object {
    function area() returns int;
};

class Square782 {
    *Shape782;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure782(*Options782 opts) returns int => opts.retries;

function extend782(int base, *Extended782 opts) returns int => base + opts.total;

function fail782(boolean b) returns int|Err782 {
    if b {
        return error SubErr782("x");
    }
    return 1;
}

function run782() returns int {
    Options782 o = {};
    Extended782 e = {retries: 4};
    Shape782 s = new Square782();
    int|Err782 r = fail782(true);
    int k = r is SubErr782 ? 1 : 0;
    return configure782(retries = 5) + configure782(name = "x") + o.retries + extend782(1, total = 2)
        + e.retries + s.area() + k;
}

type Options783 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended783 record {|
    *Options783;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err783 distinct error;

type SubErr783 distinct Err783;

type Shape783 distinct object {
    function area() returns int;
};

class Square783 {
    *Shape783;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure783(*Options783 opts) returns int => opts.retries;

function extend783(int base, *Extended783 opts) returns int => base + opts.total;

function fail783(boolean b) returns int|Err783 {
    if b {
        return error SubErr783("x");
    }
    return 1;
}

function run783() returns int {
    Options783 o = {};
    Extended783 e = {retries: 4};
    Shape783 s = new Square783();
    int|Err783 r = fail783(true);
    int k = r is SubErr783 ? 1 : 0;
    return configure783(retries = 5) + configure783(name = "x") + o.retries + extend783(1, total = 2)
        + e.retries + s.area() + k;
}

type Options784 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended784 record {|
    *Options784;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err784 distinct error;

type SubErr784 distinct Err784;

type Shape784 distinct object {
    function area() returns int;
};

class Square784 {
    *Shape784;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure784(*Options784 opts) returns int => opts.retries;

function extend784(int base, *Extended784 opts) returns int => base + opts.total;

function fail784(boolean b) returns int|Err784 {
    if b {
        return error SubErr784("x");
    }
    return 1;
}

function run784() returns int {
    Options784 o = {};
    Extended784 e = {retries: 4};
    Shape784 s = new Square784();
    int|Err784 r = fail784(true);
    int k = r is SubErr784 ? 1 : 0;
    return configure784(retries = 5) + configure784(name = "x") + o.retries + extend784(1, total = 2)
        + e.retries + s.area() + k;
}

type Options785 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended785 record {|
    *Options785;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err785 distinct error;

type SubErr785 distinct Err785;

type Shape785 distinct object {
    function area() returns int;
};

class Square785 {
    *Shape785;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure785(*Options785 opts) returns int => opts.retries;

function extend785(int base, *Extended785 opts) returns int => base + opts.total;

function fail785(boolean b) returns int|Err785 {
    if b {
        return error SubErr785("x");
    }
    return 1;
}

function run785() returns int {
    Options785 o = {};
    Extended785 e = {retries: 4};
    Shape785 s = new Square785();
    int|Err785 r = fail785(true);
    int k = r is SubErr785 ? 1 : 0;
    return configure785(retries = 5) + configure785(name = "x") + o.retries + extend785(1, total = 2)
        + e.retries + s.area() + k;
}

type Options786 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended786 record {|
    *Options786;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err786 distinct error;

type SubErr786 distinct Err786;

type Shape786 distinct object {
    function area() returns int;
};

class Square786 {
    *Shape786;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure786(*Options786 opts) returns int => opts.retries;

function extend786(int base, *Extended786 opts) returns int => base + opts.total;

function fail786(boolean b) returns int|Err786 {
    if b {
        return error SubErr786("x");
    }
    return 1;
}

function run786() returns int {
    Options786 o = {};
    Extended786 e = {retries: 4};
    Shape786 s = new Square786();
    int|Err786 r = fail786(true);
    int k = r is SubErr786 ? 1 : 0;
    return configure786(retries = 5) + configure786(name = "x") + o.retries + extend786(1, total = 2)
        + e.retries + s.area() + k;
}

type Options787 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended787 record {|
    *Options787;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err787 distinct error;

type SubErr787 distinct Err787;

type Shape787 distinct object {
    function area() returns int;
};

class Square787 {
    *Shape787;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure787(*Options787 opts) returns int => opts.retries;

function extend787(int base, *Extended787 opts) returns int => base + opts.total;

function fail787(boolean b) returns int|Err787 {
    if b {
        return error SubErr787("x");
    }
    return 1;
}

function run787() returns int {
    Options787 o = {};
    Extended787 e = {retries: 4};
    Shape787 s = new Square787();
    int|Err787 r = fail787(true);
    int k = r is SubErr787 ? 1 : 0;
    return configure787(retries = 5) + configure787(name = "x") + o.retries + extend787(1, total = 2)
        + e.retries + s.area() + k;
}

type Options788 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended788 record {|
    *Options788;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err788 distinct error;

type SubErr788 distinct Err788;

type Shape788 distinct object {
    function area() returns int;
};

class Square788 {
    *Shape788;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure788(*Options788 opts) returns int => opts.retries;

function extend788(int base, *Extended788 opts) returns int => base + opts.total;

function fail788(boolean b) returns int|Err788 {
    if b {
        return error SubErr788("x");
    }
    return 1;
}

function run788() returns int {
    Options788 o = {};
    Extended788 e = {retries: 4};
    Shape788 s = new Square788();
    int|Err788 r = fail788(true);
    int k = r is SubErr788 ? 1 : 0;
    return configure788(retries = 5) + configure788(name = "x") + o.retries + extend788(1, total = 2)
        + e.retries + s.area() + k;
}

type Options789 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended789 record {|
    *Options789;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err789 distinct error;

type SubErr789 distinct Err789;

type Shape789 distinct object {
    function area() returns int;
};

class Square789 {
    *Shape789;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure789(*Options789 opts) returns int => opts.retries;

function extend789(int base, *Extended789 opts) returns int => base + opts.total;

function fail789(boolean b) returns int|Err789 {
    if b {
        return error SubErr789("x");
    }
    return 1;
}

function run789() returns int {
    Options789 o = {};
    Extended789 e = {retries: 4};
    Shape789 s = new Square789();
    int|Err789 r = fail789(true);
    int k = r is SubErr789 ? 1 : 0;
    return configure789(retries = 5) + configure789(name = "x") + o.retries + extend789(1, total = 2)
        + e.retries + s.area() + k;
}

type Options790 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended790 record {|
    *Options790;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err790 distinct error;

type SubErr790 distinct Err790;

type Shape790 distinct object {
    function area() returns int;
};

class Square790 {
    *Shape790;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure790(*Options790 opts) returns int => opts.retries;

function extend790(int base, *Extended790 opts) returns int => base + opts.total;

function fail790(boolean b) returns int|Err790 {
    if b {
        return error SubErr790("x");
    }
    return 1;
}

function run790() returns int {
    Options790 o = {};
    Extended790 e = {retries: 4};
    Shape790 s = new Square790();
    int|Err790 r = fail790(true);
    int k = r is SubErr790 ? 1 : 0;
    return configure790(retries = 5) + configure790(name = "x") + o.retries + extend790(1, total = 2)
        + e.retries + s.area() + k;
}

type Options791 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended791 record {|
    *Options791;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err791 distinct error;

type SubErr791 distinct Err791;

type Shape791 distinct object {
    function area() returns int;
};

class Square791 {
    *Shape791;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure791(*Options791 opts) returns int => opts.retries;

function extend791(int base, *Extended791 opts) returns int => base + opts.total;

function fail791(boolean b) returns int|Err791 {
    if b {
        return error SubErr791("x");
    }
    return 1;
}

function run791() returns int {
    Options791 o = {};
    Extended791 e = {retries: 4};
    Shape791 s = new Square791();
    int|Err791 r = fail791(true);
    int k = r is SubErr791 ? 1 : 0;
    return configure791(retries = 5) + configure791(name = "x") + o.retries + extend791(1, total = 2)
        + e.retries + s.area() + k;
}

type Options792 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended792 record {|
    *Options792;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err792 distinct error;

type SubErr792 distinct Err792;

type Shape792 distinct object {
    function area() returns int;
};

class Square792 {
    *Shape792;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure792(*Options792 opts) returns int => opts.retries;

function extend792(int base, *Extended792 opts) returns int => base + opts.total;

function fail792(boolean b) returns int|Err792 {
    if b {
        return error SubErr792("x");
    }
    return 1;
}

function run792() returns int {
    Options792 o = {};
    Extended792 e = {retries: 4};
    Shape792 s = new Square792();
    int|Err792 r = fail792(true);
    int k = r is SubErr792 ? 1 : 0;
    return configure792(retries = 5) + configure792(name = "x") + o.retries + extend792(1, total = 2)
        + e.retries + s.area() + k;
}

type Options793 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended793 record {|
    *Options793;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err793 distinct error;

type SubErr793 distinct Err793;

type Shape793 distinct object {
    function area() returns int;
};

class Square793 {
    *Shape793;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure793(*Options793 opts) returns int => opts.retries;

function extend793(int base, *Extended793 opts) returns int => base + opts.total;

function fail793(boolean b) returns int|Err793 {
    if b {
        return error SubErr793("x");
    }
    return 1;
}

function run793() returns int {
    Options793 o = {};
    Extended793 e = {retries: 4};
    Shape793 s = new Square793();
    int|Err793 r = fail793(true);
    int k = r is SubErr793 ? 1 : 0;
    return configure793(retries = 5) + configure793(name = "x") + o.retries + extend793(1, total = 2)
        + e.retries + s.area() + k;
}

type Options794 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended794 record {|
    *Options794;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err794 distinct error;

type SubErr794 distinct Err794;

type Shape794 distinct object {
    function area() returns int;
};

class Square794 {
    *Shape794;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure794(*Options794 opts) returns int => opts.retries;

function extend794(int base, *Extended794 opts) returns int => base + opts.total;

function fail794(boolean b) returns int|Err794 {
    if b {
        return error SubErr794("x");
    }
    return 1;
}

function run794() returns int {
    Options794 o = {};
    Extended794 e = {retries: 4};
    Shape794 s = new Square794();
    int|Err794 r = fail794(true);
    int k = r is SubErr794 ? 1 : 0;
    return configure794(retries = 5) + configure794(name = "x") + o.retries + extend794(1, total = 2)
        + e.retries + s.area() + k;
}

type Options795 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended795 record {|
    *Options795;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err795 distinct error;

type SubErr795 distinct Err795;

type Shape795 distinct object {
    function area() returns int;
};

class Square795 {
    *Shape795;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure795(*Options795 opts) returns int => opts.retries;

function extend795(int base, *Extended795 opts) returns int => base + opts.total;

function fail795(boolean b) returns int|Err795 {
    if b {
        return error SubErr795("x");
    }
    return 1;
}

function run795() returns int {
    Options795 o = {};
    Extended795 e = {retries: 4};
    Shape795 s = new Square795();
    int|Err795 r = fail795(true);
    int k = r is SubErr795 ? 1 : 0;
    return configure795(retries = 5) + configure795(name = "x") + o.retries + extend795(1, total = 2)
        + e.retries + s.area() + k;
}

type Options796 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended796 record {|
    *Options796;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err796 distinct error;

type SubErr796 distinct Err796;

type Shape796 distinct object {
    function area() returns int;
};

class Square796 {
    *Shape796;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure796(*Options796 opts) returns int => opts.retries;

function extend796(int base, *Extended796 opts) returns int => base + opts.total;

function fail796(boolean b) returns int|Err796 {
    if b {
        return error SubErr796("x");
    }
    return 1;
}

function run796() returns int {
    Options796 o = {};
    Extended796 e = {retries: 4};
    Shape796 s = new Square796();
    int|Err796 r = fail796(true);
    int k = r is SubErr796 ? 1 : 0;
    return configure796(retries = 5) + configure796(name = "x") + o.retries + extend796(1, total = 2)
        + e.retries + s.area() + k;
}

type Options797 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended797 record {|
    *Options797;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err797 distinct error;

type SubErr797 distinct Err797;

type Shape797 distinct object {
    function area() returns int;
};

class Square797 {
    *Shape797;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure797(*Options797 opts) returns int => opts.retries;

function extend797(int base, *Extended797 opts) returns int => base + opts.total;

function fail797(boolean b) returns int|Err797 {
    if b {
        return error SubErr797("x");
    }
    return 1;
}

function run797() returns int {
    Options797 o = {};
    Extended797 e = {retries: 4};
    Shape797 s = new Square797();
    int|Err797 r = fail797(true);
    int k = r is SubErr797 ? 1 : 0;
    return configure797(retries = 5) + configure797(name = "x") + o.retries + extend797(1, total = 2)
        + e.retries + s.area() + k;
}

type Options798 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended798 record {|
    *Options798;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err798 distinct error;

type SubErr798 distinct Err798;

type Shape798 distinct object {
    function area() returns int;
};

class Square798 {
    *Shape798;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure798(*Options798 opts) returns int => opts.retries;

function extend798(int base, *Extended798 opts) returns int => base + opts.total;

function fail798(boolean b) returns int|Err798 {
    if b {
        return error SubErr798("x");
    }
    return 1;
}

function run798() returns int {
    Options798 o = {};
    Extended798 e = {retries: 4};
    Shape798 s = new Square798();
    int|Err798 r = fail798(true);
    int k = r is SubErr798 ? 1 : 0;
    return configure798(retries = 5) + configure798(name = "x") + o.retries + extend798(1, total = 2)
        + e.retries + s.area() + k;
}

type Options799 record {|
    int retries = 3;
    string name = "default";
    int[] ids = [];
|};

type Extended799 record {|
    *Options799;
    map<int> weights = {a: 1};
    int total = 1 + 2;
|};

type Err799 distinct error;

type SubErr799 distinct Err799;

type Shape799 distinct object {
    function area() returns int;
};

class Square799 {
    *Shape799;
    int side = 2;

    function area() returns int => self.side * self.side;
}

function configure799(*Options799 opts) returns int => opts.retries;

function extend799(int base, *Extended799 opts) returns int => base + opts.total;

function fail799(boolean b) returns int|Err799 {
    if b {
        return error SubErr799("x");
    }
    return 1;
}

function run799() returns int {
    Options799 o = {};
    Extended799 e = {retries: 4};
    Shape799 s = new Square799();
    int|Err799 r = fail799(true);
    int k = r is SubErr799 ? 1 : 0;
    return configure799(retries = 5) + configure799(name = "x") + o.retries + extend799(1, total = 2)
        + e.retries + s.area() + k;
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
