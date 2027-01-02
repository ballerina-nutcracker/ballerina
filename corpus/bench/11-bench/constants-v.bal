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


const int A0 = 3;
const int B0 = A0 * 7 + 2;
const int C0 = (B0 - A0) % 5;
const float F0 = <float>B0 / 2.0;
const decimal D0 = 1.5d * 3;
const string S0 = "prefix" + "x";
const boolean FLAG0 = B0 > 10;
const int[] LIST0 = [A0, B0, C0];
const map<int> MAP0 = {a: A0, b: B0};
const map<map<int>> NESTED0 = {x: MAP0, y: {c: C0}};
const int PICK0 = FLAG0 ? A0 : B0;
const int NEG0 = -A0;
const int? MAYBE0 = ();
const int DEF0 = MAYBE0 ?: 0;
const string TEMPLATE0 = string `${A0}-${S0}`;
const int SHIFTED0 = A0 << 2;
const int BITS0 = SHIFTED0 | (B0 & 7) ^ 1;

function run0() returns int {
    string s = string `${F0}${D0}${S0}${LIST0.length()}${MAP0.length()}${TEMPLATE0}${NESTED0.length()}`;
    return s.length() + PICK0 + NEG0 + DEF0 + BITS0;
}

const int A1 = 3;
const int B1 = A1 * 7 + 2;
const int C1 = (B1 - A1) % 5;
const float F1 = <float>B1 / 2.0;
const decimal D1 = 1.5d * 3;
const string S1 = "prefix" + "x";
const boolean FLAG1 = B1 > 10;
const int[] LIST1 = [A1, B1, C1];
const map<int> MAP1 = {a: A1, b: B1};
const map<map<int>> NESTED1 = {x: MAP1, y: {c: C1}};
const int PICK1 = FLAG1 ? A1 : B1;
const int NEG1 = -A1;
const int? MAYBE1 = ();
const int DEF1 = MAYBE1 ?: 0;
const string TEMPLATE1 = string `${A1}-${S1}`;
const int SHIFTED1 = A1 << 2;
const int BITS1 = SHIFTED1 | (B1 & 7) ^ 1;

function run1() returns int {
    string s = string `${F1}${D1}${S1}${LIST1.length()}${MAP1.length()}${TEMPLATE1}${NESTED1.length()}`;
    return s.length() + PICK1 + NEG1 + DEF1 + BITS1;
}

const int A2 = 3;
const int B2 = A2 * 7 + 2;
const int C2 = (B2 - A2) % 5;
const float F2 = <float>B2 / 2.0;
const decimal D2 = 1.5d * 3;
const string S2 = "prefix" + "x";
const boolean FLAG2 = B2 > 10;
const int[] LIST2 = [A2, B2, C2];
const map<int> MAP2 = {a: A2, b: B2};
const map<map<int>> NESTED2 = {x: MAP2, y: {c: C2}};
const int PICK2 = FLAG2 ? A2 : B2;
const int NEG2 = -A2;
const int? MAYBE2 = ();
const int DEF2 = MAYBE2 ?: 0;
const string TEMPLATE2 = string `${A2}-${S2}`;
const int SHIFTED2 = A2 << 2;
const int BITS2 = SHIFTED2 | (B2 & 7) ^ 1;

function run2() returns int {
    string s = string `${F2}${D2}${S2}${LIST2.length()}${MAP2.length()}${TEMPLATE2}${NESTED2.length()}`;
    return s.length() + PICK2 + NEG2 + DEF2 + BITS2;
}

const int A3 = 3;
const int B3 = A3 * 7 + 2;
const int C3 = (B3 - A3) % 5;
const float F3 = <float>B3 / 2.0;
const decimal D3 = 1.5d * 3;
const string S3 = "prefix" + "x";
const boolean FLAG3 = B3 > 10;
const int[] LIST3 = [A3, B3, C3];
const map<int> MAP3 = {a: A3, b: B3};
const map<map<int>> NESTED3 = {x: MAP3, y: {c: C3}};
const int PICK3 = FLAG3 ? A3 : B3;
const int NEG3 = -A3;
const int? MAYBE3 = ();
const int DEF3 = MAYBE3 ?: 0;
const string TEMPLATE3 = string `${A3}-${S3}`;
const int SHIFTED3 = A3 << 2;
const int BITS3 = SHIFTED3 | (B3 & 7) ^ 1;

function run3() returns int {
    string s = string `${F3}${D3}${S3}${LIST3.length()}${MAP3.length()}${TEMPLATE3}${NESTED3.length()}`;
    return s.length() + PICK3 + NEG3 + DEF3 + BITS3;
}

const int A4 = 3;
const int B4 = A4 * 7 + 2;
const int C4 = (B4 - A4) % 5;
const float F4 = <float>B4 / 2.0;
const decimal D4 = 1.5d * 3;
const string S4 = "prefix" + "x";
const boolean FLAG4 = B4 > 10;
const int[] LIST4 = [A4, B4, C4];
const map<int> MAP4 = {a: A4, b: B4};
const map<map<int>> NESTED4 = {x: MAP4, y: {c: C4}};
const int PICK4 = FLAG4 ? A4 : B4;
const int NEG4 = -A4;
const int? MAYBE4 = ();
const int DEF4 = MAYBE4 ?: 0;
const string TEMPLATE4 = string `${A4}-${S4}`;
const int SHIFTED4 = A4 << 2;
const int BITS4 = SHIFTED4 | (B4 & 7) ^ 1;

function run4() returns int {
    string s = string `${F4}${D4}${S4}${LIST4.length()}${MAP4.length()}${TEMPLATE4}${NESTED4.length()}`;
    return s.length() + PICK4 + NEG4 + DEF4 + BITS4;
}

const int A5 = 3;
const int B5 = A5 * 7 + 2;
const int C5 = (B5 - A5) % 5;
const float F5 = <float>B5 / 2.0;
const decimal D5 = 1.5d * 3;
const string S5 = "prefix" + "x";
const boolean FLAG5 = B5 > 10;
const int[] LIST5 = [A5, B5, C5];
const map<int> MAP5 = {a: A5, b: B5};
const map<map<int>> NESTED5 = {x: MAP5, y: {c: C5}};
const int PICK5 = FLAG5 ? A5 : B5;
const int NEG5 = -A5;
const int? MAYBE5 = ();
const int DEF5 = MAYBE5 ?: 0;
const string TEMPLATE5 = string `${A5}-${S5}`;
const int SHIFTED5 = A5 << 2;
const int BITS5 = SHIFTED5 | (B5 & 7) ^ 1;

function run5() returns int {
    string s = string `${F5}${D5}${S5}${LIST5.length()}${MAP5.length()}${TEMPLATE5}${NESTED5.length()}`;
    return s.length() + PICK5 + NEG5 + DEF5 + BITS5;
}

const int A6 = 3;
const int B6 = A6 * 7 + 2;
const int C6 = (B6 - A6) % 5;
const float F6 = <float>B6 / 2.0;
const decimal D6 = 1.5d * 3;
const string S6 = "prefix" + "x";
const boolean FLAG6 = B6 > 10;
const int[] LIST6 = [A6, B6, C6];
const map<int> MAP6 = {a: A6, b: B6};
const map<map<int>> NESTED6 = {x: MAP6, y: {c: C6}};
const int PICK6 = FLAG6 ? A6 : B6;
const int NEG6 = -A6;
const int? MAYBE6 = ();
const int DEF6 = MAYBE6 ?: 0;
const string TEMPLATE6 = string `${A6}-${S6}`;
const int SHIFTED6 = A6 << 2;
const int BITS6 = SHIFTED6 | (B6 & 7) ^ 1;

function run6() returns int {
    string s = string `${F6}${D6}${S6}${LIST6.length()}${MAP6.length()}${TEMPLATE6}${NESTED6.length()}`;
    return s.length() + PICK6 + NEG6 + DEF6 + BITS6;
}

const int A7 = 3;
const int B7 = A7 * 7 + 2;
const int C7 = (B7 - A7) % 5;
const float F7 = <float>B7 / 2.0;
const decimal D7 = 1.5d * 3;
const string S7 = "prefix" + "x";
const boolean FLAG7 = B7 > 10;
const int[] LIST7 = [A7, B7, C7];
const map<int> MAP7 = {a: A7, b: B7};
const map<map<int>> NESTED7 = {x: MAP7, y: {c: C7}};
const int PICK7 = FLAG7 ? A7 : B7;
const int NEG7 = -A7;
const int? MAYBE7 = ();
const int DEF7 = MAYBE7 ?: 0;
const string TEMPLATE7 = string `${A7}-${S7}`;
const int SHIFTED7 = A7 << 2;
const int BITS7 = SHIFTED7 | (B7 & 7) ^ 1;

function run7() returns int {
    string s = string `${F7}${D7}${S7}${LIST7.length()}${MAP7.length()}${TEMPLATE7}${NESTED7.length()}`;
    return s.length() + PICK7 + NEG7 + DEF7 + BITS7;
}

const int A8 = 3;
const int B8 = A8 * 7 + 2;
const int C8 = (B8 - A8) % 5;
const float F8 = <float>B8 / 2.0;
const decimal D8 = 1.5d * 3;
const string S8 = "prefix" + "x";
const boolean FLAG8 = B8 > 10;
const int[] LIST8 = [A8, B8, C8];
const map<int> MAP8 = {a: A8, b: B8};
const map<map<int>> NESTED8 = {x: MAP8, y: {c: C8}};
const int PICK8 = FLAG8 ? A8 : B8;
const int NEG8 = -A8;
const int? MAYBE8 = ();
const int DEF8 = MAYBE8 ?: 0;
const string TEMPLATE8 = string `${A8}-${S8}`;
const int SHIFTED8 = A8 << 2;
const int BITS8 = SHIFTED8 | (B8 & 7) ^ 1;

function run8() returns int {
    string s = string `${F8}${D8}${S8}${LIST8.length()}${MAP8.length()}${TEMPLATE8}${NESTED8.length()}`;
    return s.length() + PICK8 + NEG8 + DEF8 + BITS8;
}

const int A9 = 3;
const int B9 = A9 * 7 + 2;
const int C9 = (B9 - A9) % 5;
const float F9 = <float>B9 / 2.0;
const decimal D9 = 1.5d * 3;
const string S9 = "prefix" + "x";
const boolean FLAG9 = B9 > 10;
const int[] LIST9 = [A9, B9, C9];
const map<int> MAP9 = {a: A9, b: B9};
const map<map<int>> NESTED9 = {x: MAP9, y: {c: C9}};
const int PICK9 = FLAG9 ? A9 : B9;
const int NEG9 = -A9;
const int? MAYBE9 = ();
const int DEF9 = MAYBE9 ?: 0;
const string TEMPLATE9 = string `${A9}-${S9}`;
const int SHIFTED9 = A9 << 2;
const int BITS9 = SHIFTED9 | (B9 & 7) ^ 1;

function run9() returns int {
    string s = string `${F9}${D9}${S9}${LIST9.length()}${MAP9.length()}${TEMPLATE9}${NESTED9.length()}`;
    return s.length() + PICK9 + NEG9 + DEF9 + BITS9;
}

const int A10 = 3;
const int B10 = A10 * 7 + 2;
const int C10 = (B10 - A10) % 5;
const float F10 = <float>B10 / 2.0;
const decimal D10 = 1.5d * 3;
const string S10 = "prefix" + "x";
const boolean FLAG10 = B10 > 10;
const int[] LIST10 = [A10, B10, C10];
const map<int> MAP10 = {a: A10, b: B10};
const map<map<int>> NESTED10 = {x: MAP10, y: {c: C10}};
const int PICK10 = FLAG10 ? A10 : B10;
const int NEG10 = -A10;
const int? MAYBE10 = ();
const int DEF10 = MAYBE10 ?: 0;
const string TEMPLATE10 = string `${A10}-${S10}`;
const int SHIFTED10 = A10 << 2;
const int BITS10 = SHIFTED10 | (B10 & 7) ^ 1;

function run10() returns int {
    string s = string `${F10}${D10}${S10}${LIST10.length()}${MAP10.length()}${TEMPLATE10}${NESTED10.length()}`;
    return s.length() + PICK10 + NEG10 + DEF10 + BITS10;
}

const int A11 = 3;
const int B11 = A11 * 7 + 2;
const int C11 = (B11 - A11) % 5;
const float F11 = <float>B11 / 2.0;
const decimal D11 = 1.5d * 3;
const string S11 = "prefix" + "x";
const boolean FLAG11 = B11 > 10;
const int[] LIST11 = [A11, B11, C11];
const map<int> MAP11 = {a: A11, b: B11};
const map<map<int>> NESTED11 = {x: MAP11, y: {c: C11}};
const int PICK11 = FLAG11 ? A11 : B11;
const int NEG11 = -A11;
const int? MAYBE11 = ();
const int DEF11 = MAYBE11 ?: 0;
const string TEMPLATE11 = string `${A11}-${S11}`;
const int SHIFTED11 = A11 << 2;
const int BITS11 = SHIFTED11 | (B11 & 7) ^ 1;

function run11() returns int {
    string s = string `${F11}${D11}${S11}${LIST11.length()}${MAP11.length()}${TEMPLATE11}${NESTED11.length()}`;
    return s.length() + PICK11 + NEG11 + DEF11 + BITS11;
}

const int A12 = 3;
const int B12 = A12 * 7 + 2;
const int C12 = (B12 - A12) % 5;
const float F12 = <float>B12 / 2.0;
const decimal D12 = 1.5d * 3;
const string S12 = "prefix" + "x";
const boolean FLAG12 = B12 > 10;
const int[] LIST12 = [A12, B12, C12];
const map<int> MAP12 = {a: A12, b: B12};
const map<map<int>> NESTED12 = {x: MAP12, y: {c: C12}};
const int PICK12 = FLAG12 ? A12 : B12;
const int NEG12 = -A12;
const int? MAYBE12 = ();
const int DEF12 = MAYBE12 ?: 0;
const string TEMPLATE12 = string `${A12}-${S12}`;
const int SHIFTED12 = A12 << 2;
const int BITS12 = SHIFTED12 | (B12 & 7) ^ 1;

function run12() returns int {
    string s = string `${F12}${D12}${S12}${LIST12.length()}${MAP12.length()}${TEMPLATE12}${NESTED12.length()}`;
    return s.length() + PICK12 + NEG12 + DEF12 + BITS12;
}

const int A13 = 3;
const int B13 = A13 * 7 + 2;
const int C13 = (B13 - A13) % 5;
const float F13 = <float>B13 / 2.0;
const decimal D13 = 1.5d * 3;
const string S13 = "prefix" + "x";
const boolean FLAG13 = B13 > 10;
const int[] LIST13 = [A13, B13, C13];
const map<int> MAP13 = {a: A13, b: B13};
const map<map<int>> NESTED13 = {x: MAP13, y: {c: C13}};
const int PICK13 = FLAG13 ? A13 : B13;
const int NEG13 = -A13;
const int? MAYBE13 = ();
const int DEF13 = MAYBE13 ?: 0;
const string TEMPLATE13 = string `${A13}-${S13}`;
const int SHIFTED13 = A13 << 2;
const int BITS13 = SHIFTED13 | (B13 & 7) ^ 1;

function run13() returns int {
    string s = string `${F13}${D13}${S13}${LIST13.length()}${MAP13.length()}${TEMPLATE13}${NESTED13.length()}`;
    return s.length() + PICK13 + NEG13 + DEF13 + BITS13;
}

const int A14 = 3;
const int B14 = A14 * 7 + 2;
const int C14 = (B14 - A14) % 5;
const float F14 = <float>B14 / 2.0;
const decimal D14 = 1.5d * 3;
const string S14 = "prefix" + "x";
const boolean FLAG14 = B14 > 10;
const int[] LIST14 = [A14, B14, C14];
const map<int> MAP14 = {a: A14, b: B14};
const map<map<int>> NESTED14 = {x: MAP14, y: {c: C14}};
const int PICK14 = FLAG14 ? A14 : B14;
const int NEG14 = -A14;
const int? MAYBE14 = ();
const int DEF14 = MAYBE14 ?: 0;
const string TEMPLATE14 = string `${A14}-${S14}`;
const int SHIFTED14 = A14 << 2;
const int BITS14 = SHIFTED14 | (B14 & 7) ^ 1;

function run14() returns int {
    string s = string `${F14}${D14}${S14}${LIST14.length()}${MAP14.length()}${TEMPLATE14}${NESTED14.length()}`;
    return s.length() + PICK14 + NEG14 + DEF14 + BITS14;
}

const int A15 = 3;
const int B15 = A15 * 7 + 2;
const int C15 = (B15 - A15) % 5;
const float F15 = <float>B15 / 2.0;
const decimal D15 = 1.5d * 3;
const string S15 = "prefix" + "x";
const boolean FLAG15 = B15 > 10;
const int[] LIST15 = [A15, B15, C15];
const map<int> MAP15 = {a: A15, b: B15};
const map<map<int>> NESTED15 = {x: MAP15, y: {c: C15}};
const int PICK15 = FLAG15 ? A15 : B15;
const int NEG15 = -A15;
const int? MAYBE15 = ();
const int DEF15 = MAYBE15 ?: 0;
const string TEMPLATE15 = string `${A15}-${S15}`;
const int SHIFTED15 = A15 << 2;
const int BITS15 = SHIFTED15 | (B15 & 7) ^ 1;

function run15() returns int {
    string s = string `${F15}${D15}${S15}${LIST15.length()}${MAP15.length()}${TEMPLATE15}${NESTED15.length()}`;
    return s.length() + PICK15 + NEG15 + DEF15 + BITS15;
}

const int A16 = 3;
const int B16 = A16 * 7 + 2;
const int C16 = (B16 - A16) % 5;
const float F16 = <float>B16 / 2.0;
const decimal D16 = 1.5d * 3;
const string S16 = "prefix" + "x";
const boolean FLAG16 = B16 > 10;
const int[] LIST16 = [A16, B16, C16];
const map<int> MAP16 = {a: A16, b: B16};
const map<map<int>> NESTED16 = {x: MAP16, y: {c: C16}};
const int PICK16 = FLAG16 ? A16 : B16;
const int NEG16 = -A16;
const int? MAYBE16 = ();
const int DEF16 = MAYBE16 ?: 0;
const string TEMPLATE16 = string `${A16}-${S16}`;
const int SHIFTED16 = A16 << 2;
const int BITS16 = SHIFTED16 | (B16 & 7) ^ 1;

function run16() returns int {
    string s = string `${F16}${D16}${S16}${LIST16.length()}${MAP16.length()}${TEMPLATE16}${NESTED16.length()}`;
    return s.length() + PICK16 + NEG16 + DEF16 + BITS16;
}

const int A17 = 3;
const int B17 = A17 * 7 + 2;
const int C17 = (B17 - A17) % 5;
const float F17 = <float>B17 / 2.0;
const decimal D17 = 1.5d * 3;
const string S17 = "prefix" + "x";
const boolean FLAG17 = B17 > 10;
const int[] LIST17 = [A17, B17, C17];
const map<int> MAP17 = {a: A17, b: B17};
const map<map<int>> NESTED17 = {x: MAP17, y: {c: C17}};
const int PICK17 = FLAG17 ? A17 : B17;
const int NEG17 = -A17;
const int? MAYBE17 = ();
const int DEF17 = MAYBE17 ?: 0;
const string TEMPLATE17 = string `${A17}-${S17}`;
const int SHIFTED17 = A17 << 2;
const int BITS17 = SHIFTED17 | (B17 & 7) ^ 1;

function run17() returns int {
    string s = string `${F17}${D17}${S17}${LIST17.length()}${MAP17.length()}${TEMPLATE17}${NESTED17.length()}`;
    return s.length() + PICK17 + NEG17 + DEF17 + BITS17;
}

const int A18 = 3;
const int B18 = A18 * 7 + 2;
const int C18 = (B18 - A18) % 5;
const float F18 = <float>B18 / 2.0;
const decimal D18 = 1.5d * 3;
const string S18 = "prefix" + "x";
const boolean FLAG18 = B18 > 10;
const int[] LIST18 = [A18, B18, C18];
const map<int> MAP18 = {a: A18, b: B18};
const map<map<int>> NESTED18 = {x: MAP18, y: {c: C18}};
const int PICK18 = FLAG18 ? A18 : B18;
const int NEG18 = -A18;
const int? MAYBE18 = ();
const int DEF18 = MAYBE18 ?: 0;
const string TEMPLATE18 = string `${A18}-${S18}`;
const int SHIFTED18 = A18 << 2;
const int BITS18 = SHIFTED18 | (B18 & 7) ^ 1;

function run18() returns int {
    string s = string `${F18}${D18}${S18}${LIST18.length()}${MAP18.length()}${TEMPLATE18}${NESTED18.length()}`;
    return s.length() + PICK18 + NEG18 + DEF18 + BITS18;
}

const int A19 = 3;
const int B19 = A19 * 7 + 2;
const int C19 = (B19 - A19) % 5;
const float F19 = <float>B19 / 2.0;
const decimal D19 = 1.5d * 3;
const string S19 = "prefix" + "x";
const boolean FLAG19 = B19 > 10;
const int[] LIST19 = [A19, B19, C19];
const map<int> MAP19 = {a: A19, b: B19};
const map<map<int>> NESTED19 = {x: MAP19, y: {c: C19}};
const int PICK19 = FLAG19 ? A19 : B19;
const int NEG19 = -A19;
const int? MAYBE19 = ();
const int DEF19 = MAYBE19 ?: 0;
const string TEMPLATE19 = string `${A19}-${S19}`;
const int SHIFTED19 = A19 << 2;
const int BITS19 = SHIFTED19 | (B19 & 7) ^ 1;

function run19() returns int {
    string s = string `${F19}${D19}${S19}${LIST19.length()}${MAP19.length()}${TEMPLATE19}${NESTED19.length()}`;
    return s.length() + PICK19 + NEG19 + DEF19 + BITS19;
}

const int A20 = 3;
const int B20 = A20 * 7 + 2;
const int C20 = (B20 - A20) % 5;
const float F20 = <float>B20 / 2.0;
const decimal D20 = 1.5d * 3;
const string S20 = "prefix" + "x";
const boolean FLAG20 = B20 > 10;
const int[] LIST20 = [A20, B20, C20];
const map<int> MAP20 = {a: A20, b: B20};
const map<map<int>> NESTED20 = {x: MAP20, y: {c: C20}};
const int PICK20 = FLAG20 ? A20 : B20;
const int NEG20 = -A20;
const int? MAYBE20 = ();
const int DEF20 = MAYBE20 ?: 0;
const string TEMPLATE20 = string `${A20}-${S20}`;
const int SHIFTED20 = A20 << 2;
const int BITS20 = SHIFTED20 | (B20 & 7) ^ 1;

function run20() returns int {
    string s = string `${F20}${D20}${S20}${LIST20.length()}${MAP20.length()}${TEMPLATE20}${NESTED20.length()}`;
    return s.length() + PICK20 + NEG20 + DEF20 + BITS20;
}

const int A21 = 3;
const int B21 = A21 * 7 + 2;
const int C21 = (B21 - A21) % 5;
const float F21 = <float>B21 / 2.0;
const decimal D21 = 1.5d * 3;
const string S21 = "prefix" + "x";
const boolean FLAG21 = B21 > 10;
const int[] LIST21 = [A21, B21, C21];
const map<int> MAP21 = {a: A21, b: B21};
const map<map<int>> NESTED21 = {x: MAP21, y: {c: C21}};
const int PICK21 = FLAG21 ? A21 : B21;
const int NEG21 = -A21;
const int? MAYBE21 = ();
const int DEF21 = MAYBE21 ?: 0;
const string TEMPLATE21 = string `${A21}-${S21}`;
const int SHIFTED21 = A21 << 2;
const int BITS21 = SHIFTED21 | (B21 & 7) ^ 1;

function run21() returns int {
    string s = string `${F21}${D21}${S21}${LIST21.length()}${MAP21.length()}${TEMPLATE21}${NESTED21.length()}`;
    return s.length() + PICK21 + NEG21 + DEF21 + BITS21;
}

const int A22 = 3;
const int B22 = A22 * 7 + 2;
const int C22 = (B22 - A22) % 5;
const float F22 = <float>B22 / 2.0;
const decimal D22 = 1.5d * 3;
const string S22 = "prefix" + "x";
const boolean FLAG22 = B22 > 10;
const int[] LIST22 = [A22, B22, C22];
const map<int> MAP22 = {a: A22, b: B22};
const map<map<int>> NESTED22 = {x: MAP22, y: {c: C22}};
const int PICK22 = FLAG22 ? A22 : B22;
const int NEG22 = -A22;
const int? MAYBE22 = ();
const int DEF22 = MAYBE22 ?: 0;
const string TEMPLATE22 = string `${A22}-${S22}`;
const int SHIFTED22 = A22 << 2;
const int BITS22 = SHIFTED22 | (B22 & 7) ^ 1;

function run22() returns int {
    string s = string `${F22}${D22}${S22}${LIST22.length()}${MAP22.length()}${TEMPLATE22}${NESTED22.length()}`;
    return s.length() + PICK22 + NEG22 + DEF22 + BITS22;
}

const int A23 = 3;
const int B23 = A23 * 7 + 2;
const int C23 = (B23 - A23) % 5;
const float F23 = <float>B23 / 2.0;
const decimal D23 = 1.5d * 3;
const string S23 = "prefix" + "x";
const boolean FLAG23 = B23 > 10;
const int[] LIST23 = [A23, B23, C23];
const map<int> MAP23 = {a: A23, b: B23};
const map<map<int>> NESTED23 = {x: MAP23, y: {c: C23}};
const int PICK23 = FLAG23 ? A23 : B23;
const int NEG23 = -A23;
const int? MAYBE23 = ();
const int DEF23 = MAYBE23 ?: 0;
const string TEMPLATE23 = string `${A23}-${S23}`;
const int SHIFTED23 = A23 << 2;
const int BITS23 = SHIFTED23 | (B23 & 7) ^ 1;

function run23() returns int {
    string s = string `${F23}${D23}${S23}${LIST23.length()}${MAP23.length()}${TEMPLATE23}${NESTED23.length()}`;
    return s.length() + PICK23 + NEG23 + DEF23 + BITS23;
}

const int A24 = 3;
const int B24 = A24 * 7 + 2;
const int C24 = (B24 - A24) % 5;
const float F24 = <float>B24 / 2.0;
const decimal D24 = 1.5d * 3;
const string S24 = "prefix" + "x";
const boolean FLAG24 = B24 > 10;
const int[] LIST24 = [A24, B24, C24];
const map<int> MAP24 = {a: A24, b: B24};
const map<map<int>> NESTED24 = {x: MAP24, y: {c: C24}};
const int PICK24 = FLAG24 ? A24 : B24;
const int NEG24 = -A24;
const int? MAYBE24 = ();
const int DEF24 = MAYBE24 ?: 0;
const string TEMPLATE24 = string `${A24}-${S24}`;
const int SHIFTED24 = A24 << 2;
const int BITS24 = SHIFTED24 | (B24 & 7) ^ 1;

function run24() returns int {
    string s = string `${F24}${D24}${S24}${LIST24.length()}${MAP24.length()}${TEMPLATE24}${NESTED24.length()}`;
    return s.length() + PICK24 + NEG24 + DEF24 + BITS24;
}

const int A25 = 3;
const int B25 = A25 * 7 + 2;
const int C25 = (B25 - A25) % 5;
const float F25 = <float>B25 / 2.0;
const decimal D25 = 1.5d * 3;
const string S25 = "prefix" + "x";
const boolean FLAG25 = B25 > 10;
const int[] LIST25 = [A25, B25, C25];
const map<int> MAP25 = {a: A25, b: B25};
const map<map<int>> NESTED25 = {x: MAP25, y: {c: C25}};
const int PICK25 = FLAG25 ? A25 : B25;
const int NEG25 = -A25;
const int? MAYBE25 = ();
const int DEF25 = MAYBE25 ?: 0;
const string TEMPLATE25 = string `${A25}-${S25}`;
const int SHIFTED25 = A25 << 2;
const int BITS25 = SHIFTED25 | (B25 & 7) ^ 1;

function run25() returns int {
    string s = string `${F25}${D25}${S25}${LIST25.length()}${MAP25.length()}${TEMPLATE25}${NESTED25.length()}`;
    return s.length() + PICK25 + NEG25 + DEF25 + BITS25;
}

const int A26 = 3;
const int B26 = A26 * 7 + 2;
const int C26 = (B26 - A26) % 5;
const float F26 = <float>B26 / 2.0;
const decimal D26 = 1.5d * 3;
const string S26 = "prefix" + "x";
const boolean FLAG26 = B26 > 10;
const int[] LIST26 = [A26, B26, C26];
const map<int> MAP26 = {a: A26, b: B26};
const map<map<int>> NESTED26 = {x: MAP26, y: {c: C26}};
const int PICK26 = FLAG26 ? A26 : B26;
const int NEG26 = -A26;
const int? MAYBE26 = ();
const int DEF26 = MAYBE26 ?: 0;
const string TEMPLATE26 = string `${A26}-${S26}`;
const int SHIFTED26 = A26 << 2;
const int BITS26 = SHIFTED26 | (B26 & 7) ^ 1;

function run26() returns int {
    string s = string `${F26}${D26}${S26}${LIST26.length()}${MAP26.length()}${TEMPLATE26}${NESTED26.length()}`;
    return s.length() + PICK26 + NEG26 + DEF26 + BITS26;
}

const int A27 = 3;
const int B27 = A27 * 7 + 2;
const int C27 = (B27 - A27) % 5;
const float F27 = <float>B27 / 2.0;
const decimal D27 = 1.5d * 3;
const string S27 = "prefix" + "x";
const boolean FLAG27 = B27 > 10;
const int[] LIST27 = [A27, B27, C27];
const map<int> MAP27 = {a: A27, b: B27};
const map<map<int>> NESTED27 = {x: MAP27, y: {c: C27}};
const int PICK27 = FLAG27 ? A27 : B27;
const int NEG27 = -A27;
const int? MAYBE27 = ();
const int DEF27 = MAYBE27 ?: 0;
const string TEMPLATE27 = string `${A27}-${S27}`;
const int SHIFTED27 = A27 << 2;
const int BITS27 = SHIFTED27 | (B27 & 7) ^ 1;

function run27() returns int {
    string s = string `${F27}${D27}${S27}${LIST27.length()}${MAP27.length()}${TEMPLATE27}${NESTED27.length()}`;
    return s.length() + PICK27 + NEG27 + DEF27 + BITS27;
}

const int A28 = 3;
const int B28 = A28 * 7 + 2;
const int C28 = (B28 - A28) % 5;
const float F28 = <float>B28 / 2.0;
const decimal D28 = 1.5d * 3;
const string S28 = "prefix" + "x";
const boolean FLAG28 = B28 > 10;
const int[] LIST28 = [A28, B28, C28];
const map<int> MAP28 = {a: A28, b: B28};
const map<map<int>> NESTED28 = {x: MAP28, y: {c: C28}};
const int PICK28 = FLAG28 ? A28 : B28;
const int NEG28 = -A28;
const int? MAYBE28 = ();
const int DEF28 = MAYBE28 ?: 0;
const string TEMPLATE28 = string `${A28}-${S28}`;
const int SHIFTED28 = A28 << 2;
const int BITS28 = SHIFTED28 | (B28 & 7) ^ 1;

function run28() returns int {
    string s = string `${F28}${D28}${S28}${LIST28.length()}${MAP28.length()}${TEMPLATE28}${NESTED28.length()}`;
    return s.length() + PICK28 + NEG28 + DEF28 + BITS28;
}

const int A29 = 3;
const int B29 = A29 * 7 + 2;
const int C29 = (B29 - A29) % 5;
const float F29 = <float>B29 / 2.0;
const decimal D29 = 1.5d * 3;
const string S29 = "prefix" + "x";
const boolean FLAG29 = B29 > 10;
const int[] LIST29 = [A29, B29, C29];
const map<int> MAP29 = {a: A29, b: B29};
const map<map<int>> NESTED29 = {x: MAP29, y: {c: C29}};
const int PICK29 = FLAG29 ? A29 : B29;
const int NEG29 = -A29;
const int? MAYBE29 = ();
const int DEF29 = MAYBE29 ?: 0;
const string TEMPLATE29 = string `${A29}-${S29}`;
const int SHIFTED29 = A29 << 2;
const int BITS29 = SHIFTED29 | (B29 & 7) ^ 1;

function run29() returns int {
    string s = string `${F29}${D29}${S29}${LIST29.length()}${MAP29.length()}${TEMPLATE29}${NESTED29.length()}`;
    return s.length() + PICK29 + NEG29 + DEF29 + BITS29;
}

const int A30 = 3;
const int B30 = A30 * 7 + 2;
const int C30 = (B30 - A30) % 5;
const float F30 = <float>B30 / 2.0;
const decimal D30 = 1.5d * 3;
const string S30 = "prefix" + "x";
const boolean FLAG30 = B30 > 10;
const int[] LIST30 = [A30, B30, C30];
const map<int> MAP30 = {a: A30, b: B30};
const map<map<int>> NESTED30 = {x: MAP30, y: {c: C30}};
const int PICK30 = FLAG30 ? A30 : B30;
const int NEG30 = -A30;
const int? MAYBE30 = ();
const int DEF30 = MAYBE30 ?: 0;
const string TEMPLATE30 = string `${A30}-${S30}`;
const int SHIFTED30 = A30 << 2;
const int BITS30 = SHIFTED30 | (B30 & 7) ^ 1;

function run30() returns int {
    string s = string `${F30}${D30}${S30}${LIST30.length()}${MAP30.length()}${TEMPLATE30}${NESTED30.length()}`;
    return s.length() + PICK30 + NEG30 + DEF30 + BITS30;
}

const int A31 = 3;
const int B31 = A31 * 7 + 2;
const int C31 = (B31 - A31) % 5;
const float F31 = <float>B31 / 2.0;
const decimal D31 = 1.5d * 3;
const string S31 = "prefix" + "x";
const boolean FLAG31 = B31 > 10;
const int[] LIST31 = [A31, B31, C31];
const map<int> MAP31 = {a: A31, b: B31};
const map<map<int>> NESTED31 = {x: MAP31, y: {c: C31}};
const int PICK31 = FLAG31 ? A31 : B31;
const int NEG31 = -A31;
const int? MAYBE31 = ();
const int DEF31 = MAYBE31 ?: 0;
const string TEMPLATE31 = string `${A31}-${S31}`;
const int SHIFTED31 = A31 << 2;
const int BITS31 = SHIFTED31 | (B31 & 7) ^ 1;

function run31() returns int {
    string s = string `${F31}${D31}${S31}${LIST31.length()}${MAP31.length()}${TEMPLATE31}${NESTED31.length()}`;
    return s.length() + PICK31 + NEG31 + DEF31 + BITS31;
}

const int A32 = 3;
const int B32 = A32 * 7 + 2;
const int C32 = (B32 - A32) % 5;
const float F32 = <float>B32 / 2.0;
const decimal D32 = 1.5d * 3;
const string S32 = "prefix" + "x";
const boolean FLAG32 = B32 > 10;
const int[] LIST32 = [A32, B32, C32];
const map<int> MAP32 = {a: A32, b: B32};
const map<map<int>> NESTED32 = {x: MAP32, y: {c: C32}};
const int PICK32 = FLAG32 ? A32 : B32;
const int NEG32 = -A32;
const int? MAYBE32 = ();
const int DEF32 = MAYBE32 ?: 0;
const string TEMPLATE32 = string `${A32}-${S32}`;
const int SHIFTED32 = A32 << 2;
const int BITS32 = SHIFTED32 | (B32 & 7) ^ 1;

function run32() returns int {
    string s = string `${F32}${D32}${S32}${LIST32.length()}${MAP32.length()}${TEMPLATE32}${NESTED32.length()}`;
    return s.length() + PICK32 + NEG32 + DEF32 + BITS32;
}

const int A33 = 3;
const int B33 = A33 * 7 + 2;
const int C33 = (B33 - A33) % 5;
const float F33 = <float>B33 / 2.0;
const decimal D33 = 1.5d * 3;
const string S33 = "prefix" + "x";
const boolean FLAG33 = B33 > 10;
const int[] LIST33 = [A33, B33, C33];
const map<int> MAP33 = {a: A33, b: B33};
const map<map<int>> NESTED33 = {x: MAP33, y: {c: C33}};
const int PICK33 = FLAG33 ? A33 : B33;
const int NEG33 = -A33;
const int? MAYBE33 = ();
const int DEF33 = MAYBE33 ?: 0;
const string TEMPLATE33 = string `${A33}-${S33}`;
const int SHIFTED33 = A33 << 2;
const int BITS33 = SHIFTED33 | (B33 & 7) ^ 1;

function run33() returns int {
    string s = string `${F33}${D33}${S33}${LIST33.length()}${MAP33.length()}${TEMPLATE33}${NESTED33.length()}`;
    return s.length() + PICK33 + NEG33 + DEF33 + BITS33;
}

const int A34 = 3;
const int B34 = A34 * 7 + 2;
const int C34 = (B34 - A34) % 5;
const float F34 = <float>B34 / 2.0;
const decimal D34 = 1.5d * 3;
const string S34 = "prefix" + "x";
const boolean FLAG34 = B34 > 10;
const int[] LIST34 = [A34, B34, C34];
const map<int> MAP34 = {a: A34, b: B34};
const map<map<int>> NESTED34 = {x: MAP34, y: {c: C34}};
const int PICK34 = FLAG34 ? A34 : B34;
const int NEG34 = -A34;
const int? MAYBE34 = ();
const int DEF34 = MAYBE34 ?: 0;
const string TEMPLATE34 = string `${A34}-${S34}`;
const int SHIFTED34 = A34 << 2;
const int BITS34 = SHIFTED34 | (B34 & 7) ^ 1;

function run34() returns int {
    string s = string `${F34}${D34}${S34}${LIST34.length()}${MAP34.length()}${TEMPLATE34}${NESTED34.length()}`;
    return s.length() + PICK34 + NEG34 + DEF34 + BITS34;
}

const int A35 = 3;
const int B35 = A35 * 7 + 2;
const int C35 = (B35 - A35) % 5;
const float F35 = <float>B35 / 2.0;
const decimal D35 = 1.5d * 3;
const string S35 = "prefix" + "x";
const boolean FLAG35 = B35 > 10;
const int[] LIST35 = [A35, B35, C35];
const map<int> MAP35 = {a: A35, b: B35};
const map<map<int>> NESTED35 = {x: MAP35, y: {c: C35}};
const int PICK35 = FLAG35 ? A35 : B35;
const int NEG35 = -A35;
const int? MAYBE35 = ();
const int DEF35 = MAYBE35 ?: 0;
const string TEMPLATE35 = string `${A35}-${S35}`;
const int SHIFTED35 = A35 << 2;
const int BITS35 = SHIFTED35 | (B35 & 7) ^ 1;

function run35() returns int {
    string s = string `${F35}${D35}${S35}${LIST35.length()}${MAP35.length()}${TEMPLATE35}${NESTED35.length()}`;
    return s.length() + PICK35 + NEG35 + DEF35 + BITS35;
}

const int A36 = 3;
const int B36 = A36 * 7 + 2;
const int C36 = (B36 - A36) % 5;
const float F36 = <float>B36 / 2.0;
const decimal D36 = 1.5d * 3;
const string S36 = "prefix" + "x";
const boolean FLAG36 = B36 > 10;
const int[] LIST36 = [A36, B36, C36];
const map<int> MAP36 = {a: A36, b: B36};
const map<map<int>> NESTED36 = {x: MAP36, y: {c: C36}};
const int PICK36 = FLAG36 ? A36 : B36;
const int NEG36 = -A36;
const int? MAYBE36 = ();
const int DEF36 = MAYBE36 ?: 0;
const string TEMPLATE36 = string `${A36}-${S36}`;
const int SHIFTED36 = A36 << 2;
const int BITS36 = SHIFTED36 | (B36 & 7) ^ 1;

function run36() returns int {
    string s = string `${F36}${D36}${S36}${LIST36.length()}${MAP36.length()}${TEMPLATE36}${NESTED36.length()}`;
    return s.length() + PICK36 + NEG36 + DEF36 + BITS36;
}

const int A37 = 3;
const int B37 = A37 * 7 + 2;
const int C37 = (B37 - A37) % 5;
const float F37 = <float>B37 / 2.0;
const decimal D37 = 1.5d * 3;
const string S37 = "prefix" + "x";
const boolean FLAG37 = B37 > 10;
const int[] LIST37 = [A37, B37, C37];
const map<int> MAP37 = {a: A37, b: B37};
const map<map<int>> NESTED37 = {x: MAP37, y: {c: C37}};
const int PICK37 = FLAG37 ? A37 : B37;
const int NEG37 = -A37;
const int? MAYBE37 = ();
const int DEF37 = MAYBE37 ?: 0;
const string TEMPLATE37 = string `${A37}-${S37}`;
const int SHIFTED37 = A37 << 2;
const int BITS37 = SHIFTED37 | (B37 & 7) ^ 1;

function run37() returns int {
    string s = string `${F37}${D37}${S37}${LIST37.length()}${MAP37.length()}${TEMPLATE37}${NESTED37.length()}`;
    return s.length() + PICK37 + NEG37 + DEF37 + BITS37;
}

const int A38 = 3;
const int B38 = A38 * 7 + 2;
const int C38 = (B38 - A38) % 5;
const float F38 = <float>B38 / 2.0;
const decimal D38 = 1.5d * 3;
const string S38 = "prefix" + "x";
const boolean FLAG38 = B38 > 10;
const int[] LIST38 = [A38, B38, C38];
const map<int> MAP38 = {a: A38, b: B38};
const map<map<int>> NESTED38 = {x: MAP38, y: {c: C38}};
const int PICK38 = FLAG38 ? A38 : B38;
const int NEG38 = -A38;
const int? MAYBE38 = ();
const int DEF38 = MAYBE38 ?: 0;
const string TEMPLATE38 = string `${A38}-${S38}`;
const int SHIFTED38 = A38 << 2;
const int BITS38 = SHIFTED38 | (B38 & 7) ^ 1;

function run38() returns int {
    string s = string `${F38}${D38}${S38}${LIST38.length()}${MAP38.length()}${TEMPLATE38}${NESTED38.length()}`;
    return s.length() + PICK38 + NEG38 + DEF38 + BITS38;
}

const int A39 = 3;
const int B39 = A39 * 7 + 2;
const int C39 = (B39 - A39) % 5;
const float F39 = <float>B39 / 2.0;
const decimal D39 = 1.5d * 3;
const string S39 = "prefix" + "x";
const boolean FLAG39 = B39 > 10;
const int[] LIST39 = [A39, B39, C39];
const map<int> MAP39 = {a: A39, b: B39};
const map<map<int>> NESTED39 = {x: MAP39, y: {c: C39}};
const int PICK39 = FLAG39 ? A39 : B39;
const int NEG39 = -A39;
const int? MAYBE39 = ();
const int DEF39 = MAYBE39 ?: 0;
const string TEMPLATE39 = string `${A39}-${S39}`;
const int SHIFTED39 = A39 << 2;
const int BITS39 = SHIFTED39 | (B39 & 7) ^ 1;

function run39() returns int {
    string s = string `${F39}${D39}${S39}${LIST39.length()}${MAP39.length()}${TEMPLATE39}${NESTED39.length()}`;
    return s.length() + PICK39 + NEG39 + DEF39 + BITS39;
}

const int A40 = 3;
const int B40 = A40 * 7 + 2;
const int C40 = (B40 - A40) % 5;
const float F40 = <float>B40 / 2.0;
const decimal D40 = 1.5d * 3;
const string S40 = "prefix" + "x";
const boolean FLAG40 = B40 > 10;
const int[] LIST40 = [A40, B40, C40];
const map<int> MAP40 = {a: A40, b: B40};
const map<map<int>> NESTED40 = {x: MAP40, y: {c: C40}};
const int PICK40 = FLAG40 ? A40 : B40;
const int NEG40 = -A40;
const int? MAYBE40 = ();
const int DEF40 = MAYBE40 ?: 0;
const string TEMPLATE40 = string `${A40}-${S40}`;
const int SHIFTED40 = A40 << 2;
const int BITS40 = SHIFTED40 | (B40 & 7) ^ 1;

function run40() returns int {
    string s = string `${F40}${D40}${S40}${LIST40.length()}${MAP40.length()}${TEMPLATE40}${NESTED40.length()}`;
    return s.length() + PICK40 + NEG40 + DEF40 + BITS40;
}

const int A41 = 3;
const int B41 = A41 * 7 + 2;
const int C41 = (B41 - A41) % 5;
const float F41 = <float>B41 / 2.0;
const decimal D41 = 1.5d * 3;
const string S41 = "prefix" + "x";
const boolean FLAG41 = B41 > 10;
const int[] LIST41 = [A41, B41, C41];
const map<int> MAP41 = {a: A41, b: B41};
const map<map<int>> NESTED41 = {x: MAP41, y: {c: C41}};
const int PICK41 = FLAG41 ? A41 : B41;
const int NEG41 = -A41;
const int? MAYBE41 = ();
const int DEF41 = MAYBE41 ?: 0;
const string TEMPLATE41 = string `${A41}-${S41}`;
const int SHIFTED41 = A41 << 2;
const int BITS41 = SHIFTED41 | (B41 & 7) ^ 1;

function run41() returns int {
    string s = string `${F41}${D41}${S41}${LIST41.length()}${MAP41.length()}${TEMPLATE41}${NESTED41.length()}`;
    return s.length() + PICK41 + NEG41 + DEF41 + BITS41;
}

const int A42 = 3;
const int B42 = A42 * 7 + 2;
const int C42 = (B42 - A42) % 5;
const float F42 = <float>B42 / 2.0;
const decimal D42 = 1.5d * 3;
const string S42 = "prefix" + "x";
const boolean FLAG42 = B42 > 10;
const int[] LIST42 = [A42, B42, C42];
const map<int> MAP42 = {a: A42, b: B42};
const map<map<int>> NESTED42 = {x: MAP42, y: {c: C42}};
const int PICK42 = FLAG42 ? A42 : B42;
const int NEG42 = -A42;
const int? MAYBE42 = ();
const int DEF42 = MAYBE42 ?: 0;
const string TEMPLATE42 = string `${A42}-${S42}`;
const int SHIFTED42 = A42 << 2;
const int BITS42 = SHIFTED42 | (B42 & 7) ^ 1;

function run42() returns int {
    string s = string `${F42}${D42}${S42}${LIST42.length()}${MAP42.length()}${TEMPLATE42}${NESTED42.length()}`;
    return s.length() + PICK42 + NEG42 + DEF42 + BITS42;
}

const int A43 = 3;
const int B43 = A43 * 7 + 2;
const int C43 = (B43 - A43) % 5;
const float F43 = <float>B43 / 2.0;
const decimal D43 = 1.5d * 3;
const string S43 = "prefix" + "x";
const boolean FLAG43 = B43 > 10;
const int[] LIST43 = [A43, B43, C43];
const map<int> MAP43 = {a: A43, b: B43};
const map<map<int>> NESTED43 = {x: MAP43, y: {c: C43}};
const int PICK43 = FLAG43 ? A43 : B43;
const int NEG43 = -A43;
const int? MAYBE43 = ();
const int DEF43 = MAYBE43 ?: 0;
const string TEMPLATE43 = string `${A43}-${S43}`;
const int SHIFTED43 = A43 << 2;
const int BITS43 = SHIFTED43 | (B43 & 7) ^ 1;

function run43() returns int {
    string s = string `${F43}${D43}${S43}${LIST43.length()}${MAP43.length()}${TEMPLATE43}${NESTED43.length()}`;
    return s.length() + PICK43 + NEG43 + DEF43 + BITS43;
}

const int A44 = 3;
const int B44 = A44 * 7 + 2;
const int C44 = (B44 - A44) % 5;
const float F44 = <float>B44 / 2.0;
const decimal D44 = 1.5d * 3;
const string S44 = "prefix" + "x";
const boolean FLAG44 = B44 > 10;
const int[] LIST44 = [A44, B44, C44];
const map<int> MAP44 = {a: A44, b: B44};
const map<map<int>> NESTED44 = {x: MAP44, y: {c: C44}};
const int PICK44 = FLAG44 ? A44 : B44;
const int NEG44 = -A44;
const int? MAYBE44 = ();
const int DEF44 = MAYBE44 ?: 0;
const string TEMPLATE44 = string `${A44}-${S44}`;
const int SHIFTED44 = A44 << 2;
const int BITS44 = SHIFTED44 | (B44 & 7) ^ 1;

function run44() returns int {
    string s = string `${F44}${D44}${S44}${LIST44.length()}${MAP44.length()}${TEMPLATE44}${NESTED44.length()}`;
    return s.length() + PICK44 + NEG44 + DEF44 + BITS44;
}

const int A45 = 3;
const int B45 = A45 * 7 + 2;
const int C45 = (B45 - A45) % 5;
const float F45 = <float>B45 / 2.0;
const decimal D45 = 1.5d * 3;
const string S45 = "prefix" + "x";
const boolean FLAG45 = B45 > 10;
const int[] LIST45 = [A45, B45, C45];
const map<int> MAP45 = {a: A45, b: B45};
const map<map<int>> NESTED45 = {x: MAP45, y: {c: C45}};
const int PICK45 = FLAG45 ? A45 : B45;
const int NEG45 = -A45;
const int? MAYBE45 = ();
const int DEF45 = MAYBE45 ?: 0;
const string TEMPLATE45 = string `${A45}-${S45}`;
const int SHIFTED45 = A45 << 2;
const int BITS45 = SHIFTED45 | (B45 & 7) ^ 1;

function run45() returns int {
    string s = string `${F45}${D45}${S45}${LIST45.length()}${MAP45.length()}${TEMPLATE45}${NESTED45.length()}`;
    return s.length() + PICK45 + NEG45 + DEF45 + BITS45;
}

const int A46 = 3;
const int B46 = A46 * 7 + 2;
const int C46 = (B46 - A46) % 5;
const float F46 = <float>B46 / 2.0;
const decimal D46 = 1.5d * 3;
const string S46 = "prefix" + "x";
const boolean FLAG46 = B46 > 10;
const int[] LIST46 = [A46, B46, C46];
const map<int> MAP46 = {a: A46, b: B46};
const map<map<int>> NESTED46 = {x: MAP46, y: {c: C46}};
const int PICK46 = FLAG46 ? A46 : B46;
const int NEG46 = -A46;
const int? MAYBE46 = ();
const int DEF46 = MAYBE46 ?: 0;
const string TEMPLATE46 = string `${A46}-${S46}`;
const int SHIFTED46 = A46 << 2;
const int BITS46 = SHIFTED46 | (B46 & 7) ^ 1;

function run46() returns int {
    string s = string `${F46}${D46}${S46}${LIST46.length()}${MAP46.length()}${TEMPLATE46}${NESTED46.length()}`;
    return s.length() + PICK46 + NEG46 + DEF46 + BITS46;
}

const int A47 = 3;
const int B47 = A47 * 7 + 2;
const int C47 = (B47 - A47) % 5;
const float F47 = <float>B47 / 2.0;
const decimal D47 = 1.5d * 3;
const string S47 = "prefix" + "x";
const boolean FLAG47 = B47 > 10;
const int[] LIST47 = [A47, B47, C47];
const map<int> MAP47 = {a: A47, b: B47};
const map<map<int>> NESTED47 = {x: MAP47, y: {c: C47}};
const int PICK47 = FLAG47 ? A47 : B47;
const int NEG47 = -A47;
const int? MAYBE47 = ();
const int DEF47 = MAYBE47 ?: 0;
const string TEMPLATE47 = string `${A47}-${S47}`;
const int SHIFTED47 = A47 << 2;
const int BITS47 = SHIFTED47 | (B47 & 7) ^ 1;

function run47() returns int {
    string s = string `${F47}${D47}${S47}${LIST47.length()}${MAP47.length()}${TEMPLATE47}${NESTED47.length()}`;
    return s.length() + PICK47 + NEG47 + DEF47 + BITS47;
}

const int A48 = 3;
const int B48 = A48 * 7 + 2;
const int C48 = (B48 - A48) % 5;
const float F48 = <float>B48 / 2.0;
const decimal D48 = 1.5d * 3;
const string S48 = "prefix" + "x";
const boolean FLAG48 = B48 > 10;
const int[] LIST48 = [A48, B48, C48];
const map<int> MAP48 = {a: A48, b: B48};
const map<map<int>> NESTED48 = {x: MAP48, y: {c: C48}};
const int PICK48 = FLAG48 ? A48 : B48;
const int NEG48 = -A48;
const int? MAYBE48 = ();
const int DEF48 = MAYBE48 ?: 0;
const string TEMPLATE48 = string `${A48}-${S48}`;
const int SHIFTED48 = A48 << 2;
const int BITS48 = SHIFTED48 | (B48 & 7) ^ 1;

function run48() returns int {
    string s = string `${F48}${D48}${S48}${LIST48.length()}${MAP48.length()}${TEMPLATE48}${NESTED48.length()}`;
    return s.length() + PICK48 + NEG48 + DEF48 + BITS48;
}

const int A49 = 3;
const int B49 = A49 * 7 + 2;
const int C49 = (B49 - A49) % 5;
const float F49 = <float>B49 / 2.0;
const decimal D49 = 1.5d * 3;
const string S49 = "prefix" + "x";
const boolean FLAG49 = B49 > 10;
const int[] LIST49 = [A49, B49, C49];
const map<int> MAP49 = {a: A49, b: B49};
const map<map<int>> NESTED49 = {x: MAP49, y: {c: C49}};
const int PICK49 = FLAG49 ? A49 : B49;
const int NEG49 = -A49;
const int? MAYBE49 = ();
const int DEF49 = MAYBE49 ?: 0;
const string TEMPLATE49 = string `${A49}-${S49}`;
const int SHIFTED49 = A49 << 2;
const int BITS49 = SHIFTED49 | (B49 & 7) ^ 1;

function run49() returns int {
    string s = string `${F49}${D49}${S49}${LIST49.length()}${MAP49.length()}${TEMPLATE49}${NESTED49.length()}`;
    return s.length() + PICK49 + NEG49 + DEF49 + BITS49;
}

const int A50 = 3;
const int B50 = A50 * 7 + 2;
const int C50 = (B50 - A50) % 5;
const float F50 = <float>B50 / 2.0;
const decimal D50 = 1.5d * 3;
const string S50 = "prefix" + "x";
const boolean FLAG50 = B50 > 10;
const int[] LIST50 = [A50, B50, C50];
const map<int> MAP50 = {a: A50, b: B50};
const map<map<int>> NESTED50 = {x: MAP50, y: {c: C50}};
const int PICK50 = FLAG50 ? A50 : B50;
const int NEG50 = -A50;
const int? MAYBE50 = ();
const int DEF50 = MAYBE50 ?: 0;
const string TEMPLATE50 = string `${A50}-${S50}`;
const int SHIFTED50 = A50 << 2;
const int BITS50 = SHIFTED50 | (B50 & 7) ^ 1;

function run50() returns int {
    string s = string `${F50}${D50}${S50}${LIST50.length()}${MAP50.length()}${TEMPLATE50}${NESTED50.length()}`;
    return s.length() + PICK50 + NEG50 + DEF50 + BITS50;
}

const int A51 = 3;
const int B51 = A51 * 7 + 2;
const int C51 = (B51 - A51) % 5;
const float F51 = <float>B51 / 2.0;
const decimal D51 = 1.5d * 3;
const string S51 = "prefix" + "x";
const boolean FLAG51 = B51 > 10;
const int[] LIST51 = [A51, B51, C51];
const map<int> MAP51 = {a: A51, b: B51};
const map<map<int>> NESTED51 = {x: MAP51, y: {c: C51}};
const int PICK51 = FLAG51 ? A51 : B51;
const int NEG51 = -A51;
const int? MAYBE51 = ();
const int DEF51 = MAYBE51 ?: 0;
const string TEMPLATE51 = string `${A51}-${S51}`;
const int SHIFTED51 = A51 << 2;
const int BITS51 = SHIFTED51 | (B51 & 7) ^ 1;

function run51() returns int {
    string s = string `${F51}${D51}${S51}${LIST51.length()}${MAP51.length()}${TEMPLATE51}${NESTED51.length()}`;
    return s.length() + PICK51 + NEG51 + DEF51 + BITS51;
}

const int A52 = 3;
const int B52 = A52 * 7 + 2;
const int C52 = (B52 - A52) % 5;
const float F52 = <float>B52 / 2.0;
const decimal D52 = 1.5d * 3;
const string S52 = "prefix" + "x";
const boolean FLAG52 = B52 > 10;
const int[] LIST52 = [A52, B52, C52];
const map<int> MAP52 = {a: A52, b: B52};
const map<map<int>> NESTED52 = {x: MAP52, y: {c: C52}};
const int PICK52 = FLAG52 ? A52 : B52;
const int NEG52 = -A52;
const int? MAYBE52 = ();
const int DEF52 = MAYBE52 ?: 0;
const string TEMPLATE52 = string `${A52}-${S52}`;
const int SHIFTED52 = A52 << 2;
const int BITS52 = SHIFTED52 | (B52 & 7) ^ 1;

function run52() returns int {
    string s = string `${F52}${D52}${S52}${LIST52.length()}${MAP52.length()}${TEMPLATE52}${NESTED52.length()}`;
    return s.length() + PICK52 + NEG52 + DEF52 + BITS52;
}

const int A53 = 3;
const int B53 = A53 * 7 + 2;
const int C53 = (B53 - A53) % 5;
const float F53 = <float>B53 / 2.0;
const decimal D53 = 1.5d * 3;
const string S53 = "prefix" + "x";
const boolean FLAG53 = B53 > 10;
const int[] LIST53 = [A53, B53, C53];
const map<int> MAP53 = {a: A53, b: B53};
const map<map<int>> NESTED53 = {x: MAP53, y: {c: C53}};
const int PICK53 = FLAG53 ? A53 : B53;
const int NEG53 = -A53;
const int? MAYBE53 = ();
const int DEF53 = MAYBE53 ?: 0;
const string TEMPLATE53 = string `${A53}-${S53}`;
const int SHIFTED53 = A53 << 2;
const int BITS53 = SHIFTED53 | (B53 & 7) ^ 1;

function run53() returns int {
    string s = string `${F53}${D53}${S53}${LIST53.length()}${MAP53.length()}${TEMPLATE53}${NESTED53.length()}`;
    return s.length() + PICK53 + NEG53 + DEF53 + BITS53;
}

const int A54 = 3;
const int B54 = A54 * 7 + 2;
const int C54 = (B54 - A54) % 5;
const float F54 = <float>B54 / 2.0;
const decimal D54 = 1.5d * 3;
const string S54 = "prefix" + "x";
const boolean FLAG54 = B54 > 10;
const int[] LIST54 = [A54, B54, C54];
const map<int> MAP54 = {a: A54, b: B54};
const map<map<int>> NESTED54 = {x: MAP54, y: {c: C54}};
const int PICK54 = FLAG54 ? A54 : B54;
const int NEG54 = -A54;
const int? MAYBE54 = ();
const int DEF54 = MAYBE54 ?: 0;
const string TEMPLATE54 = string `${A54}-${S54}`;
const int SHIFTED54 = A54 << 2;
const int BITS54 = SHIFTED54 | (B54 & 7) ^ 1;

function run54() returns int {
    string s = string `${F54}${D54}${S54}${LIST54.length()}${MAP54.length()}${TEMPLATE54}${NESTED54.length()}`;
    return s.length() + PICK54 + NEG54 + DEF54 + BITS54;
}

const int A55 = 3;
const int B55 = A55 * 7 + 2;
const int C55 = (B55 - A55) % 5;
const float F55 = <float>B55 / 2.0;
const decimal D55 = 1.5d * 3;
const string S55 = "prefix" + "x";
const boolean FLAG55 = B55 > 10;
const int[] LIST55 = [A55, B55, C55];
const map<int> MAP55 = {a: A55, b: B55};
const map<map<int>> NESTED55 = {x: MAP55, y: {c: C55}};
const int PICK55 = FLAG55 ? A55 : B55;
const int NEG55 = -A55;
const int? MAYBE55 = ();
const int DEF55 = MAYBE55 ?: 0;
const string TEMPLATE55 = string `${A55}-${S55}`;
const int SHIFTED55 = A55 << 2;
const int BITS55 = SHIFTED55 | (B55 & 7) ^ 1;

function run55() returns int {
    string s = string `${F55}${D55}${S55}${LIST55.length()}${MAP55.length()}${TEMPLATE55}${NESTED55.length()}`;
    return s.length() + PICK55 + NEG55 + DEF55 + BITS55;
}

const int A56 = 3;
const int B56 = A56 * 7 + 2;
const int C56 = (B56 - A56) % 5;
const float F56 = <float>B56 / 2.0;
const decimal D56 = 1.5d * 3;
const string S56 = "prefix" + "x";
const boolean FLAG56 = B56 > 10;
const int[] LIST56 = [A56, B56, C56];
const map<int> MAP56 = {a: A56, b: B56};
const map<map<int>> NESTED56 = {x: MAP56, y: {c: C56}};
const int PICK56 = FLAG56 ? A56 : B56;
const int NEG56 = -A56;
const int? MAYBE56 = ();
const int DEF56 = MAYBE56 ?: 0;
const string TEMPLATE56 = string `${A56}-${S56}`;
const int SHIFTED56 = A56 << 2;
const int BITS56 = SHIFTED56 | (B56 & 7) ^ 1;

function run56() returns int {
    string s = string `${F56}${D56}${S56}${LIST56.length()}${MAP56.length()}${TEMPLATE56}${NESTED56.length()}`;
    return s.length() + PICK56 + NEG56 + DEF56 + BITS56;
}

const int A57 = 3;
const int B57 = A57 * 7 + 2;
const int C57 = (B57 - A57) % 5;
const float F57 = <float>B57 / 2.0;
const decimal D57 = 1.5d * 3;
const string S57 = "prefix" + "x";
const boolean FLAG57 = B57 > 10;
const int[] LIST57 = [A57, B57, C57];
const map<int> MAP57 = {a: A57, b: B57};
const map<map<int>> NESTED57 = {x: MAP57, y: {c: C57}};
const int PICK57 = FLAG57 ? A57 : B57;
const int NEG57 = -A57;
const int? MAYBE57 = ();
const int DEF57 = MAYBE57 ?: 0;
const string TEMPLATE57 = string `${A57}-${S57}`;
const int SHIFTED57 = A57 << 2;
const int BITS57 = SHIFTED57 | (B57 & 7) ^ 1;

function run57() returns int {
    string s = string `${F57}${D57}${S57}${LIST57.length()}${MAP57.length()}${TEMPLATE57}${NESTED57.length()}`;
    return s.length() + PICK57 + NEG57 + DEF57 + BITS57;
}

const int A58 = 3;
const int B58 = A58 * 7 + 2;
const int C58 = (B58 - A58) % 5;
const float F58 = <float>B58 / 2.0;
const decimal D58 = 1.5d * 3;
const string S58 = "prefix" + "x";
const boolean FLAG58 = B58 > 10;
const int[] LIST58 = [A58, B58, C58];
const map<int> MAP58 = {a: A58, b: B58};
const map<map<int>> NESTED58 = {x: MAP58, y: {c: C58}};
const int PICK58 = FLAG58 ? A58 : B58;
const int NEG58 = -A58;
const int? MAYBE58 = ();
const int DEF58 = MAYBE58 ?: 0;
const string TEMPLATE58 = string `${A58}-${S58}`;
const int SHIFTED58 = A58 << 2;
const int BITS58 = SHIFTED58 | (B58 & 7) ^ 1;

function run58() returns int {
    string s = string `${F58}${D58}${S58}${LIST58.length()}${MAP58.length()}${TEMPLATE58}${NESTED58.length()}`;
    return s.length() + PICK58 + NEG58 + DEF58 + BITS58;
}

const int A59 = 3;
const int B59 = A59 * 7 + 2;
const int C59 = (B59 - A59) % 5;
const float F59 = <float>B59 / 2.0;
const decimal D59 = 1.5d * 3;
const string S59 = "prefix" + "x";
const boolean FLAG59 = B59 > 10;
const int[] LIST59 = [A59, B59, C59];
const map<int> MAP59 = {a: A59, b: B59};
const map<map<int>> NESTED59 = {x: MAP59, y: {c: C59}};
const int PICK59 = FLAG59 ? A59 : B59;
const int NEG59 = -A59;
const int? MAYBE59 = ();
const int DEF59 = MAYBE59 ?: 0;
const string TEMPLATE59 = string `${A59}-${S59}`;
const int SHIFTED59 = A59 << 2;
const int BITS59 = SHIFTED59 | (B59 & 7) ^ 1;

function run59() returns int {
    string s = string `${F59}${D59}${S59}${LIST59.length()}${MAP59.length()}${TEMPLATE59}${NESTED59.length()}`;
    return s.length() + PICK59 + NEG59 + DEF59 + BITS59;
}

const int A60 = 3;
const int B60 = A60 * 7 + 2;
const int C60 = (B60 - A60) % 5;
const float F60 = <float>B60 / 2.0;
const decimal D60 = 1.5d * 3;
const string S60 = "prefix" + "x";
const boolean FLAG60 = B60 > 10;
const int[] LIST60 = [A60, B60, C60];
const map<int> MAP60 = {a: A60, b: B60};
const map<map<int>> NESTED60 = {x: MAP60, y: {c: C60}};
const int PICK60 = FLAG60 ? A60 : B60;
const int NEG60 = -A60;
const int? MAYBE60 = ();
const int DEF60 = MAYBE60 ?: 0;
const string TEMPLATE60 = string `${A60}-${S60}`;
const int SHIFTED60 = A60 << 2;
const int BITS60 = SHIFTED60 | (B60 & 7) ^ 1;

function run60() returns int {
    string s = string `${F60}${D60}${S60}${LIST60.length()}${MAP60.length()}${TEMPLATE60}${NESTED60.length()}`;
    return s.length() + PICK60 + NEG60 + DEF60 + BITS60;
}

const int A61 = 3;
const int B61 = A61 * 7 + 2;
const int C61 = (B61 - A61) % 5;
const float F61 = <float>B61 / 2.0;
const decimal D61 = 1.5d * 3;
const string S61 = "prefix" + "x";
const boolean FLAG61 = B61 > 10;
const int[] LIST61 = [A61, B61, C61];
const map<int> MAP61 = {a: A61, b: B61};
const map<map<int>> NESTED61 = {x: MAP61, y: {c: C61}};
const int PICK61 = FLAG61 ? A61 : B61;
const int NEG61 = -A61;
const int? MAYBE61 = ();
const int DEF61 = MAYBE61 ?: 0;
const string TEMPLATE61 = string `${A61}-${S61}`;
const int SHIFTED61 = A61 << 2;
const int BITS61 = SHIFTED61 | (B61 & 7) ^ 1;

function run61() returns int {
    string s = string `${F61}${D61}${S61}${LIST61.length()}${MAP61.length()}${TEMPLATE61}${NESTED61.length()}`;
    return s.length() + PICK61 + NEG61 + DEF61 + BITS61;
}

const int A62 = 3;
const int B62 = A62 * 7 + 2;
const int C62 = (B62 - A62) % 5;
const float F62 = <float>B62 / 2.0;
const decimal D62 = 1.5d * 3;
const string S62 = "prefix" + "x";
const boolean FLAG62 = B62 > 10;
const int[] LIST62 = [A62, B62, C62];
const map<int> MAP62 = {a: A62, b: B62};
const map<map<int>> NESTED62 = {x: MAP62, y: {c: C62}};
const int PICK62 = FLAG62 ? A62 : B62;
const int NEG62 = -A62;
const int? MAYBE62 = ();
const int DEF62 = MAYBE62 ?: 0;
const string TEMPLATE62 = string `${A62}-${S62}`;
const int SHIFTED62 = A62 << 2;
const int BITS62 = SHIFTED62 | (B62 & 7) ^ 1;

function run62() returns int {
    string s = string `${F62}${D62}${S62}${LIST62.length()}${MAP62.length()}${TEMPLATE62}${NESTED62.length()}`;
    return s.length() + PICK62 + NEG62 + DEF62 + BITS62;
}

const int A63 = 3;
const int B63 = A63 * 7 + 2;
const int C63 = (B63 - A63) % 5;
const float F63 = <float>B63 / 2.0;
const decimal D63 = 1.5d * 3;
const string S63 = "prefix" + "x";
const boolean FLAG63 = B63 > 10;
const int[] LIST63 = [A63, B63, C63];
const map<int> MAP63 = {a: A63, b: B63};
const map<map<int>> NESTED63 = {x: MAP63, y: {c: C63}};
const int PICK63 = FLAG63 ? A63 : B63;
const int NEG63 = -A63;
const int? MAYBE63 = ();
const int DEF63 = MAYBE63 ?: 0;
const string TEMPLATE63 = string `${A63}-${S63}`;
const int SHIFTED63 = A63 << 2;
const int BITS63 = SHIFTED63 | (B63 & 7) ^ 1;

function run63() returns int {
    string s = string `${F63}${D63}${S63}${LIST63.length()}${MAP63.length()}${TEMPLATE63}${NESTED63.length()}`;
    return s.length() + PICK63 + NEG63 + DEF63 + BITS63;
}

const int A64 = 3;
const int B64 = A64 * 7 + 2;
const int C64 = (B64 - A64) % 5;
const float F64 = <float>B64 / 2.0;
const decimal D64 = 1.5d * 3;
const string S64 = "prefix" + "x";
const boolean FLAG64 = B64 > 10;
const int[] LIST64 = [A64, B64, C64];
const map<int> MAP64 = {a: A64, b: B64};
const map<map<int>> NESTED64 = {x: MAP64, y: {c: C64}};
const int PICK64 = FLAG64 ? A64 : B64;
const int NEG64 = -A64;
const int? MAYBE64 = ();
const int DEF64 = MAYBE64 ?: 0;
const string TEMPLATE64 = string `${A64}-${S64}`;
const int SHIFTED64 = A64 << 2;
const int BITS64 = SHIFTED64 | (B64 & 7) ^ 1;

function run64() returns int {
    string s = string `${F64}${D64}${S64}${LIST64.length()}${MAP64.length()}${TEMPLATE64}${NESTED64.length()}`;
    return s.length() + PICK64 + NEG64 + DEF64 + BITS64;
}

const int A65 = 3;
const int B65 = A65 * 7 + 2;
const int C65 = (B65 - A65) % 5;
const float F65 = <float>B65 / 2.0;
const decimal D65 = 1.5d * 3;
const string S65 = "prefix" + "x";
const boolean FLAG65 = B65 > 10;
const int[] LIST65 = [A65, B65, C65];
const map<int> MAP65 = {a: A65, b: B65};
const map<map<int>> NESTED65 = {x: MAP65, y: {c: C65}};
const int PICK65 = FLAG65 ? A65 : B65;
const int NEG65 = -A65;
const int? MAYBE65 = ();
const int DEF65 = MAYBE65 ?: 0;
const string TEMPLATE65 = string `${A65}-${S65}`;
const int SHIFTED65 = A65 << 2;
const int BITS65 = SHIFTED65 | (B65 & 7) ^ 1;

function run65() returns int {
    string s = string `${F65}${D65}${S65}${LIST65.length()}${MAP65.length()}${TEMPLATE65}${NESTED65.length()}`;
    return s.length() + PICK65 + NEG65 + DEF65 + BITS65;
}

const int A66 = 3;
const int B66 = A66 * 7 + 2;
const int C66 = (B66 - A66) % 5;
const float F66 = <float>B66 / 2.0;
const decimal D66 = 1.5d * 3;
const string S66 = "prefix" + "x";
const boolean FLAG66 = B66 > 10;
const int[] LIST66 = [A66, B66, C66];
const map<int> MAP66 = {a: A66, b: B66};
const map<map<int>> NESTED66 = {x: MAP66, y: {c: C66}};
const int PICK66 = FLAG66 ? A66 : B66;
const int NEG66 = -A66;
const int? MAYBE66 = ();
const int DEF66 = MAYBE66 ?: 0;
const string TEMPLATE66 = string `${A66}-${S66}`;
const int SHIFTED66 = A66 << 2;
const int BITS66 = SHIFTED66 | (B66 & 7) ^ 1;

function run66() returns int {
    string s = string `${F66}${D66}${S66}${LIST66.length()}${MAP66.length()}${TEMPLATE66}${NESTED66.length()}`;
    return s.length() + PICK66 + NEG66 + DEF66 + BITS66;
}

const int A67 = 3;
const int B67 = A67 * 7 + 2;
const int C67 = (B67 - A67) % 5;
const float F67 = <float>B67 / 2.0;
const decimal D67 = 1.5d * 3;
const string S67 = "prefix" + "x";
const boolean FLAG67 = B67 > 10;
const int[] LIST67 = [A67, B67, C67];
const map<int> MAP67 = {a: A67, b: B67};
const map<map<int>> NESTED67 = {x: MAP67, y: {c: C67}};
const int PICK67 = FLAG67 ? A67 : B67;
const int NEG67 = -A67;
const int? MAYBE67 = ();
const int DEF67 = MAYBE67 ?: 0;
const string TEMPLATE67 = string `${A67}-${S67}`;
const int SHIFTED67 = A67 << 2;
const int BITS67 = SHIFTED67 | (B67 & 7) ^ 1;

function run67() returns int {
    string s = string `${F67}${D67}${S67}${LIST67.length()}${MAP67.length()}${TEMPLATE67}${NESTED67.length()}`;
    return s.length() + PICK67 + NEG67 + DEF67 + BITS67;
}

const int A68 = 3;
const int B68 = A68 * 7 + 2;
const int C68 = (B68 - A68) % 5;
const float F68 = <float>B68 / 2.0;
const decimal D68 = 1.5d * 3;
const string S68 = "prefix" + "x";
const boolean FLAG68 = B68 > 10;
const int[] LIST68 = [A68, B68, C68];
const map<int> MAP68 = {a: A68, b: B68};
const map<map<int>> NESTED68 = {x: MAP68, y: {c: C68}};
const int PICK68 = FLAG68 ? A68 : B68;
const int NEG68 = -A68;
const int? MAYBE68 = ();
const int DEF68 = MAYBE68 ?: 0;
const string TEMPLATE68 = string `${A68}-${S68}`;
const int SHIFTED68 = A68 << 2;
const int BITS68 = SHIFTED68 | (B68 & 7) ^ 1;

function run68() returns int {
    string s = string `${F68}${D68}${S68}${LIST68.length()}${MAP68.length()}${TEMPLATE68}${NESTED68.length()}`;
    return s.length() + PICK68 + NEG68 + DEF68 + BITS68;
}

const int A69 = 3;
const int B69 = A69 * 7 + 2;
const int C69 = (B69 - A69) % 5;
const float F69 = <float>B69 / 2.0;
const decimal D69 = 1.5d * 3;
const string S69 = "prefix" + "x";
const boolean FLAG69 = B69 > 10;
const int[] LIST69 = [A69, B69, C69];
const map<int> MAP69 = {a: A69, b: B69};
const map<map<int>> NESTED69 = {x: MAP69, y: {c: C69}};
const int PICK69 = FLAG69 ? A69 : B69;
const int NEG69 = -A69;
const int? MAYBE69 = ();
const int DEF69 = MAYBE69 ?: 0;
const string TEMPLATE69 = string `${A69}-${S69}`;
const int SHIFTED69 = A69 << 2;
const int BITS69 = SHIFTED69 | (B69 & 7) ^ 1;

function run69() returns int {
    string s = string `${F69}${D69}${S69}${LIST69.length()}${MAP69.length()}${TEMPLATE69}${NESTED69.length()}`;
    return s.length() + PICK69 + NEG69 + DEF69 + BITS69;
}

const int A70 = 3;
const int B70 = A70 * 7 + 2;
const int C70 = (B70 - A70) % 5;
const float F70 = <float>B70 / 2.0;
const decimal D70 = 1.5d * 3;
const string S70 = "prefix" + "x";
const boolean FLAG70 = B70 > 10;
const int[] LIST70 = [A70, B70, C70];
const map<int> MAP70 = {a: A70, b: B70};
const map<map<int>> NESTED70 = {x: MAP70, y: {c: C70}};
const int PICK70 = FLAG70 ? A70 : B70;
const int NEG70 = -A70;
const int? MAYBE70 = ();
const int DEF70 = MAYBE70 ?: 0;
const string TEMPLATE70 = string `${A70}-${S70}`;
const int SHIFTED70 = A70 << 2;
const int BITS70 = SHIFTED70 | (B70 & 7) ^ 1;

function run70() returns int {
    string s = string `${F70}${D70}${S70}${LIST70.length()}${MAP70.length()}${TEMPLATE70}${NESTED70.length()}`;
    return s.length() + PICK70 + NEG70 + DEF70 + BITS70;
}

const int A71 = 3;
const int B71 = A71 * 7 + 2;
const int C71 = (B71 - A71) % 5;
const float F71 = <float>B71 / 2.0;
const decimal D71 = 1.5d * 3;
const string S71 = "prefix" + "x";
const boolean FLAG71 = B71 > 10;
const int[] LIST71 = [A71, B71, C71];
const map<int> MAP71 = {a: A71, b: B71};
const map<map<int>> NESTED71 = {x: MAP71, y: {c: C71}};
const int PICK71 = FLAG71 ? A71 : B71;
const int NEG71 = -A71;
const int? MAYBE71 = ();
const int DEF71 = MAYBE71 ?: 0;
const string TEMPLATE71 = string `${A71}-${S71}`;
const int SHIFTED71 = A71 << 2;
const int BITS71 = SHIFTED71 | (B71 & 7) ^ 1;

function run71() returns int {
    string s = string `${F71}${D71}${S71}${LIST71.length()}${MAP71.length()}${TEMPLATE71}${NESTED71.length()}`;
    return s.length() + PICK71 + NEG71 + DEF71 + BITS71;
}

const int A72 = 3;
const int B72 = A72 * 7 + 2;
const int C72 = (B72 - A72) % 5;
const float F72 = <float>B72 / 2.0;
const decimal D72 = 1.5d * 3;
const string S72 = "prefix" + "x";
const boolean FLAG72 = B72 > 10;
const int[] LIST72 = [A72, B72, C72];
const map<int> MAP72 = {a: A72, b: B72};
const map<map<int>> NESTED72 = {x: MAP72, y: {c: C72}};
const int PICK72 = FLAG72 ? A72 : B72;
const int NEG72 = -A72;
const int? MAYBE72 = ();
const int DEF72 = MAYBE72 ?: 0;
const string TEMPLATE72 = string `${A72}-${S72}`;
const int SHIFTED72 = A72 << 2;
const int BITS72 = SHIFTED72 | (B72 & 7) ^ 1;

function run72() returns int {
    string s = string `${F72}${D72}${S72}${LIST72.length()}${MAP72.length()}${TEMPLATE72}${NESTED72.length()}`;
    return s.length() + PICK72 + NEG72 + DEF72 + BITS72;
}

const int A73 = 3;
const int B73 = A73 * 7 + 2;
const int C73 = (B73 - A73) % 5;
const float F73 = <float>B73 / 2.0;
const decimal D73 = 1.5d * 3;
const string S73 = "prefix" + "x";
const boolean FLAG73 = B73 > 10;
const int[] LIST73 = [A73, B73, C73];
const map<int> MAP73 = {a: A73, b: B73};
const map<map<int>> NESTED73 = {x: MAP73, y: {c: C73}};
const int PICK73 = FLAG73 ? A73 : B73;
const int NEG73 = -A73;
const int? MAYBE73 = ();
const int DEF73 = MAYBE73 ?: 0;
const string TEMPLATE73 = string `${A73}-${S73}`;
const int SHIFTED73 = A73 << 2;
const int BITS73 = SHIFTED73 | (B73 & 7) ^ 1;

function run73() returns int {
    string s = string `${F73}${D73}${S73}${LIST73.length()}${MAP73.length()}${TEMPLATE73}${NESTED73.length()}`;
    return s.length() + PICK73 + NEG73 + DEF73 + BITS73;
}

const int A74 = 3;
const int B74 = A74 * 7 + 2;
const int C74 = (B74 - A74) % 5;
const float F74 = <float>B74 / 2.0;
const decimal D74 = 1.5d * 3;
const string S74 = "prefix" + "x";
const boolean FLAG74 = B74 > 10;
const int[] LIST74 = [A74, B74, C74];
const map<int> MAP74 = {a: A74, b: B74};
const map<map<int>> NESTED74 = {x: MAP74, y: {c: C74}};
const int PICK74 = FLAG74 ? A74 : B74;
const int NEG74 = -A74;
const int? MAYBE74 = ();
const int DEF74 = MAYBE74 ?: 0;
const string TEMPLATE74 = string `${A74}-${S74}`;
const int SHIFTED74 = A74 << 2;
const int BITS74 = SHIFTED74 | (B74 & 7) ^ 1;

function run74() returns int {
    string s = string `${F74}${D74}${S74}${LIST74.length()}${MAP74.length()}${TEMPLATE74}${NESTED74.length()}`;
    return s.length() + PICK74 + NEG74 + DEF74 + BITS74;
}

const int A75 = 3;
const int B75 = A75 * 7 + 2;
const int C75 = (B75 - A75) % 5;
const float F75 = <float>B75 / 2.0;
const decimal D75 = 1.5d * 3;
const string S75 = "prefix" + "x";
const boolean FLAG75 = B75 > 10;
const int[] LIST75 = [A75, B75, C75];
const map<int> MAP75 = {a: A75, b: B75};
const map<map<int>> NESTED75 = {x: MAP75, y: {c: C75}};
const int PICK75 = FLAG75 ? A75 : B75;
const int NEG75 = -A75;
const int? MAYBE75 = ();
const int DEF75 = MAYBE75 ?: 0;
const string TEMPLATE75 = string `${A75}-${S75}`;
const int SHIFTED75 = A75 << 2;
const int BITS75 = SHIFTED75 | (B75 & 7) ^ 1;

function run75() returns int {
    string s = string `${F75}${D75}${S75}${LIST75.length()}${MAP75.length()}${TEMPLATE75}${NESTED75.length()}`;
    return s.length() + PICK75 + NEG75 + DEF75 + BITS75;
}

const int A76 = 3;
const int B76 = A76 * 7 + 2;
const int C76 = (B76 - A76) % 5;
const float F76 = <float>B76 / 2.0;
const decimal D76 = 1.5d * 3;
const string S76 = "prefix" + "x";
const boolean FLAG76 = B76 > 10;
const int[] LIST76 = [A76, B76, C76];
const map<int> MAP76 = {a: A76, b: B76};
const map<map<int>> NESTED76 = {x: MAP76, y: {c: C76}};
const int PICK76 = FLAG76 ? A76 : B76;
const int NEG76 = -A76;
const int? MAYBE76 = ();
const int DEF76 = MAYBE76 ?: 0;
const string TEMPLATE76 = string `${A76}-${S76}`;
const int SHIFTED76 = A76 << 2;
const int BITS76 = SHIFTED76 | (B76 & 7) ^ 1;

function run76() returns int {
    string s = string `${F76}${D76}${S76}${LIST76.length()}${MAP76.length()}${TEMPLATE76}${NESTED76.length()}`;
    return s.length() + PICK76 + NEG76 + DEF76 + BITS76;
}

const int A77 = 3;
const int B77 = A77 * 7 + 2;
const int C77 = (B77 - A77) % 5;
const float F77 = <float>B77 / 2.0;
const decimal D77 = 1.5d * 3;
const string S77 = "prefix" + "x";
const boolean FLAG77 = B77 > 10;
const int[] LIST77 = [A77, B77, C77];
const map<int> MAP77 = {a: A77, b: B77};
const map<map<int>> NESTED77 = {x: MAP77, y: {c: C77}};
const int PICK77 = FLAG77 ? A77 : B77;
const int NEG77 = -A77;
const int? MAYBE77 = ();
const int DEF77 = MAYBE77 ?: 0;
const string TEMPLATE77 = string `${A77}-${S77}`;
const int SHIFTED77 = A77 << 2;
const int BITS77 = SHIFTED77 | (B77 & 7) ^ 1;

function run77() returns int {
    string s = string `${F77}${D77}${S77}${LIST77.length()}${MAP77.length()}${TEMPLATE77}${NESTED77.length()}`;
    return s.length() + PICK77 + NEG77 + DEF77 + BITS77;
}

const int A78 = 3;
const int B78 = A78 * 7 + 2;
const int C78 = (B78 - A78) % 5;
const float F78 = <float>B78 / 2.0;
const decimal D78 = 1.5d * 3;
const string S78 = "prefix" + "x";
const boolean FLAG78 = B78 > 10;
const int[] LIST78 = [A78, B78, C78];
const map<int> MAP78 = {a: A78, b: B78};
const map<map<int>> NESTED78 = {x: MAP78, y: {c: C78}};
const int PICK78 = FLAG78 ? A78 : B78;
const int NEG78 = -A78;
const int? MAYBE78 = ();
const int DEF78 = MAYBE78 ?: 0;
const string TEMPLATE78 = string `${A78}-${S78}`;
const int SHIFTED78 = A78 << 2;
const int BITS78 = SHIFTED78 | (B78 & 7) ^ 1;

function run78() returns int {
    string s = string `${F78}${D78}${S78}${LIST78.length()}${MAP78.length()}${TEMPLATE78}${NESTED78.length()}`;
    return s.length() + PICK78 + NEG78 + DEF78 + BITS78;
}

const int A79 = 3;
const int B79 = A79 * 7 + 2;
const int C79 = (B79 - A79) % 5;
const float F79 = <float>B79 / 2.0;
const decimal D79 = 1.5d * 3;
const string S79 = "prefix" + "x";
const boolean FLAG79 = B79 > 10;
const int[] LIST79 = [A79, B79, C79];
const map<int> MAP79 = {a: A79, b: B79};
const map<map<int>> NESTED79 = {x: MAP79, y: {c: C79}};
const int PICK79 = FLAG79 ? A79 : B79;
const int NEG79 = -A79;
const int? MAYBE79 = ();
const int DEF79 = MAYBE79 ?: 0;
const string TEMPLATE79 = string `${A79}-${S79}`;
const int SHIFTED79 = A79 << 2;
const int BITS79 = SHIFTED79 | (B79 & 7) ^ 1;

function run79() returns int {
    string s = string `${F79}${D79}${S79}${LIST79.length()}${MAP79.length()}${TEMPLATE79}${NESTED79.length()}`;
    return s.length() + PICK79 + NEG79 + DEF79 + BITS79;
}

const int A80 = 3;
const int B80 = A80 * 7 + 2;
const int C80 = (B80 - A80) % 5;
const float F80 = <float>B80 / 2.0;
const decimal D80 = 1.5d * 3;
const string S80 = "prefix" + "x";
const boolean FLAG80 = B80 > 10;
const int[] LIST80 = [A80, B80, C80];
const map<int> MAP80 = {a: A80, b: B80};
const map<map<int>> NESTED80 = {x: MAP80, y: {c: C80}};
const int PICK80 = FLAG80 ? A80 : B80;
const int NEG80 = -A80;
const int? MAYBE80 = ();
const int DEF80 = MAYBE80 ?: 0;
const string TEMPLATE80 = string `${A80}-${S80}`;
const int SHIFTED80 = A80 << 2;
const int BITS80 = SHIFTED80 | (B80 & 7) ^ 1;

function run80() returns int {
    string s = string `${F80}${D80}${S80}${LIST80.length()}${MAP80.length()}${TEMPLATE80}${NESTED80.length()}`;
    return s.length() + PICK80 + NEG80 + DEF80 + BITS80;
}

const int A81 = 3;
const int B81 = A81 * 7 + 2;
const int C81 = (B81 - A81) % 5;
const float F81 = <float>B81 / 2.0;
const decimal D81 = 1.5d * 3;
const string S81 = "prefix" + "x";
const boolean FLAG81 = B81 > 10;
const int[] LIST81 = [A81, B81, C81];
const map<int> MAP81 = {a: A81, b: B81};
const map<map<int>> NESTED81 = {x: MAP81, y: {c: C81}};
const int PICK81 = FLAG81 ? A81 : B81;
const int NEG81 = -A81;
const int? MAYBE81 = ();
const int DEF81 = MAYBE81 ?: 0;
const string TEMPLATE81 = string `${A81}-${S81}`;
const int SHIFTED81 = A81 << 2;
const int BITS81 = SHIFTED81 | (B81 & 7) ^ 1;

function run81() returns int {
    string s = string `${F81}${D81}${S81}${LIST81.length()}${MAP81.length()}${TEMPLATE81}${NESTED81.length()}`;
    return s.length() + PICK81 + NEG81 + DEF81 + BITS81;
}

const int A82 = 3;
const int B82 = A82 * 7 + 2;
const int C82 = (B82 - A82) % 5;
const float F82 = <float>B82 / 2.0;
const decimal D82 = 1.5d * 3;
const string S82 = "prefix" + "x";
const boolean FLAG82 = B82 > 10;
const int[] LIST82 = [A82, B82, C82];
const map<int> MAP82 = {a: A82, b: B82};
const map<map<int>> NESTED82 = {x: MAP82, y: {c: C82}};
const int PICK82 = FLAG82 ? A82 : B82;
const int NEG82 = -A82;
const int? MAYBE82 = ();
const int DEF82 = MAYBE82 ?: 0;
const string TEMPLATE82 = string `${A82}-${S82}`;
const int SHIFTED82 = A82 << 2;
const int BITS82 = SHIFTED82 | (B82 & 7) ^ 1;

function run82() returns int {
    string s = string `${F82}${D82}${S82}${LIST82.length()}${MAP82.length()}${TEMPLATE82}${NESTED82.length()}`;
    return s.length() + PICK82 + NEG82 + DEF82 + BITS82;
}

const int A83 = 3;
const int B83 = A83 * 7 + 2;
const int C83 = (B83 - A83) % 5;
const float F83 = <float>B83 / 2.0;
const decimal D83 = 1.5d * 3;
const string S83 = "prefix" + "x";
const boolean FLAG83 = B83 > 10;
const int[] LIST83 = [A83, B83, C83];
const map<int> MAP83 = {a: A83, b: B83};
const map<map<int>> NESTED83 = {x: MAP83, y: {c: C83}};
const int PICK83 = FLAG83 ? A83 : B83;
const int NEG83 = -A83;
const int? MAYBE83 = ();
const int DEF83 = MAYBE83 ?: 0;
const string TEMPLATE83 = string `${A83}-${S83}`;
const int SHIFTED83 = A83 << 2;
const int BITS83 = SHIFTED83 | (B83 & 7) ^ 1;

function run83() returns int {
    string s = string `${F83}${D83}${S83}${LIST83.length()}${MAP83.length()}${TEMPLATE83}${NESTED83.length()}`;
    return s.length() + PICK83 + NEG83 + DEF83 + BITS83;
}

const int A84 = 3;
const int B84 = A84 * 7 + 2;
const int C84 = (B84 - A84) % 5;
const float F84 = <float>B84 / 2.0;
const decimal D84 = 1.5d * 3;
const string S84 = "prefix" + "x";
const boolean FLAG84 = B84 > 10;
const int[] LIST84 = [A84, B84, C84];
const map<int> MAP84 = {a: A84, b: B84};
const map<map<int>> NESTED84 = {x: MAP84, y: {c: C84}};
const int PICK84 = FLAG84 ? A84 : B84;
const int NEG84 = -A84;
const int? MAYBE84 = ();
const int DEF84 = MAYBE84 ?: 0;
const string TEMPLATE84 = string `${A84}-${S84}`;
const int SHIFTED84 = A84 << 2;
const int BITS84 = SHIFTED84 | (B84 & 7) ^ 1;

function run84() returns int {
    string s = string `${F84}${D84}${S84}${LIST84.length()}${MAP84.length()}${TEMPLATE84}${NESTED84.length()}`;
    return s.length() + PICK84 + NEG84 + DEF84 + BITS84;
}

const int A85 = 3;
const int B85 = A85 * 7 + 2;
const int C85 = (B85 - A85) % 5;
const float F85 = <float>B85 / 2.0;
const decimal D85 = 1.5d * 3;
const string S85 = "prefix" + "x";
const boolean FLAG85 = B85 > 10;
const int[] LIST85 = [A85, B85, C85];
const map<int> MAP85 = {a: A85, b: B85};
const map<map<int>> NESTED85 = {x: MAP85, y: {c: C85}};
const int PICK85 = FLAG85 ? A85 : B85;
const int NEG85 = -A85;
const int? MAYBE85 = ();
const int DEF85 = MAYBE85 ?: 0;
const string TEMPLATE85 = string `${A85}-${S85}`;
const int SHIFTED85 = A85 << 2;
const int BITS85 = SHIFTED85 | (B85 & 7) ^ 1;

function run85() returns int {
    string s = string `${F85}${D85}${S85}${LIST85.length()}${MAP85.length()}${TEMPLATE85}${NESTED85.length()}`;
    return s.length() + PICK85 + NEG85 + DEF85 + BITS85;
}

const int A86 = 3;
const int B86 = A86 * 7 + 2;
const int C86 = (B86 - A86) % 5;
const float F86 = <float>B86 / 2.0;
const decimal D86 = 1.5d * 3;
const string S86 = "prefix" + "x";
const boolean FLAG86 = B86 > 10;
const int[] LIST86 = [A86, B86, C86];
const map<int> MAP86 = {a: A86, b: B86};
const map<map<int>> NESTED86 = {x: MAP86, y: {c: C86}};
const int PICK86 = FLAG86 ? A86 : B86;
const int NEG86 = -A86;
const int? MAYBE86 = ();
const int DEF86 = MAYBE86 ?: 0;
const string TEMPLATE86 = string `${A86}-${S86}`;
const int SHIFTED86 = A86 << 2;
const int BITS86 = SHIFTED86 | (B86 & 7) ^ 1;

function run86() returns int {
    string s = string `${F86}${D86}${S86}${LIST86.length()}${MAP86.length()}${TEMPLATE86}${NESTED86.length()}`;
    return s.length() + PICK86 + NEG86 + DEF86 + BITS86;
}

const int A87 = 3;
const int B87 = A87 * 7 + 2;
const int C87 = (B87 - A87) % 5;
const float F87 = <float>B87 / 2.0;
const decimal D87 = 1.5d * 3;
const string S87 = "prefix" + "x";
const boolean FLAG87 = B87 > 10;
const int[] LIST87 = [A87, B87, C87];
const map<int> MAP87 = {a: A87, b: B87};
const map<map<int>> NESTED87 = {x: MAP87, y: {c: C87}};
const int PICK87 = FLAG87 ? A87 : B87;
const int NEG87 = -A87;
const int? MAYBE87 = ();
const int DEF87 = MAYBE87 ?: 0;
const string TEMPLATE87 = string `${A87}-${S87}`;
const int SHIFTED87 = A87 << 2;
const int BITS87 = SHIFTED87 | (B87 & 7) ^ 1;

function run87() returns int {
    string s = string `${F87}${D87}${S87}${LIST87.length()}${MAP87.length()}${TEMPLATE87}${NESTED87.length()}`;
    return s.length() + PICK87 + NEG87 + DEF87 + BITS87;
}

const int A88 = 3;
const int B88 = A88 * 7 + 2;
const int C88 = (B88 - A88) % 5;
const float F88 = <float>B88 / 2.0;
const decimal D88 = 1.5d * 3;
const string S88 = "prefix" + "x";
const boolean FLAG88 = B88 > 10;
const int[] LIST88 = [A88, B88, C88];
const map<int> MAP88 = {a: A88, b: B88};
const map<map<int>> NESTED88 = {x: MAP88, y: {c: C88}};
const int PICK88 = FLAG88 ? A88 : B88;
const int NEG88 = -A88;
const int? MAYBE88 = ();
const int DEF88 = MAYBE88 ?: 0;
const string TEMPLATE88 = string `${A88}-${S88}`;
const int SHIFTED88 = A88 << 2;
const int BITS88 = SHIFTED88 | (B88 & 7) ^ 1;

function run88() returns int {
    string s = string `${F88}${D88}${S88}${LIST88.length()}${MAP88.length()}${TEMPLATE88}${NESTED88.length()}`;
    return s.length() + PICK88 + NEG88 + DEF88 + BITS88;
}

const int A89 = 3;
const int B89 = A89 * 7 + 2;
const int C89 = (B89 - A89) % 5;
const float F89 = <float>B89 / 2.0;
const decimal D89 = 1.5d * 3;
const string S89 = "prefix" + "x";
const boolean FLAG89 = B89 > 10;
const int[] LIST89 = [A89, B89, C89];
const map<int> MAP89 = {a: A89, b: B89};
const map<map<int>> NESTED89 = {x: MAP89, y: {c: C89}};
const int PICK89 = FLAG89 ? A89 : B89;
const int NEG89 = -A89;
const int? MAYBE89 = ();
const int DEF89 = MAYBE89 ?: 0;
const string TEMPLATE89 = string `${A89}-${S89}`;
const int SHIFTED89 = A89 << 2;
const int BITS89 = SHIFTED89 | (B89 & 7) ^ 1;

function run89() returns int {
    string s = string `${F89}${D89}${S89}${LIST89.length()}${MAP89.length()}${TEMPLATE89}${NESTED89.length()}`;
    return s.length() + PICK89 + NEG89 + DEF89 + BITS89;
}

const int A90 = 3;
const int B90 = A90 * 7 + 2;
const int C90 = (B90 - A90) % 5;
const float F90 = <float>B90 / 2.0;
const decimal D90 = 1.5d * 3;
const string S90 = "prefix" + "x";
const boolean FLAG90 = B90 > 10;
const int[] LIST90 = [A90, B90, C90];
const map<int> MAP90 = {a: A90, b: B90};
const map<map<int>> NESTED90 = {x: MAP90, y: {c: C90}};
const int PICK90 = FLAG90 ? A90 : B90;
const int NEG90 = -A90;
const int? MAYBE90 = ();
const int DEF90 = MAYBE90 ?: 0;
const string TEMPLATE90 = string `${A90}-${S90}`;
const int SHIFTED90 = A90 << 2;
const int BITS90 = SHIFTED90 | (B90 & 7) ^ 1;

function run90() returns int {
    string s = string `${F90}${D90}${S90}${LIST90.length()}${MAP90.length()}${TEMPLATE90}${NESTED90.length()}`;
    return s.length() + PICK90 + NEG90 + DEF90 + BITS90;
}

const int A91 = 3;
const int B91 = A91 * 7 + 2;
const int C91 = (B91 - A91) % 5;
const float F91 = <float>B91 / 2.0;
const decimal D91 = 1.5d * 3;
const string S91 = "prefix" + "x";
const boolean FLAG91 = B91 > 10;
const int[] LIST91 = [A91, B91, C91];
const map<int> MAP91 = {a: A91, b: B91};
const map<map<int>> NESTED91 = {x: MAP91, y: {c: C91}};
const int PICK91 = FLAG91 ? A91 : B91;
const int NEG91 = -A91;
const int? MAYBE91 = ();
const int DEF91 = MAYBE91 ?: 0;
const string TEMPLATE91 = string `${A91}-${S91}`;
const int SHIFTED91 = A91 << 2;
const int BITS91 = SHIFTED91 | (B91 & 7) ^ 1;

function run91() returns int {
    string s = string `${F91}${D91}${S91}${LIST91.length()}${MAP91.length()}${TEMPLATE91}${NESTED91.length()}`;
    return s.length() + PICK91 + NEG91 + DEF91 + BITS91;
}

const int A92 = 3;
const int B92 = A92 * 7 + 2;
const int C92 = (B92 - A92) % 5;
const float F92 = <float>B92 / 2.0;
const decimal D92 = 1.5d * 3;
const string S92 = "prefix" + "x";
const boolean FLAG92 = B92 > 10;
const int[] LIST92 = [A92, B92, C92];
const map<int> MAP92 = {a: A92, b: B92};
const map<map<int>> NESTED92 = {x: MAP92, y: {c: C92}};
const int PICK92 = FLAG92 ? A92 : B92;
const int NEG92 = -A92;
const int? MAYBE92 = ();
const int DEF92 = MAYBE92 ?: 0;
const string TEMPLATE92 = string `${A92}-${S92}`;
const int SHIFTED92 = A92 << 2;
const int BITS92 = SHIFTED92 | (B92 & 7) ^ 1;

function run92() returns int {
    string s = string `${F92}${D92}${S92}${LIST92.length()}${MAP92.length()}${TEMPLATE92}${NESTED92.length()}`;
    return s.length() + PICK92 + NEG92 + DEF92 + BITS92;
}

const int A93 = 3;
const int B93 = A93 * 7 + 2;
const int C93 = (B93 - A93) % 5;
const float F93 = <float>B93 / 2.0;
const decimal D93 = 1.5d * 3;
const string S93 = "prefix" + "x";
const boolean FLAG93 = B93 > 10;
const int[] LIST93 = [A93, B93, C93];
const map<int> MAP93 = {a: A93, b: B93};
const map<map<int>> NESTED93 = {x: MAP93, y: {c: C93}};
const int PICK93 = FLAG93 ? A93 : B93;
const int NEG93 = -A93;
const int? MAYBE93 = ();
const int DEF93 = MAYBE93 ?: 0;
const string TEMPLATE93 = string `${A93}-${S93}`;
const int SHIFTED93 = A93 << 2;
const int BITS93 = SHIFTED93 | (B93 & 7) ^ 1;

function run93() returns int {
    string s = string `${F93}${D93}${S93}${LIST93.length()}${MAP93.length()}${TEMPLATE93}${NESTED93.length()}`;
    return s.length() + PICK93 + NEG93 + DEF93 + BITS93;
}

const int A94 = 3;
const int B94 = A94 * 7 + 2;
const int C94 = (B94 - A94) % 5;
const float F94 = <float>B94 / 2.0;
const decimal D94 = 1.5d * 3;
const string S94 = "prefix" + "x";
const boolean FLAG94 = B94 > 10;
const int[] LIST94 = [A94, B94, C94];
const map<int> MAP94 = {a: A94, b: B94};
const map<map<int>> NESTED94 = {x: MAP94, y: {c: C94}};
const int PICK94 = FLAG94 ? A94 : B94;
const int NEG94 = -A94;
const int? MAYBE94 = ();
const int DEF94 = MAYBE94 ?: 0;
const string TEMPLATE94 = string `${A94}-${S94}`;
const int SHIFTED94 = A94 << 2;
const int BITS94 = SHIFTED94 | (B94 & 7) ^ 1;

function run94() returns int {
    string s = string `${F94}${D94}${S94}${LIST94.length()}${MAP94.length()}${TEMPLATE94}${NESTED94.length()}`;
    return s.length() + PICK94 + NEG94 + DEF94 + BITS94;
}

const int A95 = 3;
const int B95 = A95 * 7 + 2;
const int C95 = (B95 - A95) % 5;
const float F95 = <float>B95 / 2.0;
const decimal D95 = 1.5d * 3;
const string S95 = "prefix" + "x";
const boolean FLAG95 = B95 > 10;
const int[] LIST95 = [A95, B95, C95];
const map<int> MAP95 = {a: A95, b: B95};
const map<map<int>> NESTED95 = {x: MAP95, y: {c: C95}};
const int PICK95 = FLAG95 ? A95 : B95;
const int NEG95 = -A95;
const int? MAYBE95 = ();
const int DEF95 = MAYBE95 ?: 0;
const string TEMPLATE95 = string `${A95}-${S95}`;
const int SHIFTED95 = A95 << 2;
const int BITS95 = SHIFTED95 | (B95 & 7) ^ 1;

function run95() returns int {
    string s = string `${F95}${D95}${S95}${LIST95.length()}${MAP95.length()}${TEMPLATE95}${NESTED95.length()}`;
    return s.length() + PICK95 + NEG95 + DEF95 + BITS95;
}

const int A96 = 3;
const int B96 = A96 * 7 + 2;
const int C96 = (B96 - A96) % 5;
const float F96 = <float>B96 / 2.0;
const decimal D96 = 1.5d * 3;
const string S96 = "prefix" + "x";
const boolean FLAG96 = B96 > 10;
const int[] LIST96 = [A96, B96, C96];
const map<int> MAP96 = {a: A96, b: B96};
const map<map<int>> NESTED96 = {x: MAP96, y: {c: C96}};
const int PICK96 = FLAG96 ? A96 : B96;
const int NEG96 = -A96;
const int? MAYBE96 = ();
const int DEF96 = MAYBE96 ?: 0;
const string TEMPLATE96 = string `${A96}-${S96}`;
const int SHIFTED96 = A96 << 2;
const int BITS96 = SHIFTED96 | (B96 & 7) ^ 1;

function run96() returns int {
    string s = string `${F96}${D96}${S96}${LIST96.length()}${MAP96.length()}${TEMPLATE96}${NESTED96.length()}`;
    return s.length() + PICK96 + NEG96 + DEF96 + BITS96;
}

const int A97 = 3;
const int B97 = A97 * 7 + 2;
const int C97 = (B97 - A97) % 5;
const float F97 = <float>B97 / 2.0;
const decimal D97 = 1.5d * 3;
const string S97 = "prefix" + "x";
const boolean FLAG97 = B97 > 10;
const int[] LIST97 = [A97, B97, C97];
const map<int> MAP97 = {a: A97, b: B97};
const map<map<int>> NESTED97 = {x: MAP97, y: {c: C97}};
const int PICK97 = FLAG97 ? A97 : B97;
const int NEG97 = -A97;
const int? MAYBE97 = ();
const int DEF97 = MAYBE97 ?: 0;
const string TEMPLATE97 = string `${A97}-${S97}`;
const int SHIFTED97 = A97 << 2;
const int BITS97 = SHIFTED97 | (B97 & 7) ^ 1;

function run97() returns int {
    string s = string `${F97}${D97}${S97}${LIST97.length()}${MAP97.length()}${TEMPLATE97}${NESTED97.length()}`;
    return s.length() + PICK97 + NEG97 + DEF97 + BITS97;
}

const int A98 = 3;
const int B98 = A98 * 7 + 2;
const int C98 = (B98 - A98) % 5;
const float F98 = <float>B98 / 2.0;
const decimal D98 = 1.5d * 3;
const string S98 = "prefix" + "x";
const boolean FLAG98 = B98 > 10;
const int[] LIST98 = [A98, B98, C98];
const map<int> MAP98 = {a: A98, b: B98};
const map<map<int>> NESTED98 = {x: MAP98, y: {c: C98}};
const int PICK98 = FLAG98 ? A98 : B98;
const int NEG98 = -A98;
const int? MAYBE98 = ();
const int DEF98 = MAYBE98 ?: 0;
const string TEMPLATE98 = string `${A98}-${S98}`;
const int SHIFTED98 = A98 << 2;
const int BITS98 = SHIFTED98 | (B98 & 7) ^ 1;

function run98() returns int {
    string s = string `${F98}${D98}${S98}${LIST98.length()}${MAP98.length()}${TEMPLATE98}${NESTED98.length()}`;
    return s.length() + PICK98 + NEG98 + DEF98 + BITS98;
}

const int A99 = 3;
const int B99 = A99 * 7 + 2;
const int C99 = (B99 - A99) % 5;
const float F99 = <float>B99 / 2.0;
const decimal D99 = 1.5d * 3;
const string S99 = "prefix" + "x";
const boolean FLAG99 = B99 > 10;
const int[] LIST99 = [A99, B99, C99];
const map<int> MAP99 = {a: A99, b: B99};
const map<map<int>> NESTED99 = {x: MAP99, y: {c: C99}};
const int PICK99 = FLAG99 ? A99 : B99;
const int NEG99 = -A99;
const int? MAYBE99 = ();
const int DEF99 = MAYBE99 ?: 0;
const string TEMPLATE99 = string `${A99}-${S99}`;
const int SHIFTED99 = A99 << 2;
const int BITS99 = SHIFTED99 | (B99 & 7) ^ 1;

function run99() returns int {
    string s = string `${F99}${D99}${S99}${LIST99.length()}${MAP99.length()}${TEMPLATE99}${NESTED99.length()}`;
    return s.length() + PICK99 + NEG99 + DEF99 + BITS99;
}

const int A100 = 3;
const int B100 = A100 * 7 + 2;
const int C100 = (B100 - A100) % 5;
const float F100 = <float>B100 / 2.0;
const decimal D100 = 1.5d * 3;
const string S100 = "prefix" + "x";
const boolean FLAG100 = B100 > 10;
const int[] LIST100 = [A100, B100, C100];
const map<int> MAP100 = {a: A100, b: B100};
const map<map<int>> NESTED100 = {x: MAP100, y: {c: C100}};
const int PICK100 = FLAG100 ? A100 : B100;
const int NEG100 = -A100;
const int? MAYBE100 = ();
const int DEF100 = MAYBE100 ?: 0;
const string TEMPLATE100 = string `${A100}-${S100}`;
const int SHIFTED100 = A100 << 2;
const int BITS100 = SHIFTED100 | (B100 & 7) ^ 1;

function run100() returns int {
    string s = string `${F100}${D100}${S100}${LIST100.length()}${MAP100.length()}${TEMPLATE100}${NESTED100.length()}`;
    return s.length() + PICK100 + NEG100 + DEF100 + BITS100;
}

const int A101 = 3;
const int B101 = A101 * 7 + 2;
const int C101 = (B101 - A101) % 5;
const float F101 = <float>B101 / 2.0;
const decimal D101 = 1.5d * 3;
const string S101 = "prefix" + "x";
const boolean FLAG101 = B101 > 10;
const int[] LIST101 = [A101, B101, C101];
const map<int> MAP101 = {a: A101, b: B101};
const map<map<int>> NESTED101 = {x: MAP101, y: {c: C101}};
const int PICK101 = FLAG101 ? A101 : B101;
const int NEG101 = -A101;
const int? MAYBE101 = ();
const int DEF101 = MAYBE101 ?: 0;
const string TEMPLATE101 = string `${A101}-${S101}`;
const int SHIFTED101 = A101 << 2;
const int BITS101 = SHIFTED101 | (B101 & 7) ^ 1;

function run101() returns int {
    string s = string `${F101}${D101}${S101}${LIST101.length()}${MAP101.length()}${TEMPLATE101}${NESTED101.length()}`;
    return s.length() + PICK101 + NEG101 + DEF101 + BITS101;
}

const int A102 = 3;
const int B102 = A102 * 7 + 2;
const int C102 = (B102 - A102) % 5;
const float F102 = <float>B102 / 2.0;
const decimal D102 = 1.5d * 3;
const string S102 = "prefix" + "x";
const boolean FLAG102 = B102 > 10;
const int[] LIST102 = [A102, B102, C102];
const map<int> MAP102 = {a: A102, b: B102};
const map<map<int>> NESTED102 = {x: MAP102, y: {c: C102}};
const int PICK102 = FLAG102 ? A102 : B102;
const int NEG102 = -A102;
const int? MAYBE102 = ();
const int DEF102 = MAYBE102 ?: 0;
const string TEMPLATE102 = string `${A102}-${S102}`;
const int SHIFTED102 = A102 << 2;
const int BITS102 = SHIFTED102 | (B102 & 7) ^ 1;

function run102() returns int {
    string s = string `${F102}${D102}${S102}${LIST102.length()}${MAP102.length()}${TEMPLATE102}${NESTED102.length()}`;
    return s.length() + PICK102 + NEG102 + DEF102 + BITS102;
}

const int A103 = 3;
const int B103 = A103 * 7 + 2;
const int C103 = (B103 - A103) % 5;
const float F103 = <float>B103 / 2.0;
const decimal D103 = 1.5d * 3;
const string S103 = "prefix" + "x";
const boolean FLAG103 = B103 > 10;
const int[] LIST103 = [A103, B103, C103];
const map<int> MAP103 = {a: A103, b: B103};
const map<map<int>> NESTED103 = {x: MAP103, y: {c: C103}};
const int PICK103 = FLAG103 ? A103 : B103;
const int NEG103 = -A103;
const int? MAYBE103 = ();
const int DEF103 = MAYBE103 ?: 0;
const string TEMPLATE103 = string `${A103}-${S103}`;
const int SHIFTED103 = A103 << 2;
const int BITS103 = SHIFTED103 | (B103 & 7) ^ 1;

function run103() returns int {
    string s = string `${F103}${D103}${S103}${LIST103.length()}${MAP103.length()}${TEMPLATE103}${NESTED103.length()}`;
    return s.length() + PICK103 + NEG103 + DEF103 + BITS103;
}

const int A104 = 3;
const int B104 = A104 * 7 + 2;
const int C104 = (B104 - A104) % 5;
const float F104 = <float>B104 / 2.0;
const decimal D104 = 1.5d * 3;
const string S104 = "prefix" + "x";
const boolean FLAG104 = B104 > 10;
const int[] LIST104 = [A104, B104, C104];
const map<int> MAP104 = {a: A104, b: B104};
const map<map<int>> NESTED104 = {x: MAP104, y: {c: C104}};
const int PICK104 = FLAG104 ? A104 : B104;
const int NEG104 = -A104;
const int? MAYBE104 = ();
const int DEF104 = MAYBE104 ?: 0;
const string TEMPLATE104 = string `${A104}-${S104}`;
const int SHIFTED104 = A104 << 2;
const int BITS104 = SHIFTED104 | (B104 & 7) ^ 1;

function run104() returns int {
    string s = string `${F104}${D104}${S104}${LIST104.length()}${MAP104.length()}${TEMPLATE104}${NESTED104.length()}`;
    return s.length() + PICK104 + NEG104 + DEF104 + BITS104;
}

const int A105 = 3;
const int B105 = A105 * 7 + 2;
const int C105 = (B105 - A105) % 5;
const float F105 = <float>B105 / 2.0;
const decimal D105 = 1.5d * 3;
const string S105 = "prefix" + "x";
const boolean FLAG105 = B105 > 10;
const int[] LIST105 = [A105, B105, C105];
const map<int> MAP105 = {a: A105, b: B105};
const map<map<int>> NESTED105 = {x: MAP105, y: {c: C105}};
const int PICK105 = FLAG105 ? A105 : B105;
const int NEG105 = -A105;
const int? MAYBE105 = ();
const int DEF105 = MAYBE105 ?: 0;
const string TEMPLATE105 = string `${A105}-${S105}`;
const int SHIFTED105 = A105 << 2;
const int BITS105 = SHIFTED105 | (B105 & 7) ^ 1;

function run105() returns int {
    string s = string `${F105}${D105}${S105}${LIST105.length()}${MAP105.length()}${TEMPLATE105}${NESTED105.length()}`;
    return s.length() + PICK105 + NEG105 + DEF105 + BITS105;
}

const int A106 = 3;
const int B106 = A106 * 7 + 2;
const int C106 = (B106 - A106) % 5;
const float F106 = <float>B106 / 2.0;
const decimal D106 = 1.5d * 3;
const string S106 = "prefix" + "x";
const boolean FLAG106 = B106 > 10;
const int[] LIST106 = [A106, B106, C106];
const map<int> MAP106 = {a: A106, b: B106};
const map<map<int>> NESTED106 = {x: MAP106, y: {c: C106}};
const int PICK106 = FLAG106 ? A106 : B106;
const int NEG106 = -A106;
const int? MAYBE106 = ();
const int DEF106 = MAYBE106 ?: 0;
const string TEMPLATE106 = string `${A106}-${S106}`;
const int SHIFTED106 = A106 << 2;
const int BITS106 = SHIFTED106 | (B106 & 7) ^ 1;

function run106() returns int {
    string s = string `${F106}${D106}${S106}${LIST106.length()}${MAP106.length()}${TEMPLATE106}${NESTED106.length()}`;
    return s.length() + PICK106 + NEG106 + DEF106 + BITS106;
}

const int A107 = 3;
const int B107 = A107 * 7 + 2;
const int C107 = (B107 - A107) % 5;
const float F107 = <float>B107 / 2.0;
const decimal D107 = 1.5d * 3;
const string S107 = "prefix" + "x";
const boolean FLAG107 = B107 > 10;
const int[] LIST107 = [A107, B107, C107];
const map<int> MAP107 = {a: A107, b: B107};
const map<map<int>> NESTED107 = {x: MAP107, y: {c: C107}};
const int PICK107 = FLAG107 ? A107 : B107;
const int NEG107 = -A107;
const int? MAYBE107 = ();
const int DEF107 = MAYBE107 ?: 0;
const string TEMPLATE107 = string `${A107}-${S107}`;
const int SHIFTED107 = A107 << 2;
const int BITS107 = SHIFTED107 | (B107 & 7) ^ 1;

function run107() returns int {
    string s = string `${F107}${D107}${S107}${LIST107.length()}${MAP107.length()}${TEMPLATE107}${NESTED107.length()}`;
    return s.length() + PICK107 + NEG107 + DEF107 + BITS107;
}

const int A108 = 3;
const int B108 = A108 * 7 + 2;
const int C108 = (B108 - A108) % 5;
const float F108 = <float>B108 / 2.0;
const decimal D108 = 1.5d * 3;
const string S108 = "prefix" + "x";
const boolean FLAG108 = B108 > 10;
const int[] LIST108 = [A108, B108, C108];
const map<int> MAP108 = {a: A108, b: B108};
const map<map<int>> NESTED108 = {x: MAP108, y: {c: C108}};
const int PICK108 = FLAG108 ? A108 : B108;
const int NEG108 = -A108;
const int? MAYBE108 = ();
const int DEF108 = MAYBE108 ?: 0;
const string TEMPLATE108 = string `${A108}-${S108}`;
const int SHIFTED108 = A108 << 2;
const int BITS108 = SHIFTED108 | (B108 & 7) ^ 1;

function run108() returns int {
    string s = string `${F108}${D108}${S108}${LIST108.length()}${MAP108.length()}${TEMPLATE108}${NESTED108.length()}`;
    return s.length() + PICK108 + NEG108 + DEF108 + BITS108;
}

const int A109 = 3;
const int B109 = A109 * 7 + 2;
const int C109 = (B109 - A109) % 5;
const float F109 = <float>B109 / 2.0;
const decimal D109 = 1.5d * 3;
const string S109 = "prefix" + "x";
const boolean FLAG109 = B109 > 10;
const int[] LIST109 = [A109, B109, C109];
const map<int> MAP109 = {a: A109, b: B109};
const map<map<int>> NESTED109 = {x: MAP109, y: {c: C109}};
const int PICK109 = FLAG109 ? A109 : B109;
const int NEG109 = -A109;
const int? MAYBE109 = ();
const int DEF109 = MAYBE109 ?: 0;
const string TEMPLATE109 = string `${A109}-${S109}`;
const int SHIFTED109 = A109 << 2;
const int BITS109 = SHIFTED109 | (B109 & 7) ^ 1;

function run109() returns int {
    string s = string `${F109}${D109}${S109}${LIST109.length()}${MAP109.length()}${TEMPLATE109}${NESTED109.length()}`;
    return s.length() + PICK109 + NEG109 + DEF109 + BITS109;
}

const int A110 = 3;
const int B110 = A110 * 7 + 2;
const int C110 = (B110 - A110) % 5;
const float F110 = <float>B110 / 2.0;
const decimal D110 = 1.5d * 3;
const string S110 = "prefix" + "x";
const boolean FLAG110 = B110 > 10;
const int[] LIST110 = [A110, B110, C110];
const map<int> MAP110 = {a: A110, b: B110};
const map<map<int>> NESTED110 = {x: MAP110, y: {c: C110}};
const int PICK110 = FLAG110 ? A110 : B110;
const int NEG110 = -A110;
const int? MAYBE110 = ();
const int DEF110 = MAYBE110 ?: 0;
const string TEMPLATE110 = string `${A110}-${S110}`;
const int SHIFTED110 = A110 << 2;
const int BITS110 = SHIFTED110 | (B110 & 7) ^ 1;

function run110() returns int {
    string s = string `${F110}${D110}${S110}${LIST110.length()}${MAP110.length()}${TEMPLATE110}${NESTED110.length()}`;
    return s.length() + PICK110 + NEG110 + DEF110 + BITS110;
}

const int A111 = 3;
const int B111 = A111 * 7 + 2;
const int C111 = (B111 - A111) % 5;
const float F111 = <float>B111 / 2.0;
const decimal D111 = 1.5d * 3;
const string S111 = "prefix" + "x";
const boolean FLAG111 = B111 > 10;
const int[] LIST111 = [A111, B111, C111];
const map<int> MAP111 = {a: A111, b: B111};
const map<map<int>> NESTED111 = {x: MAP111, y: {c: C111}};
const int PICK111 = FLAG111 ? A111 : B111;
const int NEG111 = -A111;
const int? MAYBE111 = ();
const int DEF111 = MAYBE111 ?: 0;
const string TEMPLATE111 = string `${A111}-${S111}`;
const int SHIFTED111 = A111 << 2;
const int BITS111 = SHIFTED111 | (B111 & 7) ^ 1;

function run111() returns int {
    string s = string `${F111}${D111}${S111}${LIST111.length()}${MAP111.length()}${TEMPLATE111}${NESTED111.length()}`;
    return s.length() + PICK111 + NEG111 + DEF111 + BITS111;
}

const int A112 = 3;
const int B112 = A112 * 7 + 2;
const int C112 = (B112 - A112) % 5;
const float F112 = <float>B112 / 2.0;
const decimal D112 = 1.5d * 3;
const string S112 = "prefix" + "x";
const boolean FLAG112 = B112 > 10;
const int[] LIST112 = [A112, B112, C112];
const map<int> MAP112 = {a: A112, b: B112};
const map<map<int>> NESTED112 = {x: MAP112, y: {c: C112}};
const int PICK112 = FLAG112 ? A112 : B112;
const int NEG112 = -A112;
const int? MAYBE112 = ();
const int DEF112 = MAYBE112 ?: 0;
const string TEMPLATE112 = string `${A112}-${S112}`;
const int SHIFTED112 = A112 << 2;
const int BITS112 = SHIFTED112 | (B112 & 7) ^ 1;

function run112() returns int {
    string s = string `${F112}${D112}${S112}${LIST112.length()}${MAP112.length()}${TEMPLATE112}${NESTED112.length()}`;
    return s.length() + PICK112 + NEG112 + DEF112 + BITS112;
}

const int A113 = 3;
const int B113 = A113 * 7 + 2;
const int C113 = (B113 - A113) % 5;
const float F113 = <float>B113 / 2.0;
const decimal D113 = 1.5d * 3;
const string S113 = "prefix" + "x";
const boolean FLAG113 = B113 > 10;
const int[] LIST113 = [A113, B113, C113];
const map<int> MAP113 = {a: A113, b: B113};
const map<map<int>> NESTED113 = {x: MAP113, y: {c: C113}};
const int PICK113 = FLAG113 ? A113 : B113;
const int NEG113 = -A113;
const int? MAYBE113 = ();
const int DEF113 = MAYBE113 ?: 0;
const string TEMPLATE113 = string `${A113}-${S113}`;
const int SHIFTED113 = A113 << 2;
const int BITS113 = SHIFTED113 | (B113 & 7) ^ 1;

function run113() returns int {
    string s = string `${F113}${D113}${S113}${LIST113.length()}${MAP113.length()}${TEMPLATE113}${NESTED113.length()}`;
    return s.length() + PICK113 + NEG113 + DEF113 + BITS113;
}

const int A114 = 3;
const int B114 = A114 * 7 + 2;
const int C114 = (B114 - A114) % 5;
const float F114 = <float>B114 / 2.0;
const decimal D114 = 1.5d * 3;
const string S114 = "prefix" + "x";
const boolean FLAG114 = B114 > 10;
const int[] LIST114 = [A114, B114, C114];
const map<int> MAP114 = {a: A114, b: B114};
const map<map<int>> NESTED114 = {x: MAP114, y: {c: C114}};
const int PICK114 = FLAG114 ? A114 : B114;
const int NEG114 = -A114;
const int? MAYBE114 = ();
const int DEF114 = MAYBE114 ?: 0;
const string TEMPLATE114 = string `${A114}-${S114}`;
const int SHIFTED114 = A114 << 2;
const int BITS114 = SHIFTED114 | (B114 & 7) ^ 1;

function run114() returns int {
    string s = string `${F114}${D114}${S114}${LIST114.length()}${MAP114.length()}${TEMPLATE114}${NESTED114.length()}`;
    return s.length() + PICK114 + NEG114 + DEF114 + BITS114;
}

const int A115 = 3;
const int B115 = A115 * 7 + 2;
const int C115 = (B115 - A115) % 5;
const float F115 = <float>B115 / 2.0;
const decimal D115 = 1.5d * 3;
const string S115 = "prefix" + "x";
const boolean FLAG115 = B115 > 10;
const int[] LIST115 = [A115, B115, C115];
const map<int> MAP115 = {a: A115, b: B115};
const map<map<int>> NESTED115 = {x: MAP115, y: {c: C115}};
const int PICK115 = FLAG115 ? A115 : B115;
const int NEG115 = -A115;
const int? MAYBE115 = ();
const int DEF115 = MAYBE115 ?: 0;
const string TEMPLATE115 = string `${A115}-${S115}`;
const int SHIFTED115 = A115 << 2;
const int BITS115 = SHIFTED115 | (B115 & 7) ^ 1;

function run115() returns int {
    string s = string `${F115}${D115}${S115}${LIST115.length()}${MAP115.length()}${TEMPLATE115}${NESTED115.length()}`;
    return s.length() + PICK115 + NEG115 + DEF115 + BITS115;
}

const int A116 = 3;
const int B116 = A116 * 7 + 2;
const int C116 = (B116 - A116) % 5;
const float F116 = <float>B116 / 2.0;
const decimal D116 = 1.5d * 3;
const string S116 = "prefix" + "x";
const boolean FLAG116 = B116 > 10;
const int[] LIST116 = [A116, B116, C116];
const map<int> MAP116 = {a: A116, b: B116};
const map<map<int>> NESTED116 = {x: MAP116, y: {c: C116}};
const int PICK116 = FLAG116 ? A116 : B116;
const int NEG116 = -A116;
const int? MAYBE116 = ();
const int DEF116 = MAYBE116 ?: 0;
const string TEMPLATE116 = string `${A116}-${S116}`;
const int SHIFTED116 = A116 << 2;
const int BITS116 = SHIFTED116 | (B116 & 7) ^ 1;

function run116() returns int {
    string s = string `${F116}${D116}${S116}${LIST116.length()}${MAP116.length()}${TEMPLATE116}${NESTED116.length()}`;
    return s.length() + PICK116 + NEG116 + DEF116 + BITS116;
}

const int A117 = 3;
const int B117 = A117 * 7 + 2;
const int C117 = (B117 - A117) % 5;
const float F117 = <float>B117 / 2.0;
const decimal D117 = 1.5d * 3;
const string S117 = "prefix" + "x";
const boolean FLAG117 = B117 > 10;
const int[] LIST117 = [A117, B117, C117];
const map<int> MAP117 = {a: A117, b: B117};
const map<map<int>> NESTED117 = {x: MAP117, y: {c: C117}};
const int PICK117 = FLAG117 ? A117 : B117;
const int NEG117 = -A117;
const int? MAYBE117 = ();
const int DEF117 = MAYBE117 ?: 0;
const string TEMPLATE117 = string `${A117}-${S117}`;
const int SHIFTED117 = A117 << 2;
const int BITS117 = SHIFTED117 | (B117 & 7) ^ 1;

function run117() returns int {
    string s = string `${F117}${D117}${S117}${LIST117.length()}${MAP117.length()}${TEMPLATE117}${NESTED117.length()}`;
    return s.length() + PICK117 + NEG117 + DEF117 + BITS117;
}

const int A118 = 3;
const int B118 = A118 * 7 + 2;
const int C118 = (B118 - A118) % 5;
const float F118 = <float>B118 / 2.0;
const decimal D118 = 1.5d * 3;
const string S118 = "prefix" + "x";
const boolean FLAG118 = B118 > 10;
const int[] LIST118 = [A118, B118, C118];
const map<int> MAP118 = {a: A118, b: B118};
const map<map<int>> NESTED118 = {x: MAP118, y: {c: C118}};
const int PICK118 = FLAG118 ? A118 : B118;
const int NEG118 = -A118;
const int? MAYBE118 = ();
const int DEF118 = MAYBE118 ?: 0;
const string TEMPLATE118 = string `${A118}-${S118}`;
const int SHIFTED118 = A118 << 2;
const int BITS118 = SHIFTED118 | (B118 & 7) ^ 1;

function run118() returns int {
    string s = string `${F118}${D118}${S118}${LIST118.length()}${MAP118.length()}${TEMPLATE118}${NESTED118.length()}`;
    return s.length() + PICK118 + NEG118 + DEF118 + BITS118;
}

const int A119 = 3;
const int B119 = A119 * 7 + 2;
const int C119 = (B119 - A119) % 5;
const float F119 = <float>B119 / 2.0;
const decimal D119 = 1.5d * 3;
const string S119 = "prefix" + "x";
const boolean FLAG119 = B119 > 10;
const int[] LIST119 = [A119, B119, C119];
const map<int> MAP119 = {a: A119, b: B119};
const map<map<int>> NESTED119 = {x: MAP119, y: {c: C119}};
const int PICK119 = FLAG119 ? A119 : B119;
const int NEG119 = -A119;
const int? MAYBE119 = ();
const int DEF119 = MAYBE119 ?: 0;
const string TEMPLATE119 = string `${A119}-${S119}`;
const int SHIFTED119 = A119 << 2;
const int BITS119 = SHIFTED119 | (B119 & 7) ^ 1;

function run119() returns int {
    string s = string `${F119}${D119}${S119}${LIST119.length()}${MAP119.length()}${TEMPLATE119}${NESTED119.length()}`;
    return s.length() + PICK119 + NEG119 + DEF119 + BITS119;
}

const int A120 = 3;
const int B120 = A120 * 7 + 2;
const int C120 = (B120 - A120) % 5;
const float F120 = <float>B120 / 2.0;
const decimal D120 = 1.5d * 3;
const string S120 = "prefix" + "x";
const boolean FLAG120 = B120 > 10;
const int[] LIST120 = [A120, B120, C120];
const map<int> MAP120 = {a: A120, b: B120};
const map<map<int>> NESTED120 = {x: MAP120, y: {c: C120}};
const int PICK120 = FLAG120 ? A120 : B120;
const int NEG120 = -A120;
const int? MAYBE120 = ();
const int DEF120 = MAYBE120 ?: 0;
const string TEMPLATE120 = string `${A120}-${S120}`;
const int SHIFTED120 = A120 << 2;
const int BITS120 = SHIFTED120 | (B120 & 7) ^ 1;

function run120() returns int {
    string s = string `${F120}${D120}${S120}${LIST120.length()}${MAP120.length()}${TEMPLATE120}${NESTED120.length()}`;
    return s.length() + PICK120 + NEG120 + DEF120 + BITS120;
}

const int A121 = 3;
const int B121 = A121 * 7 + 2;
const int C121 = (B121 - A121) % 5;
const float F121 = <float>B121 / 2.0;
const decimal D121 = 1.5d * 3;
const string S121 = "prefix" + "x";
const boolean FLAG121 = B121 > 10;
const int[] LIST121 = [A121, B121, C121];
const map<int> MAP121 = {a: A121, b: B121};
const map<map<int>> NESTED121 = {x: MAP121, y: {c: C121}};
const int PICK121 = FLAG121 ? A121 : B121;
const int NEG121 = -A121;
const int? MAYBE121 = ();
const int DEF121 = MAYBE121 ?: 0;
const string TEMPLATE121 = string `${A121}-${S121}`;
const int SHIFTED121 = A121 << 2;
const int BITS121 = SHIFTED121 | (B121 & 7) ^ 1;

function run121() returns int {
    string s = string `${F121}${D121}${S121}${LIST121.length()}${MAP121.length()}${TEMPLATE121}${NESTED121.length()}`;
    return s.length() + PICK121 + NEG121 + DEF121 + BITS121;
}

const int A122 = 3;
const int B122 = A122 * 7 + 2;
const int C122 = (B122 - A122) % 5;
const float F122 = <float>B122 / 2.0;
const decimal D122 = 1.5d * 3;
const string S122 = "prefix" + "x";
const boolean FLAG122 = B122 > 10;
const int[] LIST122 = [A122, B122, C122];
const map<int> MAP122 = {a: A122, b: B122};
const map<map<int>> NESTED122 = {x: MAP122, y: {c: C122}};
const int PICK122 = FLAG122 ? A122 : B122;
const int NEG122 = -A122;
const int? MAYBE122 = ();
const int DEF122 = MAYBE122 ?: 0;
const string TEMPLATE122 = string `${A122}-${S122}`;
const int SHIFTED122 = A122 << 2;
const int BITS122 = SHIFTED122 | (B122 & 7) ^ 1;

function run122() returns int {
    string s = string `${F122}${D122}${S122}${LIST122.length()}${MAP122.length()}${TEMPLATE122}${NESTED122.length()}`;
    return s.length() + PICK122 + NEG122 + DEF122 + BITS122;
}

const int A123 = 3;
const int B123 = A123 * 7 + 2;
const int C123 = (B123 - A123) % 5;
const float F123 = <float>B123 / 2.0;
const decimal D123 = 1.5d * 3;
const string S123 = "prefix" + "x";
const boolean FLAG123 = B123 > 10;
const int[] LIST123 = [A123, B123, C123];
const map<int> MAP123 = {a: A123, b: B123};
const map<map<int>> NESTED123 = {x: MAP123, y: {c: C123}};
const int PICK123 = FLAG123 ? A123 : B123;
const int NEG123 = -A123;
const int? MAYBE123 = ();
const int DEF123 = MAYBE123 ?: 0;
const string TEMPLATE123 = string `${A123}-${S123}`;
const int SHIFTED123 = A123 << 2;
const int BITS123 = SHIFTED123 | (B123 & 7) ^ 1;

function run123() returns int {
    string s = string `${F123}${D123}${S123}${LIST123.length()}${MAP123.length()}${TEMPLATE123}${NESTED123.length()}`;
    return s.length() + PICK123 + NEG123 + DEF123 + BITS123;
}

const int A124 = 3;
const int B124 = A124 * 7 + 2;
const int C124 = (B124 - A124) % 5;
const float F124 = <float>B124 / 2.0;
const decimal D124 = 1.5d * 3;
const string S124 = "prefix" + "x";
const boolean FLAG124 = B124 > 10;
const int[] LIST124 = [A124, B124, C124];
const map<int> MAP124 = {a: A124, b: B124};
const map<map<int>> NESTED124 = {x: MAP124, y: {c: C124}};
const int PICK124 = FLAG124 ? A124 : B124;
const int NEG124 = -A124;
const int? MAYBE124 = ();
const int DEF124 = MAYBE124 ?: 0;
const string TEMPLATE124 = string `${A124}-${S124}`;
const int SHIFTED124 = A124 << 2;
const int BITS124 = SHIFTED124 | (B124 & 7) ^ 1;

function run124() returns int {
    string s = string `${F124}${D124}${S124}${LIST124.length()}${MAP124.length()}${TEMPLATE124}${NESTED124.length()}`;
    return s.length() + PICK124 + NEG124 + DEF124 + BITS124;
}

const int A125 = 3;
const int B125 = A125 * 7 + 2;
const int C125 = (B125 - A125) % 5;
const float F125 = <float>B125 / 2.0;
const decimal D125 = 1.5d * 3;
const string S125 = "prefix" + "x";
const boolean FLAG125 = B125 > 10;
const int[] LIST125 = [A125, B125, C125];
const map<int> MAP125 = {a: A125, b: B125};
const map<map<int>> NESTED125 = {x: MAP125, y: {c: C125}};
const int PICK125 = FLAG125 ? A125 : B125;
const int NEG125 = -A125;
const int? MAYBE125 = ();
const int DEF125 = MAYBE125 ?: 0;
const string TEMPLATE125 = string `${A125}-${S125}`;
const int SHIFTED125 = A125 << 2;
const int BITS125 = SHIFTED125 | (B125 & 7) ^ 1;

function run125() returns int {
    string s = string `${F125}${D125}${S125}${LIST125.length()}${MAP125.length()}${TEMPLATE125}${NESTED125.length()}`;
    return s.length() + PICK125 + NEG125 + DEF125 + BITS125;
}

const int A126 = 3;
const int B126 = A126 * 7 + 2;
const int C126 = (B126 - A126) % 5;
const float F126 = <float>B126 / 2.0;
const decimal D126 = 1.5d * 3;
const string S126 = "prefix" + "x";
const boolean FLAG126 = B126 > 10;
const int[] LIST126 = [A126, B126, C126];
const map<int> MAP126 = {a: A126, b: B126};
const map<map<int>> NESTED126 = {x: MAP126, y: {c: C126}};
const int PICK126 = FLAG126 ? A126 : B126;
const int NEG126 = -A126;
const int? MAYBE126 = ();
const int DEF126 = MAYBE126 ?: 0;
const string TEMPLATE126 = string `${A126}-${S126}`;
const int SHIFTED126 = A126 << 2;
const int BITS126 = SHIFTED126 | (B126 & 7) ^ 1;

function run126() returns int {
    string s = string `${F126}${D126}${S126}${LIST126.length()}${MAP126.length()}${TEMPLATE126}${NESTED126.length()}`;
    return s.length() + PICK126 + NEG126 + DEF126 + BITS126;
}

const int A127 = 3;
const int B127 = A127 * 7 + 2;
const int C127 = (B127 - A127) % 5;
const float F127 = <float>B127 / 2.0;
const decimal D127 = 1.5d * 3;
const string S127 = "prefix" + "x";
const boolean FLAG127 = B127 > 10;
const int[] LIST127 = [A127, B127, C127];
const map<int> MAP127 = {a: A127, b: B127};
const map<map<int>> NESTED127 = {x: MAP127, y: {c: C127}};
const int PICK127 = FLAG127 ? A127 : B127;
const int NEG127 = -A127;
const int? MAYBE127 = ();
const int DEF127 = MAYBE127 ?: 0;
const string TEMPLATE127 = string `${A127}-${S127}`;
const int SHIFTED127 = A127 << 2;
const int BITS127 = SHIFTED127 | (B127 & 7) ^ 1;

function run127() returns int {
    string s = string `${F127}${D127}${S127}${LIST127.length()}${MAP127.length()}${TEMPLATE127}${NESTED127.length()}`;
    return s.length() + PICK127 + NEG127 + DEF127 + BITS127;
}

const int A128 = 3;
const int B128 = A128 * 7 + 2;
const int C128 = (B128 - A128) % 5;
const float F128 = <float>B128 / 2.0;
const decimal D128 = 1.5d * 3;
const string S128 = "prefix" + "x";
const boolean FLAG128 = B128 > 10;
const int[] LIST128 = [A128, B128, C128];
const map<int> MAP128 = {a: A128, b: B128};
const map<map<int>> NESTED128 = {x: MAP128, y: {c: C128}};
const int PICK128 = FLAG128 ? A128 : B128;
const int NEG128 = -A128;
const int? MAYBE128 = ();
const int DEF128 = MAYBE128 ?: 0;
const string TEMPLATE128 = string `${A128}-${S128}`;
const int SHIFTED128 = A128 << 2;
const int BITS128 = SHIFTED128 | (B128 & 7) ^ 1;

function run128() returns int {
    string s = string `${F128}${D128}${S128}${LIST128.length()}${MAP128.length()}${TEMPLATE128}${NESTED128.length()}`;
    return s.length() + PICK128 + NEG128 + DEF128 + BITS128;
}

const int A129 = 3;
const int B129 = A129 * 7 + 2;
const int C129 = (B129 - A129) % 5;
const float F129 = <float>B129 / 2.0;
const decimal D129 = 1.5d * 3;
const string S129 = "prefix" + "x";
const boolean FLAG129 = B129 > 10;
const int[] LIST129 = [A129, B129, C129];
const map<int> MAP129 = {a: A129, b: B129};
const map<map<int>> NESTED129 = {x: MAP129, y: {c: C129}};
const int PICK129 = FLAG129 ? A129 : B129;
const int NEG129 = -A129;
const int? MAYBE129 = ();
const int DEF129 = MAYBE129 ?: 0;
const string TEMPLATE129 = string `${A129}-${S129}`;
const int SHIFTED129 = A129 << 2;
const int BITS129 = SHIFTED129 | (B129 & 7) ^ 1;

function run129() returns int {
    string s = string `${F129}${D129}${S129}${LIST129.length()}${MAP129.length()}${TEMPLATE129}${NESTED129.length()}`;
    return s.length() + PICK129 + NEG129 + DEF129 + BITS129;
}

const int A130 = 3;
const int B130 = A130 * 7 + 2;
const int C130 = (B130 - A130) % 5;
const float F130 = <float>B130 / 2.0;
const decimal D130 = 1.5d * 3;
const string S130 = "prefix" + "x";
const boolean FLAG130 = B130 > 10;
const int[] LIST130 = [A130, B130, C130];
const map<int> MAP130 = {a: A130, b: B130};
const map<map<int>> NESTED130 = {x: MAP130, y: {c: C130}};
const int PICK130 = FLAG130 ? A130 : B130;
const int NEG130 = -A130;
const int? MAYBE130 = ();
const int DEF130 = MAYBE130 ?: 0;
const string TEMPLATE130 = string `${A130}-${S130}`;
const int SHIFTED130 = A130 << 2;
const int BITS130 = SHIFTED130 | (B130 & 7) ^ 1;

function run130() returns int {
    string s = string `${F130}${D130}${S130}${LIST130.length()}${MAP130.length()}${TEMPLATE130}${NESTED130.length()}`;
    return s.length() + PICK130 + NEG130 + DEF130 + BITS130;
}

const int A131 = 3;
const int B131 = A131 * 7 + 2;
const int C131 = (B131 - A131) % 5;
const float F131 = <float>B131 / 2.0;
const decimal D131 = 1.5d * 3;
const string S131 = "prefix" + "x";
const boolean FLAG131 = B131 > 10;
const int[] LIST131 = [A131, B131, C131];
const map<int> MAP131 = {a: A131, b: B131};
const map<map<int>> NESTED131 = {x: MAP131, y: {c: C131}};
const int PICK131 = FLAG131 ? A131 : B131;
const int NEG131 = -A131;
const int? MAYBE131 = ();
const int DEF131 = MAYBE131 ?: 0;
const string TEMPLATE131 = string `${A131}-${S131}`;
const int SHIFTED131 = A131 << 2;
const int BITS131 = SHIFTED131 | (B131 & 7) ^ 1;

function run131() returns int {
    string s = string `${F131}${D131}${S131}${LIST131.length()}${MAP131.length()}${TEMPLATE131}${NESTED131.length()}`;
    return s.length() + PICK131 + NEG131 + DEF131 + BITS131;
}

const int A132 = 3;
const int B132 = A132 * 7 + 2;
const int C132 = (B132 - A132) % 5;
const float F132 = <float>B132 / 2.0;
const decimal D132 = 1.5d * 3;
const string S132 = "prefix" + "x";
const boolean FLAG132 = B132 > 10;
const int[] LIST132 = [A132, B132, C132];
const map<int> MAP132 = {a: A132, b: B132};
const map<map<int>> NESTED132 = {x: MAP132, y: {c: C132}};
const int PICK132 = FLAG132 ? A132 : B132;
const int NEG132 = -A132;
const int? MAYBE132 = ();
const int DEF132 = MAYBE132 ?: 0;
const string TEMPLATE132 = string `${A132}-${S132}`;
const int SHIFTED132 = A132 << 2;
const int BITS132 = SHIFTED132 | (B132 & 7) ^ 1;

function run132() returns int {
    string s = string `${F132}${D132}${S132}${LIST132.length()}${MAP132.length()}${TEMPLATE132}${NESTED132.length()}`;
    return s.length() + PICK132 + NEG132 + DEF132 + BITS132;
}

const int A133 = 3;
const int B133 = A133 * 7 + 2;
const int C133 = (B133 - A133) % 5;
const float F133 = <float>B133 / 2.0;
const decimal D133 = 1.5d * 3;
const string S133 = "prefix" + "x";
const boolean FLAG133 = B133 > 10;
const int[] LIST133 = [A133, B133, C133];
const map<int> MAP133 = {a: A133, b: B133};
const map<map<int>> NESTED133 = {x: MAP133, y: {c: C133}};
const int PICK133 = FLAG133 ? A133 : B133;
const int NEG133 = -A133;
const int? MAYBE133 = ();
const int DEF133 = MAYBE133 ?: 0;
const string TEMPLATE133 = string `${A133}-${S133}`;
const int SHIFTED133 = A133 << 2;
const int BITS133 = SHIFTED133 | (B133 & 7) ^ 1;

function run133() returns int {
    string s = string `${F133}${D133}${S133}${LIST133.length()}${MAP133.length()}${TEMPLATE133}${NESTED133.length()}`;
    return s.length() + PICK133 + NEG133 + DEF133 + BITS133;
}

const int A134 = 3;
const int B134 = A134 * 7 + 2;
const int C134 = (B134 - A134) % 5;
const float F134 = <float>B134 / 2.0;
const decimal D134 = 1.5d * 3;
const string S134 = "prefix" + "x";
const boolean FLAG134 = B134 > 10;
const int[] LIST134 = [A134, B134, C134];
const map<int> MAP134 = {a: A134, b: B134};
const map<map<int>> NESTED134 = {x: MAP134, y: {c: C134}};
const int PICK134 = FLAG134 ? A134 : B134;
const int NEG134 = -A134;
const int? MAYBE134 = ();
const int DEF134 = MAYBE134 ?: 0;
const string TEMPLATE134 = string `${A134}-${S134}`;
const int SHIFTED134 = A134 << 2;
const int BITS134 = SHIFTED134 | (B134 & 7) ^ 1;

function run134() returns int {
    string s = string `${F134}${D134}${S134}${LIST134.length()}${MAP134.length()}${TEMPLATE134}${NESTED134.length()}`;
    return s.length() + PICK134 + NEG134 + DEF134 + BITS134;
}

const int A135 = 3;
const int B135 = A135 * 7 + 2;
const int C135 = (B135 - A135) % 5;
const float F135 = <float>B135 / 2.0;
const decimal D135 = 1.5d * 3;
const string S135 = "prefix" + "x";
const boolean FLAG135 = B135 > 10;
const int[] LIST135 = [A135, B135, C135];
const map<int> MAP135 = {a: A135, b: B135};
const map<map<int>> NESTED135 = {x: MAP135, y: {c: C135}};
const int PICK135 = FLAG135 ? A135 : B135;
const int NEG135 = -A135;
const int? MAYBE135 = ();
const int DEF135 = MAYBE135 ?: 0;
const string TEMPLATE135 = string `${A135}-${S135}`;
const int SHIFTED135 = A135 << 2;
const int BITS135 = SHIFTED135 | (B135 & 7) ^ 1;

function run135() returns int {
    string s = string `${F135}${D135}${S135}${LIST135.length()}${MAP135.length()}${TEMPLATE135}${NESTED135.length()}`;
    return s.length() + PICK135 + NEG135 + DEF135 + BITS135;
}

const int A136 = 3;
const int B136 = A136 * 7 + 2;
const int C136 = (B136 - A136) % 5;
const float F136 = <float>B136 / 2.0;
const decimal D136 = 1.5d * 3;
const string S136 = "prefix" + "x";
const boolean FLAG136 = B136 > 10;
const int[] LIST136 = [A136, B136, C136];
const map<int> MAP136 = {a: A136, b: B136};
const map<map<int>> NESTED136 = {x: MAP136, y: {c: C136}};
const int PICK136 = FLAG136 ? A136 : B136;
const int NEG136 = -A136;
const int? MAYBE136 = ();
const int DEF136 = MAYBE136 ?: 0;
const string TEMPLATE136 = string `${A136}-${S136}`;
const int SHIFTED136 = A136 << 2;
const int BITS136 = SHIFTED136 | (B136 & 7) ^ 1;

function run136() returns int {
    string s = string `${F136}${D136}${S136}${LIST136.length()}${MAP136.length()}${TEMPLATE136}${NESTED136.length()}`;
    return s.length() + PICK136 + NEG136 + DEF136 + BITS136;
}

const int A137 = 3;
const int B137 = A137 * 7 + 2;
const int C137 = (B137 - A137) % 5;
const float F137 = <float>B137 / 2.0;
const decimal D137 = 1.5d * 3;
const string S137 = "prefix" + "x";
const boolean FLAG137 = B137 > 10;
const int[] LIST137 = [A137, B137, C137];
const map<int> MAP137 = {a: A137, b: B137};
const map<map<int>> NESTED137 = {x: MAP137, y: {c: C137}};
const int PICK137 = FLAG137 ? A137 : B137;
const int NEG137 = -A137;
const int? MAYBE137 = ();
const int DEF137 = MAYBE137 ?: 0;
const string TEMPLATE137 = string `${A137}-${S137}`;
const int SHIFTED137 = A137 << 2;
const int BITS137 = SHIFTED137 | (B137 & 7) ^ 1;

function run137() returns int {
    string s = string `${F137}${D137}${S137}${LIST137.length()}${MAP137.length()}${TEMPLATE137}${NESTED137.length()}`;
    return s.length() + PICK137 + NEG137 + DEF137 + BITS137;
}

const int A138 = 3;
const int B138 = A138 * 7 + 2;
const int C138 = (B138 - A138) % 5;
const float F138 = <float>B138 / 2.0;
const decimal D138 = 1.5d * 3;
const string S138 = "prefix" + "x";
const boolean FLAG138 = B138 > 10;
const int[] LIST138 = [A138, B138, C138];
const map<int> MAP138 = {a: A138, b: B138};
const map<map<int>> NESTED138 = {x: MAP138, y: {c: C138}};
const int PICK138 = FLAG138 ? A138 : B138;
const int NEG138 = -A138;
const int? MAYBE138 = ();
const int DEF138 = MAYBE138 ?: 0;
const string TEMPLATE138 = string `${A138}-${S138}`;
const int SHIFTED138 = A138 << 2;
const int BITS138 = SHIFTED138 | (B138 & 7) ^ 1;

function run138() returns int {
    string s = string `${F138}${D138}${S138}${LIST138.length()}${MAP138.length()}${TEMPLATE138}${NESTED138.length()}`;
    return s.length() + PICK138 + NEG138 + DEF138 + BITS138;
}

const int A139 = 3;
const int B139 = A139 * 7 + 2;
const int C139 = (B139 - A139) % 5;
const float F139 = <float>B139 / 2.0;
const decimal D139 = 1.5d * 3;
const string S139 = "prefix" + "x";
const boolean FLAG139 = B139 > 10;
const int[] LIST139 = [A139, B139, C139];
const map<int> MAP139 = {a: A139, b: B139};
const map<map<int>> NESTED139 = {x: MAP139, y: {c: C139}};
const int PICK139 = FLAG139 ? A139 : B139;
const int NEG139 = -A139;
const int? MAYBE139 = ();
const int DEF139 = MAYBE139 ?: 0;
const string TEMPLATE139 = string `${A139}-${S139}`;
const int SHIFTED139 = A139 << 2;
const int BITS139 = SHIFTED139 | (B139 & 7) ^ 1;

function run139() returns int {
    string s = string `${F139}${D139}${S139}${LIST139.length()}${MAP139.length()}${TEMPLATE139}${NESTED139.length()}`;
    return s.length() + PICK139 + NEG139 + DEF139 + BITS139;
}

const int A140 = 3;
const int B140 = A140 * 7 + 2;
const int C140 = (B140 - A140) % 5;
const float F140 = <float>B140 / 2.0;
const decimal D140 = 1.5d * 3;
const string S140 = "prefix" + "x";
const boolean FLAG140 = B140 > 10;
const int[] LIST140 = [A140, B140, C140];
const map<int> MAP140 = {a: A140, b: B140};
const map<map<int>> NESTED140 = {x: MAP140, y: {c: C140}};
const int PICK140 = FLAG140 ? A140 : B140;
const int NEG140 = -A140;
const int? MAYBE140 = ();
const int DEF140 = MAYBE140 ?: 0;
const string TEMPLATE140 = string `${A140}-${S140}`;
const int SHIFTED140 = A140 << 2;
const int BITS140 = SHIFTED140 | (B140 & 7) ^ 1;

function run140() returns int {
    string s = string `${F140}${D140}${S140}${LIST140.length()}${MAP140.length()}${TEMPLATE140}${NESTED140.length()}`;
    return s.length() + PICK140 + NEG140 + DEF140 + BITS140;
}

const int A141 = 3;
const int B141 = A141 * 7 + 2;
const int C141 = (B141 - A141) % 5;
const float F141 = <float>B141 / 2.0;
const decimal D141 = 1.5d * 3;
const string S141 = "prefix" + "x";
const boolean FLAG141 = B141 > 10;
const int[] LIST141 = [A141, B141, C141];
const map<int> MAP141 = {a: A141, b: B141};
const map<map<int>> NESTED141 = {x: MAP141, y: {c: C141}};
const int PICK141 = FLAG141 ? A141 : B141;
const int NEG141 = -A141;
const int? MAYBE141 = ();
const int DEF141 = MAYBE141 ?: 0;
const string TEMPLATE141 = string `${A141}-${S141}`;
const int SHIFTED141 = A141 << 2;
const int BITS141 = SHIFTED141 | (B141 & 7) ^ 1;

function run141() returns int {
    string s = string `${F141}${D141}${S141}${LIST141.length()}${MAP141.length()}${TEMPLATE141}${NESTED141.length()}`;
    return s.length() + PICK141 + NEG141 + DEF141 + BITS141;
}

const int A142 = 3;
const int B142 = A142 * 7 + 2;
const int C142 = (B142 - A142) % 5;
const float F142 = <float>B142 / 2.0;
const decimal D142 = 1.5d * 3;
const string S142 = "prefix" + "x";
const boolean FLAG142 = B142 > 10;
const int[] LIST142 = [A142, B142, C142];
const map<int> MAP142 = {a: A142, b: B142};
const map<map<int>> NESTED142 = {x: MAP142, y: {c: C142}};
const int PICK142 = FLAG142 ? A142 : B142;
const int NEG142 = -A142;
const int? MAYBE142 = ();
const int DEF142 = MAYBE142 ?: 0;
const string TEMPLATE142 = string `${A142}-${S142}`;
const int SHIFTED142 = A142 << 2;
const int BITS142 = SHIFTED142 | (B142 & 7) ^ 1;

function run142() returns int {
    string s = string `${F142}${D142}${S142}${LIST142.length()}${MAP142.length()}${TEMPLATE142}${NESTED142.length()}`;
    return s.length() + PICK142 + NEG142 + DEF142 + BITS142;
}

const int A143 = 3;
const int B143 = A143 * 7 + 2;
const int C143 = (B143 - A143) % 5;
const float F143 = <float>B143 / 2.0;
const decimal D143 = 1.5d * 3;
const string S143 = "prefix" + "x";
const boolean FLAG143 = B143 > 10;
const int[] LIST143 = [A143, B143, C143];
const map<int> MAP143 = {a: A143, b: B143};
const map<map<int>> NESTED143 = {x: MAP143, y: {c: C143}};
const int PICK143 = FLAG143 ? A143 : B143;
const int NEG143 = -A143;
const int? MAYBE143 = ();
const int DEF143 = MAYBE143 ?: 0;
const string TEMPLATE143 = string `${A143}-${S143}`;
const int SHIFTED143 = A143 << 2;
const int BITS143 = SHIFTED143 | (B143 & 7) ^ 1;

function run143() returns int {
    string s = string `${F143}${D143}${S143}${LIST143.length()}${MAP143.length()}${TEMPLATE143}${NESTED143.length()}`;
    return s.length() + PICK143 + NEG143 + DEF143 + BITS143;
}

const int A144 = 3;
const int B144 = A144 * 7 + 2;
const int C144 = (B144 - A144) % 5;
const float F144 = <float>B144 / 2.0;
const decimal D144 = 1.5d * 3;
const string S144 = "prefix" + "x";
const boolean FLAG144 = B144 > 10;
const int[] LIST144 = [A144, B144, C144];
const map<int> MAP144 = {a: A144, b: B144};
const map<map<int>> NESTED144 = {x: MAP144, y: {c: C144}};
const int PICK144 = FLAG144 ? A144 : B144;
const int NEG144 = -A144;
const int? MAYBE144 = ();
const int DEF144 = MAYBE144 ?: 0;
const string TEMPLATE144 = string `${A144}-${S144}`;
const int SHIFTED144 = A144 << 2;
const int BITS144 = SHIFTED144 | (B144 & 7) ^ 1;

function run144() returns int {
    string s = string `${F144}${D144}${S144}${LIST144.length()}${MAP144.length()}${TEMPLATE144}${NESTED144.length()}`;
    return s.length() + PICK144 + NEG144 + DEF144 + BITS144;
}

const int A145 = 3;
const int B145 = A145 * 7 + 2;
const int C145 = (B145 - A145) % 5;
const float F145 = <float>B145 / 2.0;
const decimal D145 = 1.5d * 3;
const string S145 = "prefix" + "x";
const boolean FLAG145 = B145 > 10;
const int[] LIST145 = [A145, B145, C145];
const map<int> MAP145 = {a: A145, b: B145};
const map<map<int>> NESTED145 = {x: MAP145, y: {c: C145}};
const int PICK145 = FLAG145 ? A145 : B145;
const int NEG145 = -A145;
const int? MAYBE145 = ();
const int DEF145 = MAYBE145 ?: 0;
const string TEMPLATE145 = string `${A145}-${S145}`;
const int SHIFTED145 = A145 << 2;
const int BITS145 = SHIFTED145 | (B145 & 7) ^ 1;

function run145() returns int {
    string s = string `${F145}${D145}${S145}${LIST145.length()}${MAP145.length()}${TEMPLATE145}${NESTED145.length()}`;
    return s.length() + PICK145 + NEG145 + DEF145 + BITS145;
}

const int A146 = 3;
const int B146 = A146 * 7 + 2;
const int C146 = (B146 - A146) % 5;
const float F146 = <float>B146 / 2.0;
const decimal D146 = 1.5d * 3;
const string S146 = "prefix" + "x";
const boolean FLAG146 = B146 > 10;
const int[] LIST146 = [A146, B146, C146];
const map<int> MAP146 = {a: A146, b: B146};
const map<map<int>> NESTED146 = {x: MAP146, y: {c: C146}};
const int PICK146 = FLAG146 ? A146 : B146;
const int NEG146 = -A146;
const int? MAYBE146 = ();
const int DEF146 = MAYBE146 ?: 0;
const string TEMPLATE146 = string `${A146}-${S146}`;
const int SHIFTED146 = A146 << 2;
const int BITS146 = SHIFTED146 | (B146 & 7) ^ 1;

function run146() returns int {
    string s = string `${F146}${D146}${S146}${LIST146.length()}${MAP146.length()}${TEMPLATE146}${NESTED146.length()}`;
    return s.length() + PICK146 + NEG146 + DEF146 + BITS146;
}

const int A147 = 3;
const int B147 = A147 * 7 + 2;
const int C147 = (B147 - A147) % 5;
const float F147 = <float>B147 / 2.0;
const decimal D147 = 1.5d * 3;
const string S147 = "prefix" + "x";
const boolean FLAG147 = B147 > 10;
const int[] LIST147 = [A147, B147, C147];
const map<int> MAP147 = {a: A147, b: B147};
const map<map<int>> NESTED147 = {x: MAP147, y: {c: C147}};
const int PICK147 = FLAG147 ? A147 : B147;
const int NEG147 = -A147;
const int? MAYBE147 = ();
const int DEF147 = MAYBE147 ?: 0;
const string TEMPLATE147 = string `${A147}-${S147}`;
const int SHIFTED147 = A147 << 2;
const int BITS147 = SHIFTED147 | (B147 & 7) ^ 1;

function run147() returns int {
    string s = string `${F147}${D147}${S147}${LIST147.length()}${MAP147.length()}${TEMPLATE147}${NESTED147.length()}`;
    return s.length() + PICK147 + NEG147 + DEF147 + BITS147;
}

const int A148 = 3;
const int B148 = A148 * 7 + 2;
const int C148 = (B148 - A148) % 5;
const float F148 = <float>B148 / 2.0;
const decimal D148 = 1.5d * 3;
const string S148 = "prefix" + "x";
const boolean FLAG148 = B148 > 10;
const int[] LIST148 = [A148, B148, C148];
const map<int> MAP148 = {a: A148, b: B148};
const map<map<int>> NESTED148 = {x: MAP148, y: {c: C148}};
const int PICK148 = FLAG148 ? A148 : B148;
const int NEG148 = -A148;
const int? MAYBE148 = ();
const int DEF148 = MAYBE148 ?: 0;
const string TEMPLATE148 = string `${A148}-${S148}`;
const int SHIFTED148 = A148 << 2;
const int BITS148 = SHIFTED148 | (B148 & 7) ^ 1;

function run148() returns int {
    string s = string `${F148}${D148}${S148}${LIST148.length()}${MAP148.length()}${TEMPLATE148}${NESTED148.length()}`;
    return s.length() + PICK148 + NEG148 + DEF148 + BITS148;
}

const int A149 = 3;
const int B149 = A149 * 7 + 2;
const int C149 = (B149 - A149) % 5;
const float F149 = <float>B149 / 2.0;
const decimal D149 = 1.5d * 3;
const string S149 = "prefix" + "x";
const boolean FLAG149 = B149 > 10;
const int[] LIST149 = [A149, B149, C149];
const map<int> MAP149 = {a: A149, b: B149};
const map<map<int>> NESTED149 = {x: MAP149, y: {c: C149}};
const int PICK149 = FLAG149 ? A149 : B149;
const int NEG149 = -A149;
const int? MAYBE149 = ();
const int DEF149 = MAYBE149 ?: 0;
const string TEMPLATE149 = string `${A149}-${S149}`;
const int SHIFTED149 = A149 << 2;
const int BITS149 = SHIFTED149 | (B149 & 7) ^ 1;

function run149() returns int {
    string s = string `${F149}${D149}${S149}${LIST149.length()}${MAP149.length()}${TEMPLATE149}${NESTED149.length()}`;
    return s.length() + PICK149 + NEG149 + DEF149 + BITS149;
}

const int A150 = 3;
const int B150 = A150 * 7 + 2;
const int C150 = (B150 - A150) % 5;
const float F150 = <float>B150 / 2.0;
const decimal D150 = 1.5d * 3;
const string S150 = "prefix" + "x";
const boolean FLAG150 = B150 > 10;
const int[] LIST150 = [A150, B150, C150];
const map<int> MAP150 = {a: A150, b: B150};
const map<map<int>> NESTED150 = {x: MAP150, y: {c: C150}};
const int PICK150 = FLAG150 ? A150 : B150;
const int NEG150 = -A150;
const int? MAYBE150 = ();
const int DEF150 = MAYBE150 ?: 0;
const string TEMPLATE150 = string `${A150}-${S150}`;
const int SHIFTED150 = A150 << 2;
const int BITS150 = SHIFTED150 | (B150 & 7) ^ 1;

function run150() returns int {
    string s = string `${F150}${D150}${S150}${LIST150.length()}${MAP150.length()}${TEMPLATE150}${NESTED150.length()}`;
    return s.length() + PICK150 + NEG150 + DEF150 + BITS150;
}

const int A151 = 3;
const int B151 = A151 * 7 + 2;
const int C151 = (B151 - A151) % 5;
const float F151 = <float>B151 / 2.0;
const decimal D151 = 1.5d * 3;
const string S151 = "prefix" + "x";
const boolean FLAG151 = B151 > 10;
const int[] LIST151 = [A151, B151, C151];
const map<int> MAP151 = {a: A151, b: B151};
const map<map<int>> NESTED151 = {x: MAP151, y: {c: C151}};
const int PICK151 = FLAG151 ? A151 : B151;
const int NEG151 = -A151;
const int? MAYBE151 = ();
const int DEF151 = MAYBE151 ?: 0;
const string TEMPLATE151 = string `${A151}-${S151}`;
const int SHIFTED151 = A151 << 2;
const int BITS151 = SHIFTED151 | (B151 & 7) ^ 1;

function run151() returns int {
    string s = string `${F151}${D151}${S151}${LIST151.length()}${MAP151.length()}${TEMPLATE151}${NESTED151.length()}`;
    return s.length() + PICK151 + NEG151 + DEF151 + BITS151;
}

const int A152 = 3;
const int B152 = A152 * 7 + 2;
const int C152 = (B152 - A152) % 5;
const float F152 = <float>B152 / 2.0;
const decimal D152 = 1.5d * 3;
const string S152 = "prefix" + "x";
const boolean FLAG152 = B152 > 10;
const int[] LIST152 = [A152, B152, C152];
const map<int> MAP152 = {a: A152, b: B152};
const map<map<int>> NESTED152 = {x: MAP152, y: {c: C152}};
const int PICK152 = FLAG152 ? A152 : B152;
const int NEG152 = -A152;
const int? MAYBE152 = ();
const int DEF152 = MAYBE152 ?: 0;
const string TEMPLATE152 = string `${A152}-${S152}`;
const int SHIFTED152 = A152 << 2;
const int BITS152 = SHIFTED152 | (B152 & 7) ^ 1;

function run152() returns int {
    string s = string `${F152}${D152}${S152}${LIST152.length()}${MAP152.length()}${TEMPLATE152}${NESTED152.length()}`;
    return s.length() + PICK152 + NEG152 + DEF152 + BITS152;
}

const int A153 = 3;
const int B153 = A153 * 7 + 2;
const int C153 = (B153 - A153) % 5;
const float F153 = <float>B153 / 2.0;
const decimal D153 = 1.5d * 3;
const string S153 = "prefix" + "x";
const boolean FLAG153 = B153 > 10;
const int[] LIST153 = [A153, B153, C153];
const map<int> MAP153 = {a: A153, b: B153};
const map<map<int>> NESTED153 = {x: MAP153, y: {c: C153}};
const int PICK153 = FLAG153 ? A153 : B153;
const int NEG153 = -A153;
const int? MAYBE153 = ();
const int DEF153 = MAYBE153 ?: 0;
const string TEMPLATE153 = string `${A153}-${S153}`;
const int SHIFTED153 = A153 << 2;
const int BITS153 = SHIFTED153 | (B153 & 7) ^ 1;

function run153() returns int {
    string s = string `${F153}${D153}${S153}${LIST153.length()}${MAP153.length()}${TEMPLATE153}${NESTED153.length()}`;
    return s.length() + PICK153 + NEG153 + DEF153 + BITS153;
}

const int A154 = 3;
const int B154 = A154 * 7 + 2;
const int C154 = (B154 - A154) % 5;
const float F154 = <float>B154 / 2.0;
const decimal D154 = 1.5d * 3;
const string S154 = "prefix" + "x";
const boolean FLAG154 = B154 > 10;
const int[] LIST154 = [A154, B154, C154];
const map<int> MAP154 = {a: A154, b: B154};
const map<map<int>> NESTED154 = {x: MAP154, y: {c: C154}};
const int PICK154 = FLAG154 ? A154 : B154;
const int NEG154 = -A154;
const int? MAYBE154 = ();
const int DEF154 = MAYBE154 ?: 0;
const string TEMPLATE154 = string `${A154}-${S154}`;
const int SHIFTED154 = A154 << 2;
const int BITS154 = SHIFTED154 | (B154 & 7) ^ 1;

function run154() returns int {
    string s = string `${F154}${D154}${S154}${LIST154.length()}${MAP154.length()}${TEMPLATE154}${NESTED154.length()}`;
    return s.length() + PICK154 + NEG154 + DEF154 + BITS154;
}

const int A155 = 3;
const int B155 = A155 * 7 + 2;
const int C155 = (B155 - A155) % 5;
const float F155 = <float>B155 / 2.0;
const decimal D155 = 1.5d * 3;
const string S155 = "prefix" + "x";
const boolean FLAG155 = B155 > 10;
const int[] LIST155 = [A155, B155, C155];
const map<int> MAP155 = {a: A155, b: B155};
const map<map<int>> NESTED155 = {x: MAP155, y: {c: C155}};
const int PICK155 = FLAG155 ? A155 : B155;
const int NEG155 = -A155;
const int? MAYBE155 = ();
const int DEF155 = MAYBE155 ?: 0;
const string TEMPLATE155 = string `${A155}-${S155}`;
const int SHIFTED155 = A155 << 2;
const int BITS155 = SHIFTED155 | (B155 & 7) ^ 1;

function run155() returns int {
    string s = string `${F155}${D155}${S155}${LIST155.length()}${MAP155.length()}${TEMPLATE155}${NESTED155.length()}`;
    return s.length() + PICK155 + NEG155 + DEF155 + BITS155;
}

const int A156 = 3;
const int B156 = A156 * 7 + 2;
const int C156 = (B156 - A156) % 5;
const float F156 = <float>B156 / 2.0;
const decimal D156 = 1.5d * 3;
const string S156 = "prefix" + "x";
const boolean FLAG156 = B156 > 10;
const int[] LIST156 = [A156, B156, C156];
const map<int> MAP156 = {a: A156, b: B156};
const map<map<int>> NESTED156 = {x: MAP156, y: {c: C156}};
const int PICK156 = FLAG156 ? A156 : B156;
const int NEG156 = -A156;
const int? MAYBE156 = ();
const int DEF156 = MAYBE156 ?: 0;
const string TEMPLATE156 = string `${A156}-${S156}`;
const int SHIFTED156 = A156 << 2;
const int BITS156 = SHIFTED156 | (B156 & 7) ^ 1;

function run156() returns int {
    string s = string `${F156}${D156}${S156}${LIST156.length()}${MAP156.length()}${TEMPLATE156}${NESTED156.length()}`;
    return s.length() + PICK156 + NEG156 + DEF156 + BITS156;
}

const int A157 = 3;
const int B157 = A157 * 7 + 2;
const int C157 = (B157 - A157) % 5;
const float F157 = <float>B157 / 2.0;
const decimal D157 = 1.5d * 3;
const string S157 = "prefix" + "x";
const boolean FLAG157 = B157 > 10;
const int[] LIST157 = [A157, B157, C157];
const map<int> MAP157 = {a: A157, b: B157};
const map<map<int>> NESTED157 = {x: MAP157, y: {c: C157}};
const int PICK157 = FLAG157 ? A157 : B157;
const int NEG157 = -A157;
const int? MAYBE157 = ();
const int DEF157 = MAYBE157 ?: 0;
const string TEMPLATE157 = string `${A157}-${S157}`;
const int SHIFTED157 = A157 << 2;
const int BITS157 = SHIFTED157 | (B157 & 7) ^ 1;

function run157() returns int {
    string s = string `${F157}${D157}${S157}${LIST157.length()}${MAP157.length()}${TEMPLATE157}${NESTED157.length()}`;
    return s.length() + PICK157 + NEG157 + DEF157 + BITS157;
}

const int A158 = 3;
const int B158 = A158 * 7 + 2;
const int C158 = (B158 - A158) % 5;
const float F158 = <float>B158 / 2.0;
const decimal D158 = 1.5d * 3;
const string S158 = "prefix" + "x";
const boolean FLAG158 = B158 > 10;
const int[] LIST158 = [A158, B158, C158];
const map<int> MAP158 = {a: A158, b: B158};
const map<map<int>> NESTED158 = {x: MAP158, y: {c: C158}};
const int PICK158 = FLAG158 ? A158 : B158;
const int NEG158 = -A158;
const int? MAYBE158 = ();
const int DEF158 = MAYBE158 ?: 0;
const string TEMPLATE158 = string `${A158}-${S158}`;
const int SHIFTED158 = A158 << 2;
const int BITS158 = SHIFTED158 | (B158 & 7) ^ 1;

function run158() returns int {
    string s = string `${F158}${D158}${S158}${LIST158.length()}${MAP158.length()}${TEMPLATE158}${NESTED158.length()}`;
    return s.length() + PICK158 + NEG158 + DEF158 + BITS158;
}

const int A159 = 3;
const int B159 = A159 * 7 + 2;
const int C159 = (B159 - A159) % 5;
const float F159 = <float>B159 / 2.0;
const decimal D159 = 1.5d * 3;
const string S159 = "prefix" + "x";
const boolean FLAG159 = B159 > 10;
const int[] LIST159 = [A159, B159, C159];
const map<int> MAP159 = {a: A159, b: B159};
const map<map<int>> NESTED159 = {x: MAP159, y: {c: C159}};
const int PICK159 = FLAG159 ? A159 : B159;
const int NEG159 = -A159;
const int? MAYBE159 = ();
const int DEF159 = MAYBE159 ?: 0;
const string TEMPLATE159 = string `${A159}-${S159}`;
const int SHIFTED159 = A159 << 2;
const int BITS159 = SHIFTED159 | (B159 & 7) ^ 1;

function run159() returns int {
    string s = string `${F159}${D159}${S159}${LIST159.length()}${MAP159.length()}${TEMPLATE159}${NESTED159.length()}`;
    return s.length() + PICK159 + NEG159 + DEF159 + BITS159;
}

const int A160 = 3;
const int B160 = A160 * 7 + 2;
const int C160 = (B160 - A160) % 5;
const float F160 = <float>B160 / 2.0;
const decimal D160 = 1.5d * 3;
const string S160 = "prefix" + "x";
const boolean FLAG160 = B160 > 10;
const int[] LIST160 = [A160, B160, C160];
const map<int> MAP160 = {a: A160, b: B160};
const map<map<int>> NESTED160 = {x: MAP160, y: {c: C160}};
const int PICK160 = FLAG160 ? A160 : B160;
const int NEG160 = -A160;
const int? MAYBE160 = ();
const int DEF160 = MAYBE160 ?: 0;
const string TEMPLATE160 = string `${A160}-${S160}`;
const int SHIFTED160 = A160 << 2;
const int BITS160 = SHIFTED160 | (B160 & 7) ^ 1;

function run160() returns int {
    string s = string `${F160}${D160}${S160}${LIST160.length()}${MAP160.length()}${TEMPLATE160}${NESTED160.length()}`;
    return s.length() + PICK160 + NEG160 + DEF160 + BITS160;
}

const int A161 = 3;
const int B161 = A161 * 7 + 2;
const int C161 = (B161 - A161) % 5;
const float F161 = <float>B161 / 2.0;
const decimal D161 = 1.5d * 3;
const string S161 = "prefix" + "x";
const boolean FLAG161 = B161 > 10;
const int[] LIST161 = [A161, B161, C161];
const map<int> MAP161 = {a: A161, b: B161};
const map<map<int>> NESTED161 = {x: MAP161, y: {c: C161}};
const int PICK161 = FLAG161 ? A161 : B161;
const int NEG161 = -A161;
const int? MAYBE161 = ();
const int DEF161 = MAYBE161 ?: 0;
const string TEMPLATE161 = string `${A161}-${S161}`;
const int SHIFTED161 = A161 << 2;
const int BITS161 = SHIFTED161 | (B161 & 7) ^ 1;

function run161() returns int {
    string s = string `${F161}${D161}${S161}${LIST161.length()}${MAP161.length()}${TEMPLATE161}${NESTED161.length()}`;
    return s.length() + PICK161 + NEG161 + DEF161 + BITS161;
}

const int A162 = 3;
const int B162 = A162 * 7 + 2;
const int C162 = (B162 - A162) % 5;
const float F162 = <float>B162 / 2.0;
const decimal D162 = 1.5d * 3;
const string S162 = "prefix" + "x";
const boolean FLAG162 = B162 > 10;
const int[] LIST162 = [A162, B162, C162];
const map<int> MAP162 = {a: A162, b: B162};
const map<map<int>> NESTED162 = {x: MAP162, y: {c: C162}};
const int PICK162 = FLAG162 ? A162 : B162;
const int NEG162 = -A162;
const int? MAYBE162 = ();
const int DEF162 = MAYBE162 ?: 0;
const string TEMPLATE162 = string `${A162}-${S162}`;
const int SHIFTED162 = A162 << 2;
const int BITS162 = SHIFTED162 | (B162 & 7) ^ 1;

function run162() returns int {
    string s = string `${F162}${D162}${S162}${LIST162.length()}${MAP162.length()}${TEMPLATE162}${NESTED162.length()}`;
    return s.length() + PICK162 + NEG162 + DEF162 + BITS162;
}

const int A163 = 3;
const int B163 = A163 * 7 + 2;
const int C163 = (B163 - A163) % 5;
const float F163 = <float>B163 / 2.0;
const decimal D163 = 1.5d * 3;
const string S163 = "prefix" + "x";
const boolean FLAG163 = B163 > 10;
const int[] LIST163 = [A163, B163, C163];
const map<int> MAP163 = {a: A163, b: B163};
const map<map<int>> NESTED163 = {x: MAP163, y: {c: C163}};
const int PICK163 = FLAG163 ? A163 : B163;
const int NEG163 = -A163;
const int? MAYBE163 = ();
const int DEF163 = MAYBE163 ?: 0;
const string TEMPLATE163 = string `${A163}-${S163}`;
const int SHIFTED163 = A163 << 2;
const int BITS163 = SHIFTED163 | (B163 & 7) ^ 1;

function run163() returns int {
    string s = string `${F163}${D163}${S163}${LIST163.length()}${MAP163.length()}${TEMPLATE163}${NESTED163.length()}`;
    return s.length() + PICK163 + NEG163 + DEF163 + BITS163;
}

const int A164 = 3;
const int B164 = A164 * 7 + 2;
const int C164 = (B164 - A164) % 5;
const float F164 = <float>B164 / 2.0;
const decimal D164 = 1.5d * 3;
const string S164 = "prefix" + "x";
const boolean FLAG164 = B164 > 10;
const int[] LIST164 = [A164, B164, C164];
const map<int> MAP164 = {a: A164, b: B164};
const map<map<int>> NESTED164 = {x: MAP164, y: {c: C164}};
const int PICK164 = FLAG164 ? A164 : B164;
const int NEG164 = -A164;
const int? MAYBE164 = ();
const int DEF164 = MAYBE164 ?: 0;
const string TEMPLATE164 = string `${A164}-${S164}`;
const int SHIFTED164 = A164 << 2;
const int BITS164 = SHIFTED164 | (B164 & 7) ^ 1;

function run164() returns int {
    string s = string `${F164}${D164}${S164}${LIST164.length()}${MAP164.length()}${TEMPLATE164}${NESTED164.length()}`;
    return s.length() + PICK164 + NEG164 + DEF164 + BITS164;
}

const int A165 = 3;
const int B165 = A165 * 7 + 2;
const int C165 = (B165 - A165) % 5;
const float F165 = <float>B165 / 2.0;
const decimal D165 = 1.5d * 3;
const string S165 = "prefix" + "x";
const boolean FLAG165 = B165 > 10;
const int[] LIST165 = [A165, B165, C165];
const map<int> MAP165 = {a: A165, b: B165};
const map<map<int>> NESTED165 = {x: MAP165, y: {c: C165}};
const int PICK165 = FLAG165 ? A165 : B165;
const int NEG165 = -A165;
const int? MAYBE165 = ();
const int DEF165 = MAYBE165 ?: 0;
const string TEMPLATE165 = string `${A165}-${S165}`;
const int SHIFTED165 = A165 << 2;
const int BITS165 = SHIFTED165 | (B165 & 7) ^ 1;

function run165() returns int {
    string s = string `${F165}${D165}${S165}${LIST165.length()}${MAP165.length()}${TEMPLATE165}${NESTED165.length()}`;
    return s.length() + PICK165 + NEG165 + DEF165 + BITS165;
}

const int A166 = 3;
const int B166 = A166 * 7 + 2;
const int C166 = (B166 - A166) % 5;
const float F166 = <float>B166 / 2.0;
const decimal D166 = 1.5d * 3;
const string S166 = "prefix" + "x";
const boolean FLAG166 = B166 > 10;
const int[] LIST166 = [A166, B166, C166];
const map<int> MAP166 = {a: A166, b: B166};
const map<map<int>> NESTED166 = {x: MAP166, y: {c: C166}};
const int PICK166 = FLAG166 ? A166 : B166;
const int NEG166 = -A166;
const int? MAYBE166 = ();
const int DEF166 = MAYBE166 ?: 0;
const string TEMPLATE166 = string `${A166}-${S166}`;
const int SHIFTED166 = A166 << 2;
const int BITS166 = SHIFTED166 | (B166 & 7) ^ 1;

function run166() returns int {
    string s = string `${F166}${D166}${S166}${LIST166.length()}${MAP166.length()}${TEMPLATE166}${NESTED166.length()}`;
    return s.length() + PICK166 + NEG166 + DEF166 + BITS166;
}

const int A167 = 3;
const int B167 = A167 * 7 + 2;
const int C167 = (B167 - A167) % 5;
const float F167 = <float>B167 / 2.0;
const decimal D167 = 1.5d * 3;
const string S167 = "prefix" + "x";
const boolean FLAG167 = B167 > 10;
const int[] LIST167 = [A167, B167, C167];
const map<int> MAP167 = {a: A167, b: B167};
const map<map<int>> NESTED167 = {x: MAP167, y: {c: C167}};
const int PICK167 = FLAG167 ? A167 : B167;
const int NEG167 = -A167;
const int? MAYBE167 = ();
const int DEF167 = MAYBE167 ?: 0;
const string TEMPLATE167 = string `${A167}-${S167}`;
const int SHIFTED167 = A167 << 2;
const int BITS167 = SHIFTED167 | (B167 & 7) ^ 1;

function run167() returns int {
    string s = string `${F167}${D167}${S167}${LIST167.length()}${MAP167.length()}${TEMPLATE167}${NESTED167.length()}`;
    return s.length() + PICK167 + NEG167 + DEF167 + BITS167;
}

const int A168 = 3;
const int B168 = A168 * 7 + 2;
const int C168 = (B168 - A168) % 5;
const float F168 = <float>B168 / 2.0;
const decimal D168 = 1.5d * 3;
const string S168 = "prefix" + "x";
const boolean FLAG168 = B168 > 10;
const int[] LIST168 = [A168, B168, C168];
const map<int> MAP168 = {a: A168, b: B168};
const map<map<int>> NESTED168 = {x: MAP168, y: {c: C168}};
const int PICK168 = FLAG168 ? A168 : B168;
const int NEG168 = -A168;
const int? MAYBE168 = ();
const int DEF168 = MAYBE168 ?: 0;
const string TEMPLATE168 = string `${A168}-${S168}`;
const int SHIFTED168 = A168 << 2;
const int BITS168 = SHIFTED168 | (B168 & 7) ^ 1;

function run168() returns int {
    string s = string `${F168}${D168}${S168}${LIST168.length()}${MAP168.length()}${TEMPLATE168}${NESTED168.length()}`;
    return s.length() + PICK168 + NEG168 + DEF168 + BITS168;
}

const int A169 = 3;
const int B169 = A169 * 7 + 2;
const int C169 = (B169 - A169) % 5;
const float F169 = <float>B169 / 2.0;
const decimal D169 = 1.5d * 3;
const string S169 = "prefix" + "x";
const boolean FLAG169 = B169 > 10;
const int[] LIST169 = [A169, B169, C169];
const map<int> MAP169 = {a: A169, b: B169};
const map<map<int>> NESTED169 = {x: MAP169, y: {c: C169}};
const int PICK169 = FLAG169 ? A169 : B169;
const int NEG169 = -A169;
const int? MAYBE169 = ();
const int DEF169 = MAYBE169 ?: 0;
const string TEMPLATE169 = string `${A169}-${S169}`;
const int SHIFTED169 = A169 << 2;
const int BITS169 = SHIFTED169 | (B169 & 7) ^ 1;

function run169() returns int {
    string s = string `${F169}${D169}${S169}${LIST169.length()}${MAP169.length()}${TEMPLATE169}${NESTED169.length()}`;
    return s.length() + PICK169 + NEG169 + DEF169 + BITS169;
}

const int A170 = 3;
const int B170 = A170 * 7 + 2;
const int C170 = (B170 - A170) % 5;
const float F170 = <float>B170 / 2.0;
const decimal D170 = 1.5d * 3;
const string S170 = "prefix" + "x";
const boolean FLAG170 = B170 > 10;
const int[] LIST170 = [A170, B170, C170];
const map<int> MAP170 = {a: A170, b: B170};
const map<map<int>> NESTED170 = {x: MAP170, y: {c: C170}};
const int PICK170 = FLAG170 ? A170 : B170;
const int NEG170 = -A170;
const int? MAYBE170 = ();
const int DEF170 = MAYBE170 ?: 0;
const string TEMPLATE170 = string `${A170}-${S170}`;
const int SHIFTED170 = A170 << 2;
const int BITS170 = SHIFTED170 | (B170 & 7) ^ 1;

function run170() returns int {
    string s = string `${F170}${D170}${S170}${LIST170.length()}${MAP170.length()}${TEMPLATE170}${NESTED170.length()}`;
    return s.length() + PICK170 + NEG170 + DEF170 + BITS170;
}

const int A171 = 3;
const int B171 = A171 * 7 + 2;
const int C171 = (B171 - A171) % 5;
const float F171 = <float>B171 / 2.0;
const decimal D171 = 1.5d * 3;
const string S171 = "prefix" + "x";
const boolean FLAG171 = B171 > 10;
const int[] LIST171 = [A171, B171, C171];
const map<int> MAP171 = {a: A171, b: B171};
const map<map<int>> NESTED171 = {x: MAP171, y: {c: C171}};
const int PICK171 = FLAG171 ? A171 : B171;
const int NEG171 = -A171;
const int? MAYBE171 = ();
const int DEF171 = MAYBE171 ?: 0;
const string TEMPLATE171 = string `${A171}-${S171}`;
const int SHIFTED171 = A171 << 2;
const int BITS171 = SHIFTED171 | (B171 & 7) ^ 1;

function run171() returns int {
    string s = string `${F171}${D171}${S171}${LIST171.length()}${MAP171.length()}${TEMPLATE171}${NESTED171.length()}`;
    return s.length() + PICK171 + NEG171 + DEF171 + BITS171;
}

const int A172 = 3;
const int B172 = A172 * 7 + 2;
const int C172 = (B172 - A172) % 5;
const float F172 = <float>B172 / 2.0;
const decimal D172 = 1.5d * 3;
const string S172 = "prefix" + "x";
const boolean FLAG172 = B172 > 10;
const int[] LIST172 = [A172, B172, C172];
const map<int> MAP172 = {a: A172, b: B172};
const map<map<int>> NESTED172 = {x: MAP172, y: {c: C172}};
const int PICK172 = FLAG172 ? A172 : B172;
const int NEG172 = -A172;
const int? MAYBE172 = ();
const int DEF172 = MAYBE172 ?: 0;
const string TEMPLATE172 = string `${A172}-${S172}`;
const int SHIFTED172 = A172 << 2;
const int BITS172 = SHIFTED172 | (B172 & 7) ^ 1;

function run172() returns int {
    string s = string `${F172}${D172}${S172}${LIST172.length()}${MAP172.length()}${TEMPLATE172}${NESTED172.length()}`;
    return s.length() + PICK172 + NEG172 + DEF172 + BITS172;
}

const int A173 = 3;
const int B173 = A173 * 7 + 2;
const int C173 = (B173 - A173) % 5;
const float F173 = <float>B173 / 2.0;
const decimal D173 = 1.5d * 3;
const string S173 = "prefix" + "x";
const boolean FLAG173 = B173 > 10;
const int[] LIST173 = [A173, B173, C173];
const map<int> MAP173 = {a: A173, b: B173};
const map<map<int>> NESTED173 = {x: MAP173, y: {c: C173}};
const int PICK173 = FLAG173 ? A173 : B173;
const int NEG173 = -A173;
const int? MAYBE173 = ();
const int DEF173 = MAYBE173 ?: 0;
const string TEMPLATE173 = string `${A173}-${S173}`;
const int SHIFTED173 = A173 << 2;
const int BITS173 = SHIFTED173 | (B173 & 7) ^ 1;

function run173() returns int {
    string s = string `${F173}${D173}${S173}${LIST173.length()}${MAP173.length()}${TEMPLATE173}${NESTED173.length()}`;
    return s.length() + PICK173 + NEG173 + DEF173 + BITS173;
}

const int A174 = 3;
const int B174 = A174 * 7 + 2;
const int C174 = (B174 - A174) % 5;
const float F174 = <float>B174 / 2.0;
const decimal D174 = 1.5d * 3;
const string S174 = "prefix" + "x";
const boolean FLAG174 = B174 > 10;
const int[] LIST174 = [A174, B174, C174];
const map<int> MAP174 = {a: A174, b: B174};
const map<map<int>> NESTED174 = {x: MAP174, y: {c: C174}};
const int PICK174 = FLAG174 ? A174 : B174;
const int NEG174 = -A174;
const int? MAYBE174 = ();
const int DEF174 = MAYBE174 ?: 0;
const string TEMPLATE174 = string `${A174}-${S174}`;
const int SHIFTED174 = A174 << 2;
const int BITS174 = SHIFTED174 | (B174 & 7) ^ 1;

function run174() returns int {
    string s = string `${F174}${D174}${S174}${LIST174.length()}${MAP174.length()}${TEMPLATE174}${NESTED174.length()}`;
    return s.length() + PICK174 + NEG174 + DEF174 + BITS174;
}

const int A175 = 3;
const int B175 = A175 * 7 + 2;
const int C175 = (B175 - A175) % 5;
const float F175 = <float>B175 / 2.0;
const decimal D175 = 1.5d * 3;
const string S175 = "prefix" + "x";
const boolean FLAG175 = B175 > 10;
const int[] LIST175 = [A175, B175, C175];
const map<int> MAP175 = {a: A175, b: B175};
const map<map<int>> NESTED175 = {x: MAP175, y: {c: C175}};
const int PICK175 = FLAG175 ? A175 : B175;
const int NEG175 = -A175;
const int? MAYBE175 = ();
const int DEF175 = MAYBE175 ?: 0;
const string TEMPLATE175 = string `${A175}-${S175}`;
const int SHIFTED175 = A175 << 2;
const int BITS175 = SHIFTED175 | (B175 & 7) ^ 1;

function run175() returns int {
    string s = string `${F175}${D175}${S175}${LIST175.length()}${MAP175.length()}${TEMPLATE175}${NESTED175.length()}`;
    return s.length() + PICK175 + NEG175 + DEF175 + BITS175;
}

const int A176 = 3;
const int B176 = A176 * 7 + 2;
const int C176 = (B176 - A176) % 5;
const float F176 = <float>B176 / 2.0;
const decimal D176 = 1.5d * 3;
const string S176 = "prefix" + "x";
const boolean FLAG176 = B176 > 10;
const int[] LIST176 = [A176, B176, C176];
const map<int> MAP176 = {a: A176, b: B176};
const map<map<int>> NESTED176 = {x: MAP176, y: {c: C176}};
const int PICK176 = FLAG176 ? A176 : B176;
const int NEG176 = -A176;
const int? MAYBE176 = ();
const int DEF176 = MAYBE176 ?: 0;
const string TEMPLATE176 = string `${A176}-${S176}`;
const int SHIFTED176 = A176 << 2;
const int BITS176 = SHIFTED176 | (B176 & 7) ^ 1;

function run176() returns int {
    string s = string `${F176}${D176}${S176}${LIST176.length()}${MAP176.length()}${TEMPLATE176}${NESTED176.length()}`;
    return s.length() + PICK176 + NEG176 + DEF176 + BITS176;
}

const int A177 = 3;
const int B177 = A177 * 7 + 2;
const int C177 = (B177 - A177) % 5;
const float F177 = <float>B177 / 2.0;
const decimal D177 = 1.5d * 3;
const string S177 = "prefix" + "x";
const boolean FLAG177 = B177 > 10;
const int[] LIST177 = [A177, B177, C177];
const map<int> MAP177 = {a: A177, b: B177};
const map<map<int>> NESTED177 = {x: MAP177, y: {c: C177}};
const int PICK177 = FLAG177 ? A177 : B177;
const int NEG177 = -A177;
const int? MAYBE177 = ();
const int DEF177 = MAYBE177 ?: 0;
const string TEMPLATE177 = string `${A177}-${S177}`;
const int SHIFTED177 = A177 << 2;
const int BITS177 = SHIFTED177 | (B177 & 7) ^ 1;

function run177() returns int {
    string s = string `${F177}${D177}${S177}${LIST177.length()}${MAP177.length()}${TEMPLATE177}${NESTED177.length()}`;
    return s.length() + PICK177 + NEG177 + DEF177 + BITS177;
}

const int A178 = 3;
const int B178 = A178 * 7 + 2;
const int C178 = (B178 - A178) % 5;
const float F178 = <float>B178 / 2.0;
const decimal D178 = 1.5d * 3;
const string S178 = "prefix" + "x";
const boolean FLAG178 = B178 > 10;
const int[] LIST178 = [A178, B178, C178];
const map<int> MAP178 = {a: A178, b: B178};
const map<map<int>> NESTED178 = {x: MAP178, y: {c: C178}};
const int PICK178 = FLAG178 ? A178 : B178;
const int NEG178 = -A178;
const int? MAYBE178 = ();
const int DEF178 = MAYBE178 ?: 0;
const string TEMPLATE178 = string `${A178}-${S178}`;
const int SHIFTED178 = A178 << 2;
const int BITS178 = SHIFTED178 | (B178 & 7) ^ 1;

function run178() returns int {
    string s = string `${F178}${D178}${S178}${LIST178.length()}${MAP178.length()}${TEMPLATE178}${NESTED178.length()}`;
    return s.length() + PICK178 + NEG178 + DEF178 + BITS178;
}

const int A179 = 3;
const int B179 = A179 * 7 + 2;
const int C179 = (B179 - A179) % 5;
const float F179 = <float>B179 / 2.0;
const decimal D179 = 1.5d * 3;
const string S179 = "prefix" + "x";
const boolean FLAG179 = B179 > 10;
const int[] LIST179 = [A179, B179, C179];
const map<int> MAP179 = {a: A179, b: B179};
const map<map<int>> NESTED179 = {x: MAP179, y: {c: C179}};
const int PICK179 = FLAG179 ? A179 : B179;
const int NEG179 = -A179;
const int? MAYBE179 = ();
const int DEF179 = MAYBE179 ?: 0;
const string TEMPLATE179 = string `${A179}-${S179}`;
const int SHIFTED179 = A179 << 2;
const int BITS179 = SHIFTED179 | (B179 & 7) ^ 1;

function run179() returns int {
    string s = string `${F179}${D179}${S179}${LIST179.length()}${MAP179.length()}${TEMPLATE179}${NESTED179.length()}`;
    return s.length() + PICK179 + NEG179 + DEF179 + BITS179;
}

const int A180 = 3;
const int B180 = A180 * 7 + 2;
const int C180 = (B180 - A180) % 5;
const float F180 = <float>B180 / 2.0;
const decimal D180 = 1.5d * 3;
const string S180 = "prefix" + "x";
const boolean FLAG180 = B180 > 10;
const int[] LIST180 = [A180, B180, C180];
const map<int> MAP180 = {a: A180, b: B180};
const map<map<int>> NESTED180 = {x: MAP180, y: {c: C180}};
const int PICK180 = FLAG180 ? A180 : B180;
const int NEG180 = -A180;
const int? MAYBE180 = ();
const int DEF180 = MAYBE180 ?: 0;
const string TEMPLATE180 = string `${A180}-${S180}`;
const int SHIFTED180 = A180 << 2;
const int BITS180 = SHIFTED180 | (B180 & 7) ^ 1;

function run180() returns int {
    string s = string `${F180}${D180}${S180}${LIST180.length()}${MAP180.length()}${TEMPLATE180}${NESTED180.length()}`;
    return s.length() + PICK180 + NEG180 + DEF180 + BITS180;
}

const int A181 = 3;
const int B181 = A181 * 7 + 2;
const int C181 = (B181 - A181) % 5;
const float F181 = <float>B181 / 2.0;
const decimal D181 = 1.5d * 3;
const string S181 = "prefix" + "x";
const boolean FLAG181 = B181 > 10;
const int[] LIST181 = [A181, B181, C181];
const map<int> MAP181 = {a: A181, b: B181};
const map<map<int>> NESTED181 = {x: MAP181, y: {c: C181}};
const int PICK181 = FLAG181 ? A181 : B181;
const int NEG181 = -A181;
const int? MAYBE181 = ();
const int DEF181 = MAYBE181 ?: 0;
const string TEMPLATE181 = string `${A181}-${S181}`;
const int SHIFTED181 = A181 << 2;
const int BITS181 = SHIFTED181 | (B181 & 7) ^ 1;

function run181() returns int {
    string s = string `${F181}${D181}${S181}${LIST181.length()}${MAP181.length()}${TEMPLATE181}${NESTED181.length()}`;
    return s.length() + PICK181 + NEG181 + DEF181 + BITS181;
}

const int A182 = 3;
const int B182 = A182 * 7 + 2;
const int C182 = (B182 - A182) % 5;
const float F182 = <float>B182 / 2.0;
const decimal D182 = 1.5d * 3;
const string S182 = "prefix" + "x";
const boolean FLAG182 = B182 > 10;
const int[] LIST182 = [A182, B182, C182];
const map<int> MAP182 = {a: A182, b: B182};
const map<map<int>> NESTED182 = {x: MAP182, y: {c: C182}};
const int PICK182 = FLAG182 ? A182 : B182;
const int NEG182 = -A182;
const int? MAYBE182 = ();
const int DEF182 = MAYBE182 ?: 0;
const string TEMPLATE182 = string `${A182}-${S182}`;
const int SHIFTED182 = A182 << 2;
const int BITS182 = SHIFTED182 | (B182 & 7) ^ 1;

function run182() returns int {
    string s = string `${F182}${D182}${S182}${LIST182.length()}${MAP182.length()}${TEMPLATE182}${NESTED182.length()}`;
    return s.length() + PICK182 + NEG182 + DEF182 + BITS182;
}

const int A183 = 3;
const int B183 = A183 * 7 + 2;
const int C183 = (B183 - A183) % 5;
const float F183 = <float>B183 / 2.0;
const decimal D183 = 1.5d * 3;
const string S183 = "prefix" + "x";
const boolean FLAG183 = B183 > 10;
const int[] LIST183 = [A183, B183, C183];
const map<int> MAP183 = {a: A183, b: B183};
const map<map<int>> NESTED183 = {x: MAP183, y: {c: C183}};
const int PICK183 = FLAG183 ? A183 : B183;
const int NEG183 = -A183;
const int? MAYBE183 = ();
const int DEF183 = MAYBE183 ?: 0;
const string TEMPLATE183 = string `${A183}-${S183}`;
const int SHIFTED183 = A183 << 2;
const int BITS183 = SHIFTED183 | (B183 & 7) ^ 1;

function run183() returns int {
    string s = string `${F183}${D183}${S183}${LIST183.length()}${MAP183.length()}${TEMPLATE183}${NESTED183.length()}`;
    return s.length() + PICK183 + NEG183 + DEF183 + BITS183;
}

const int A184 = 3;
const int B184 = A184 * 7 + 2;
const int C184 = (B184 - A184) % 5;
const float F184 = <float>B184 / 2.0;
const decimal D184 = 1.5d * 3;
const string S184 = "prefix" + "x";
const boolean FLAG184 = B184 > 10;
const int[] LIST184 = [A184, B184, C184];
const map<int> MAP184 = {a: A184, b: B184};
const map<map<int>> NESTED184 = {x: MAP184, y: {c: C184}};
const int PICK184 = FLAG184 ? A184 : B184;
const int NEG184 = -A184;
const int? MAYBE184 = ();
const int DEF184 = MAYBE184 ?: 0;
const string TEMPLATE184 = string `${A184}-${S184}`;
const int SHIFTED184 = A184 << 2;
const int BITS184 = SHIFTED184 | (B184 & 7) ^ 1;

function run184() returns int {
    string s = string `${F184}${D184}${S184}${LIST184.length()}${MAP184.length()}${TEMPLATE184}${NESTED184.length()}`;
    return s.length() + PICK184 + NEG184 + DEF184 + BITS184;
}

const int A185 = 3;
const int B185 = A185 * 7 + 2;
const int C185 = (B185 - A185) % 5;
const float F185 = <float>B185 / 2.0;
const decimal D185 = 1.5d * 3;
const string S185 = "prefix" + "x";
const boolean FLAG185 = B185 > 10;
const int[] LIST185 = [A185, B185, C185];
const map<int> MAP185 = {a: A185, b: B185};
const map<map<int>> NESTED185 = {x: MAP185, y: {c: C185}};
const int PICK185 = FLAG185 ? A185 : B185;
const int NEG185 = -A185;
const int? MAYBE185 = ();
const int DEF185 = MAYBE185 ?: 0;
const string TEMPLATE185 = string `${A185}-${S185}`;
const int SHIFTED185 = A185 << 2;
const int BITS185 = SHIFTED185 | (B185 & 7) ^ 1;

function run185() returns int {
    string s = string `${F185}${D185}${S185}${LIST185.length()}${MAP185.length()}${TEMPLATE185}${NESTED185.length()}`;
    return s.length() + PICK185 + NEG185 + DEF185 + BITS185;
}

const int A186 = 3;
const int B186 = A186 * 7 + 2;
const int C186 = (B186 - A186) % 5;
const float F186 = <float>B186 / 2.0;
const decimal D186 = 1.5d * 3;
const string S186 = "prefix" + "x";
const boolean FLAG186 = B186 > 10;
const int[] LIST186 = [A186, B186, C186];
const map<int> MAP186 = {a: A186, b: B186};
const map<map<int>> NESTED186 = {x: MAP186, y: {c: C186}};
const int PICK186 = FLAG186 ? A186 : B186;
const int NEG186 = -A186;
const int? MAYBE186 = ();
const int DEF186 = MAYBE186 ?: 0;
const string TEMPLATE186 = string `${A186}-${S186}`;
const int SHIFTED186 = A186 << 2;
const int BITS186 = SHIFTED186 | (B186 & 7) ^ 1;

function run186() returns int {
    string s = string `${F186}${D186}${S186}${LIST186.length()}${MAP186.length()}${TEMPLATE186}${NESTED186.length()}`;
    return s.length() + PICK186 + NEG186 + DEF186 + BITS186;
}

const int A187 = 3;
const int B187 = A187 * 7 + 2;
const int C187 = (B187 - A187) % 5;
const float F187 = <float>B187 / 2.0;
const decimal D187 = 1.5d * 3;
const string S187 = "prefix" + "x";
const boolean FLAG187 = B187 > 10;
const int[] LIST187 = [A187, B187, C187];
const map<int> MAP187 = {a: A187, b: B187};
const map<map<int>> NESTED187 = {x: MAP187, y: {c: C187}};
const int PICK187 = FLAG187 ? A187 : B187;
const int NEG187 = -A187;
const int? MAYBE187 = ();
const int DEF187 = MAYBE187 ?: 0;
const string TEMPLATE187 = string `${A187}-${S187}`;
const int SHIFTED187 = A187 << 2;
const int BITS187 = SHIFTED187 | (B187 & 7) ^ 1;

function run187() returns int {
    string s = string `${F187}${D187}${S187}${LIST187.length()}${MAP187.length()}${TEMPLATE187}${NESTED187.length()}`;
    return s.length() + PICK187 + NEG187 + DEF187 + BITS187;
}

const int A188 = 3;
const int B188 = A188 * 7 + 2;
const int C188 = (B188 - A188) % 5;
const float F188 = <float>B188 / 2.0;
const decimal D188 = 1.5d * 3;
const string S188 = "prefix" + "x";
const boolean FLAG188 = B188 > 10;
const int[] LIST188 = [A188, B188, C188];
const map<int> MAP188 = {a: A188, b: B188};
const map<map<int>> NESTED188 = {x: MAP188, y: {c: C188}};
const int PICK188 = FLAG188 ? A188 : B188;
const int NEG188 = -A188;
const int? MAYBE188 = ();
const int DEF188 = MAYBE188 ?: 0;
const string TEMPLATE188 = string `${A188}-${S188}`;
const int SHIFTED188 = A188 << 2;
const int BITS188 = SHIFTED188 | (B188 & 7) ^ 1;

function run188() returns int {
    string s = string `${F188}${D188}${S188}${LIST188.length()}${MAP188.length()}${TEMPLATE188}${NESTED188.length()}`;
    return s.length() + PICK188 + NEG188 + DEF188 + BITS188;
}

const int A189 = 3;
const int B189 = A189 * 7 + 2;
const int C189 = (B189 - A189) % 5;
const float F189 = <float>B189 / 2.0;
const decimal D189 = 1.5d * 3;
const string S189 = "prefix" + "x";
const boolean FLAG189 = B189 > 10;
const int[] LIST189 = [A189, B189, C189];
const map<int> MAP189 = {a: A189, b: B189};
const map<map<int>> NESTED189 = {x: MAP189, y: {c: C189}};
const int PICK189 = FLAG189 ? A189 : B189;
const int NEG189 = -A189;
const int? MAYBE189 = ();
const int DEF189 = MAYBE189 ?: 0;
const string TEMPLATE189 = string `${A189}-${S189}`;
const int SHIFTED189 = A189 << 2;
const int BITS189 = SHIFTED189 | (B189 & 7) ^ 1;

function run189() returns int {
    string s = string `${F189}${D189}${S189}${LIST189.length()}${MAP189.length()}${TEMPLATE189}${NESTED189.length()}`;
    return s.length() + PICK189 + NEG189 + DEF189 + BITS189;
}

const int A190 = 3;
const int B190 = A190 * 7 + 2;
const int C190 = (B190 - A190) % 5;
const float F190 = <float>B190 / 2.0;
const decimal D190 = 1.5d * 3;
const string S190 = "prefix" + "x";
const boolean FLAG190 = B190 > 10;
const int[] LIST190 = [A190, B190, C190];
const map<int> MAP190 = {a: A190, b: B190};
const map<map<int>> NESTED190 = {x: MAP190, y: {c: C190}};
const int PICK190 = FLAG190 ? A190 : B190;
const int NEG190 = -A190;
const int? MAYBE190 = ();
const int DEF190 = MAYBE190 ?: 0;
const string TEMPLATE190 = string `${A190}-${S190}`;
const int SHIFTED190 = A190 << 2;
const int BITS190 = SHIFTED190 | (B190 & 7) ^ 1;

function run190() returns int {
    string s = string `${F190}${D190}${S190}${LIST190.length()}${MAP190.length()}${TEMPLATE190}${NESTED190.length()}`;
    return s.length() + PICK190 + NEG190 + DEF190 + BITS190;
}

const int A191 = 3;
const int B191 = A191 * 7 + 2;
const int C191 = (B191 - A191) % 5;
const float F191 = <float>B191 / 2.0;
const decimal D191 = 1.5d * 3;
const string S191 = "prefix" + "x";
const boolean FLAG191 = B191 > 10;
const int[] LIST191 = [A191, B191, C191];
const map<int> MAP191 = {a: A191, b: B191};
const map<map<int>> NESTED191 = {x: MAP191, y: {c: C191}};
const int PICK191 = FLAG191 ? A191 : B191;
const int NEG191 = -A191;
const int? MAYBE191 = ();
const int DEF191 = MAYBE191 ?: 0;
const string TEMPLATE191 = string `${A191}-${S191}`;
const int SHIFTED191 = A191 << 2;
const int BITS191 = SHIFTED191 | (B191 & 7) ^ 1;

function run191() returns int {
    string s = string `${F191}${D191}${S191}${LIST191.length()}${MAP191.length()}${TEMPLATE191}${NESTED191.length()}`;
    return s.length() + PICK191 + NEG191 + DEF191 + BITS191;
}

const int A192 = 3;
const int B192 = A192 * 7 + 2;
const int C192 = (B192 - A192) % 5;
const float F192 = <float>B192 / 2.0;
const decimal D192 = 1.5d * 3;
const string S192 = "prefix" + "x";
const boolean FLAG192 = B192 > 10;
const int[] LIST192 = [A192, B192, C192];
const map<int> MAP192 = {a: A192, b: B192};
const map<map<int>> NESTED192 = {x: MAP192, y: {c: C192}};
const int PICK192 = FLAG192 ? A192 : B192;
const int NEG192 = -A192;
const int? MAYBE192 = ();
const int DEF192 = MAYBE192 ?: 0;
const string TEMPLATE192 = string `${A192}-${S192}`;
const int SHIFTED192 = A192 << 2;
const int BITS192 = SHIFTED192 | (B192 & 7) ^ 1;

function run192() returns int {
    string s = string `${F192}${D192}${S192}${LIST192.length()}${MAP192.length()}${TEMPLATE192}${NESTED192.length()}`;
    return s.length() + PICK192 + NEG192 + DEF192 + BITS192;
}

const int A193 = 3;
const int B193 = A193 * 7 + 2;
const int C193 = (B193 - A193) % 5;
const float F193 = <float>B193 / 2.0;
const decimal D193 = 1.5d * 3;
const string S193 = "prefix" + "x";
const boolean FLAG193 = B193 > 10;
const int[] LIST193 = [A193, B193, C193];
const map<int> MAP193 = {a: A193, b: B193};
const map<map<int>> NESTED193 = {x: MAP193, y: {c: C193}};
const int PICK193 = FLAG193 ? A193 : B193;
const int NEG193 = -A193;
const int? MAYBE193 = ();
const int DEF193 = MAYBE193 ?: 0;
const string TEMPLATE193 = string `${A193}-${S193}`;
const int SHIFTED193 = A193 << 2;
const int BITS193 = SHIFTED193 | (B193 & 7) ^ 1;

function run193() returns int {
    string s = string `${F193}${D193}${S193}${LIST193.length()}${MAP193.length()}${TEMPLATE193}${NESTED193.length()}`;
    return s.length() + PICK193 + NEG193 + DEF193 + BITS193;
}

const int A194 = 3;
const int B194 = A194 * 7 + 2;
const int C194 = (B194 - A194) % 5;
const float F194 = <float>B194 / 2.0;
const decimal D194 = 1.5d * 3;
const string S194 = "prefix" + "x";
const boolean FLAG194 = B194 > 10;
const int[] LIST194 = [A194, B194, C194];
const map<int> MAP194 = {a: A194, b: B194};
const map<map<int>> NESTED194 = {x: MAP194, y: {c: C194}};
const int PICK194 = FLAG194 ? A194 : B194;
const int NEG194 = -A194;
const int? MAYBE194 = ();
const int DEF194 = MAYBE194 ?: 0;
const string TEMPLATE194 = string `${A194}-${S194}`;
const int SHIFTED194 = A194 << 2;
const int BITS194 = SHIFTED194 | (B194 & 7) ^ 1;

function run194() returns int {
    string s = string `${F194}${D194}${S194}${LIST194.length()}${MAP194.length()}${TEMPLATE194}${NESTED194.length()}`;
    return s.length() + PICK194 + NEG194 + DEF194 + BITS194;
}

const int A195 = 3;
const int B195 = A195 * 7 + 2;
const int C195 = (B195 - A195) % 5;
const float F195 = <float>B195 / 2.0;
const decimal D195 = 1.5d * 3;
const string S195 = "prefix" + "x";
const boolean FLAG195 = B195 > 10;
const int[] LIST195 = [A195, B195, C195];
const map<int> MAP195 = {a: A195, b: B195};
const map<map<int>> NESTED195 = {x: MAP195, y: {c: C195}};
const int PICK195 = FLAG195 ? A195 : B195;
const int NEG195 = -A195;
const int? MAYBE195 = ();
const int DEF195 = MAYBE195 ?: 0;
const string TEMPLATE195 = string `${A195}-${S195}`;
const int SHIFTED195 = A195 << 2;
const int BITS195 = SHIFTED195 | (B195 & 7) ^ 1;

function run195() returns int {
    string s = string `${F195}${D195}${S195}${LIST195.length()}${MAP195.length()}${TEMPLATE195}${NESTED195.length()}`;
    return s.length() + PICK195 + NEG195 + DEF195 + BITS195;
}

const int A196 = 3;
const int B196 = A196 * 7 + 2;
const int C196 = (B196 - A196) % 5;
const float F196 = <float>B196 / 2.0;
const decimal D196 = 1.5d * 3;
const string S196 = "prefix" + "x";
const boolean FLAG196 = B196 > 10;
const int[] LIST196 = [A196, B196, C196];
const map<int> MAP196 = {a: A196, b: B196};
const map<map<int>> NESTED196 = {x: MAP196, y: {c: C196}};
const int PICK196 = FLAG196 ? A196 : B196;
const int NEG196 = -A196;
const int? MAYBE196 = ();
const int DEF196 = MAYBE196 ?: 0;
const string TEMPLATE196 = string `${A196}-${S196}`;
const int SHIFTED196 = A196 << 2;
const int BITS196 = SHIFTED196 | (B196 & 7) ^ 1;

function run196() returns int {
    string s = string `${F196}${D196}${S196}${LIST196.length()}${MAP196.length()}${TEMPLATE196}${NESTED196.length()}`;
    return s.length() + PICK196 + NEG196 + DEF196 + BITS196;
}

const int A197 = 3;
const int B197 = A197 * 7 + 2;
const int C197 = (B197 - A197) % 5;
const float F197 = <float>B197 / 2.0;
const decimal D197 = 1.5d * 3;
const string S197 = "prefix" + "x";
const boolean FLAG197 = B197 > 10;
const int[] LIST197 = [A197, B197, C197];
const map<int> MAP197 = {a: A197, b: B197};
const map<map<int>> NESTED197 = {x: MAP197, y: {c: C197}};
const int PICK197 = FLAG197 ? A197 : B197;
const int NEG197 = -A197;
const int? MAYBE197 = ();
const int DEF197 = MAYBE197 ?: 0;
const string TEMPLATE197 = string `${A197}-${S197}`;
const int SHIFTED197 = A197 << 2;
const int BITS197 = SHIFTED197 | (B197 & 7) ^ 1;

function run197() returns int {
    string s = string `${F197}${D197}${S197}${LIST197.length()}${MAP197.length()}${TEMPLATE197}${NESTED197.length()}`;
    return s.length() + PICK197 + NEG197 + DEF197 + BITS197;
}

const int A198 = 3;
const int B198 = A198 * 7 + 2;
const int C198 = (B198 - A198) % 5;
const float F198 = <float>B198 / 2.0;
const decimal D198 = 1.5d * 3;
const string S198 = "prefix" + "x";
const boolean FLAG198 = B198 > 10;
const int[] LIST198 = [A198, B198, C198];
const map<int> MAP198 = {a: A198, b: B198};
const map<map<int>> NESTED198 = {x: MAP198, y: {c: C198}};
const int PICK198 = FLAG198 ? A198 : B198;
const int NEG198 = -A198;
const int? MAYBE198 = ();
const int DEF198 = MAYBE198 ?: 0;
const string TEMPLATE198 = string `${A198}-${S198}`;
const int SHIFTED198 = A198 << 2;
const int BITS198 = SHIFTED198 | (B198 & 7) ^ 1;

function run198() returns int {
    string s = string `${F198}${D198}${S198}${LIST198.length()}${MAP198.length()}${TEMPLATE198}${NESTED198.length()}`;
    return s.length() + PICK198 + NEG198 + DEF198 + BITS198;
}

const int A199 = 3;
const int B199 = A199 * 7 + 2;
const int C199 = (B199 - A199) % 5;
const float F199 = <float>B199 / 2.0;
const decimal D199 = 1.5d * 3;
const string S199 = "prefix" + "x";
const boolean FLAG199 = B199 > 10;
const int[] LIST199 = [A199, B199, C199];
const map<int> MAP199 = {a: A199, b: B199};
const map<map<int>> NESTED199 = {x: MAP199, y: {c: C199}};
const int PICK199 = FLAG199 ? A199 : B199;
const int NEG199 = -A199;
const int? MAYBE199 = ();
const int DEF199 = MAYBE199 ?: 0;
const string TEMPLATE199 = string `${A199}-${S199}`;
const int SHIFTED199 = A199 << 2;
const int BITS199 = SHIFTED199 | (B199 & 7) ^ 1;

function run199() returns int {
    string s = string `${F199}${D199}${S199}${LIST199.length()}${MAP199.length()}${TEMPLATE199}${NESTED199.length()}`;
    return s.length() + PICK199 + NEG199 + DEF199 + BITS199;
}

const int A200 = 3;
const int B200 = A200 * 7 + 2;
const int C200 = (B200 - A200) % 5;
const float F200 = <float>B200 / 2.0;
const decimal D200 = 1.5d * 3;
const string S200 = "prefix" + "x";
const boolean FLAG200 = B200 > 10;
const int[] LIST200 = [A200, B200, C200];
const map<int> MAP200 = {a: A200, b: B200};
const map<map<int>> NESTED200 = {x: MAP200, y: {c: C200}};
const int PICK200 = FLAG200 ? A200 : B200;
const int NEG200 = -A200;
const int? MAYBE200 = ();
const int DEF200 = MAYBE200 ?: 0;
const string TEMPLATE200 = string `${A200}-${S200}`;
const int SHIFTED200 = A200 << 2;
const int BITS200 = SHIFTED200 | (B200 & 7) ^ 1;

function run200() returns int {
    string s = string `${F200}${D200}${S200}${LIST200.length()}${MAP200.length()}${TEMPLATE200}${NESTED200.length()}`;
    return s.length() + PICK200 + NEG200 + DEF200 + BITS200;
}

const int A201 = 3;
const int B201 = A201 * 7 + 2;
const int C201 = (B201 - A201) % 5;
const float F201 = <float>B201 / 2.0;
const decimal D201 = 1.5d * 3;
const string S201 = "prefix" + "x";
const boolean FLAG201 = B201 > 10;
const int[] LIST201 = [A201, B201, C201];
const map<int> MAP201 = {a: A201, b: B201};
const map<map<int>> NESTED201 = {x: MAP201, y: {c: C201}};
const int PICK201 = FLAG201 ? A201 : B201;
const int NEG201 = -A201;
const int? MAYBE201 = ();
const int DEF201 = MAYBE201 ?: 0;
const string TEMPLATE201 = string `${A201}-${S201}`;
const int SHIFTED201 = A201 << 2;
const int BITS201 = SHIFTED201 | (B201 & 7) ^ 1;

function run201() returns int {
    string s = string `${F201}${D201}${S201}${LIST201.length()}${MAP201.length()}${TEMPLATE201}${NESTED201.length()}`;
    return s.length() + PICK201 + NEG201 + DEF201 + BITS201;
}

const int A202 = 3;
const int B202 = A202 * 7 + 2;
const int C202 = (B202 - A202) % 5;
const float F202 = <float>B202 / 2.0;
const decimal D202 = 1.5d * 3;
const string S202 = "prefix" + "x";
const boolean FLAG202 = B202 > 10;
const int[] LIST202 = [A202, B202, C202];
const map<int> MAP202 = {a: A202, b: B202};
const map<map<int>> NESTED202 = {x: MAP202, y: {c: C202}};
const int PICK202 = FLAG202 ? A202 : B202;
const int NEG202 = -A202;
const int? MAYBE202 = ();
const int DEF202 = MAYBE202 ?: 0;
const string TEMPLATE202 = string `${A202}-${S202}`;
const int SHIFTED202 = A202 << 2;
const int BITS202 = SHIFTED202 | (B202 & 7) ^ 1;

function run202() returns int {
    string s = string `${F202}${D202}${S202}${LIST202.length()}${MAP202.length()}${TEMPLATE202}${NESTED202.length()}`;
    return s.length() + PICK202 + NEG202 + DEF202 + BITS202;
}

const int A203 = 3;
const int B203 = A203 * 7 + 2;
const int C203 = (B203 - A203) % 5;
const float F203 = <float>B203 / 2.0;
const decimal D203 = 1.5d * 3;
const string S203 = "prefix" + "x";
const boolean FLAG203 = B203 > 10;
const int[] LIST203 = [A203, B203, C203];
const map<int> MAP203 = {a: A203, b: B203};
const map<map<int>> NESTED203 = {x: MAP203, y: {c: C203}};
const int PICK203 = FLAG203 ? A203 : B203;
const int NEG203 = -A203;
const int? MAYBE203 = ();
const int DEF203 = MAYBE203 ?: 0;
const string TEMPLATE203 = string `${A203}-${S203}`;
const int SHIFTED203 = A203 << 2;
const int BITS203 = SHIFTED203 | (B203 & 7) ^ 1;

function run203() returns int {
    string s = string `${F203}${D203}${S203}${LIST203.length()}${MAP203.length()}${TEMPLATE203}${NESTED203.length()}`;
    return s.length() + PICK203 + NEG203 + DEF203 + BITS203;
}

const int A204 = 3;
const int B204 = A204 * 7 + 2;
const int C204 = (B204 - A204) % 5;
const float F204 = <float>B204 / 2.0;
const decimal D204 = 1.5d * 3;
const string S204 = "prefix" + "x";
const boolean FLAG204 = B204 > 10;
const int[] LIST204 = [A204, B204, C204];
const map<int> MAP204 = {a: A204, b: B204};
const map<map<int>> NESTED204 = {x: MAP204, y: {c: C204}};
const int PICK204 = FLAG204 ? A204 : B204;
const int NEG204 = -A204;
const int? MAYBE204 = ();
const int DEF204 = MAYBE204 ?: 0;
const string TEMPLATE204 = string `${A204}-${S204}`;
const int SHIFTED204 = A204 << 2;
const int BITS204 = SHIFTED204 | (B204 & 7) ^ 1;

function run204() returns int {
    string s = string `${F204}${D204}${S204}${LIST204.length()}${MAP204.length()}${TEMPLATE204}${NESTED204.length()}`;
    return s.length() + PICK204 + NEG204 + DEF204 + BITS204;
}

const int A205 = 3;
const int B205 = A205 * 7 + 2;
const int C205 = (B205 - A205) % 5;
const float F205 = <float>B205 / 2.0;
const decimal D205 = 1.5d * 3;
const string S205 = "prefix" + "x";
const boolean FLAG205 = B205 > 10;
const int[] LIST205 = [A205, B205, C205];
const map<int> MAP205 = {a: A205, b: B205};
const map<map<int>> NESTED205 = {x: MAP205, y: {c: C205}};
const int PICK205 = FLAG205 ? A205 : B205;
const int NEG205 = -A205;
const int? MAYBE205 = ();
const int DEF205 = MAYBE205 ?: 0;
const string TEMPLATE205 = string `${A205}-${S205}`;
const int SHIFTED205 = A205 << 2;
const int BITS205 = SHIFTED205 | (B205 & 7) ^ 1;

function run205() returns int {
    string s = string `${F205}${D205}${S205}${LIST205.length()}${MAP205.length()}${TEMPLATE205}${NESTED205.length()}`;
    return s.length() + PICK205 + NEG205 + DEF205 + BITS205;
}

const int A206 = 3;
const int B206 = A206 * 7 + 2;
const int C206 = (B206 - A206) % 5;
const float F206 = <float>B206 / 2.0;
const decimal D206 = 1.5d * 3;
const string S206 = "prefix" + "x";
const boolean FLAG206 = B206 > 10;
const int[] LIST206 = [A206, B206, C206];
const map<int> MAP206 = {a: A206, b: B206};
const map<map<int>> NESTED206 = {x: MAP206, y: {c: C206}};
const int PICK206 = FLAG206 ? A206 : B206;
const int NEG206 = -A206;
const int? MAYBE206 = ();
const int DEF206 = MAYBE206 ?: 0;
const string TEMPLATE206 = string `${A206}-${S206}`;
const int SHIFTED206 = A206 << 2;
const int BITS206 = SHIFTED206 | (B206 & 7) ^ 1;

function run206() returns int {
    string s = string `${F206}${D206}${S206}${LIST206.length()}${MAP206.length()}${TEMPLATE206}${NESTED206.length()}`;
    return s.length() + PICK206 + NEG206 + DEF206 + BITS206;
}

const int A207 = 3;
const int B207 = A207 * 7 + 2;
const int C207 = (B207 - A207) % 5;
const float F207 = <float>B207 / 2.0;
const decimal D207 = 1.5d * 3;
const string S207 = "prefix" + "x";
const boolean FLAG207 = B207 > 10;
const int[] LIST207 = [A207, B207, C207];
const map<int> MAP207 = {a: A207, b: B207};
const map<map<int>> NESTED207 = {x: MAP207, y: {c: C207}};
const int PICK207 = FLAG207 ? A207 : B207;
const int NEG207 = -A207;
const int? MAYBE207 = ();
const int DEF207 = MAYBE207 ?: 0;
const string TEMPLATE207 = string `${A207}-${S207}`;
const int SHIFTED207 = A207 << 2;
const int BITS207 = SHIFTED207 | (B207 & 7) ^ 1;

function run207() returns int {
    string s = string `${F207}${D207}${S207}${LIST207.length()}${MAP207.length()}${TEMPLATE207}${NESTED207.length()}`;
    return s.length() + PICK207 + NEG207 + DEF207 + BITS207;
}

const int A208 = 3;
const int B208 = A208 * 7 + 2;
const int C208 = (B208 - A208) % 5;
const float F208 = <float>B208 / 2.0;
const decimal D208 = 1.5d * 3;
const string S208 = "prefix" + "x";
const boolean FLAG208 = B208 > 10;
const int[] LIST208 = [A208, B208, C208];
const map<int> MAP208 = {a: A208, b: B208};
const map<map<int>> NESTED208 = {x: MAP208, y: {c: C208}};
const int PICK208 = FLAG208 ? A208 : B208;
const int NEG208 = -A208;
const int? MAYBE208 = ();
const int DEF208 = MAYBE208 ?: 0;
const string TEMPLATE208 = string `${A208}-${S208}`;
const int SHIFTED208 = A208 << 2;
const int BITS208 = SHIFTED208 | (B208 & 7) ^ 1;

function run208() returns int {
    string s = string `${F208}${D208}${S208}${LIST208.length()}${MAP208.length()}${TEMPLATE208}${NESTED208.length()}`;
    return s.length() + PICK208 + NEG208 + DEF208 + BITS208;
}

const int A209 = 3;
const int B209 = A209 * 7 + 2;
const int C209 = (B209 - A209) % 5;
const float F209 = <float>B209 / 2.0;
const decimal D209 = 1.5d * 3;
const string S209 = "prefix" + "x";
const boolean FLAG209 = B209 > 10;
const int[] LIST209 = [A209, B209, C209];
const map<int> MAP209 = {a: A209, b: B209};
const map<map<int>> NESTED209 = {x: MAP209, y: {c: C209}};
const int PICK209 = FLAG209 ? A209 : B209;
const int NEG209 = -A209;
const int? MAYBE209 = ();
const int DEF209 = MAYBE209 ?: 0;
const string TEMPLATE209 = string `${A209}-${S209}`;
const int SHIFTED209 = A209 << 2;
const int BITS209 = SHIFTED209 | (B209 & 7) ^ 1;

function run209() returns int {
    string s = string `${F209}${D209}${S209}${LIST209.length()}${MAP209.length()}${TEMPLATE209}${NESTED209.length()}`;
    return s.length() + PICK209 + NEG209 + DEF209 + BITS209;
}

const int A210 = 3;
const int B210 = A210 * 7 + 2;
const int C210 = (B210 - A210) % 5;
const float F210 = <float>B210 / 2.0;
const decimal D210 = 1.5d * 3;
const string S210 = "prefix" + "x";
const boolean FLAG210 = B210 > 10;
const int[] LIST210 = [A210, B210, C210];
const map<int> MAP210 = {a: A210, b: B210};
const map<map<int>> NESTED210 = {x: MAP210, y: {c: C210}};
const int PICK210 = FLAG210 ? A210 : B210;
const int NEG210 = -A210;
const int? MAYBE210 = ();
const int DEF210 = MAYBE210 ?: 0;
const string TEMPLATE210 = string `${A210}-${S210}`;
const int SHIFTED210 = A210 << 2;
const int BITS210 = SHIFTED210 | (B210 & 7) ^ 1;

function run210() returns int {
    string s = string `${F210}${D210}${S210}${LIST210.length()}${MAP210.length()}${TEMPLATE210}${NESTED210.length()}`;
    return s.length() + PICK210 + NEG210 + DEF210 + BITS210;
}

const int A211 = 3;
const int B211 = A211 * 7 + 2;
const int C211 = (B211 - A211) % 5;
const float F211 = <float>B211 / 2.0;
const decimal D211 = 1.5d * 3;
const string S211 = "prefix" + "x";
const boolean FLAG211 = B211 > 10;
const int[] LIST211 = [A211, B211, C211];
const map<int> MAP211 = {a: A211, b: B211};
const map<map<int>> NESTED211 = {x: MAP211, y: {c: C211}};
const int PICK211 = FLAG211 ? A211 : B211;
const int NEG211 = -A211;
const int? MAYBE211 = ();
const int DEF211 = MAYBE211 ?: 0;
const string TEMPLATE211 = string `${A211}-${S211}`;
const int SHIFTED211 = A211 << 2;
const int BITS211 = SHIFTED211 | (B211 & 7) ^ 1;

function run211() returns int {
    string s = string `${F211}${D211}${S211}${LIST211.length()}${MAP211.length()}${TEMPLATE211}${NESTED211.length()}`;
    return s.length() + PICK211 + NEG211 + DEF211 + BITS211;
}

const int A212 = 3;
const int B212 = A212 * 7 + 2;
const int C212 = (B212 - A212) % 5;
const float F212 = <float>B212 / 2.0;
const decimal D212 = 1.5d * 3;
const string S212 = "prefix" + "x";
const boolean FLAG212 = B212 > 10;
const int[] LIST212 = [A212, B212, C212];
const map<int> MAP212 = {a: A212, b: B212};
const map<map<int>> NESTED212 = {x: MAP212, y: {c: C212}};
const int PICK212 = FLAG212 ? A212 : B212;
const int NEG212 = -A212;
const int? MAYBE212 = ();
const int DEF212 = MAYBE212 ?: 0;
const string TEMPLATE212 = string `${A212}-${S212}`;
const int SHIFTED212 = A212 << 2;
const int BITS212 = SHIFTED212 | (B212 & 7) ^ 1;

function run212() returns int {
    string s = string `${F212}${D212}${S212}${LIST212.length()}${MAP212.length()}${TEMPLATE212}${NESTED212.length()}`;
    return s.length() + PICK212 + NEG212 + DEF212 + BITS212;
}

const int A213 = 3;
const int B213 = A213 * 7 + 2;
const int C213 = (B213 - A213) % 5;
const float F213 = <float>B213 / 2.0;
const decimal D213 = 1.5d * 3;
const string S213 = "prefix" + "x";
const boolean FLAG213 = B213 > 10;
const int[] LIST213 = [A213, B213, C213];
const map<int> MAP213 = {a: A213, b: B213};
const map<map<int>> NESTED213 = {x: MAP213, y: {c: C213}};
const int PICK213 = FLAG213 ? A213 : B213;
const int NEG213 = -A213;
const int? MAYBE213 = ();
const int DEF213 = MAYBE213 ?: 0;
const string TEMPLATE213 = string `${A213}-${S213}`;
const int SHIFTED213 = A213 << 2;
const int BITS213 = SHIFTED213 | (B213 & 7) ^ 1;

function run213() returns int {
    string s = string `${F213}${D213}${S213}${LIST213.length()}${MAP213.length()}${TEMPLATE213}${NESTED213.length()}`;
    return s.length() + PICK213 + NEG213 + DEF213 + BITS213;
}

const int A214 = 3;
const int B214 = A214 * 7 + 2;
const int C214 = (B214 - A214) % 5;
const float F214 = <float>B214 / 2.0;
const decimal D214 = 1.5d * 3;
const string S214 = "prefix" + "x";
const boolean FLAG214 = B214 > 10;
const int[] LIST214 = [A214, B214, C214];
const map<int> MAP214 = {a: A214, b: B214};
const map<map<int>> NESTED214 = {x: MAP214, y: {c: C214}};
const int PICK214 = FLAG214 ? A214 : B214;
const int NEG214 = -A214;
const int? MAYBE214 = ();
const int DEF214 = MAYBE214 ?: 0;
const string TEMPLATE214 = string `${A214}-${S214}`;
const int SHIFTED214 = A214 << 2;
const int BITS214 = SHIFTED214 | (B214 & 7) ^ 1;

function run214() returns int {
    string s = string `${F214}${D214}${S214}${LIST214.length()}${MAP214.length()}${TEMPLATE214}${NESTED214.length()}`;
    return s.length() + PICK214 + NEG214 + DEF214 + BITS214;
}

const int A215 = 3;
const int B215 = A215 * 7 + 2;
const int C215 = (B215 - A215) % 5;
const float F215 = <float>B215 / 2.0;
const decimal D215 = 1.5d * 3;
const string S215 = "prefix" + "x";
const boolean FLAG215 = B215 > 10;
const int[] LIST215 = [A215, B215, C215];
const map<int> MAP215 = {a: A215, b: B215};
const map<map<int>> NESTED215 = {x: MAP215, y: {c: C215}};
const int PICK215 = FLAG215 ? A215 : B215;
const int NEG215 = -A215;
const int? MAYBE215 = ();
const int DEF215 = MAYBE215 ?: 0;
const string TEMPLATE215 = string `${A215}-${S215}`;
const int SHIFTED215 = A215 << 2;
const int BITS215 = SHIFTED215 | (B215 & 7) ^ 1;

function run215() returns int {
    string s = string `${F215}${D215}${S215}${LIST215.length()}${MAP215.length()}${TEMPLATE215}${NESTED215.length()}`;
    return s.length() + PICK215 + NEG215 + DEF215 + BITS215;
}

const int A216 = 3;
const int B216 = A216 * 7 + 2;
const int C216 = (B216 - A216) % 5;
const float F216 = <float>B216 / 2.0;
const decimal D216 = 1.5d * 3;
const string S216 = "prefix" + "x";
const boolean FLAG216 = B216 > 10;
const int[] LIST216 = [A216, B216, C216];
const map<int> MAP216 = {a: A216, b: B216};
const map<map<int>> NESTED216 = {x: MAP216, y: {c: C216}};
const int PICK216 = FLAG216 ? A216 : B216;
const int NEG216 = -A216;
const int? MAYBE216 = ();
const int DEF216 = MAYBE216 ?: 0;
const string TEMPLATE216 = string `${A216}-${S216}`;
const int SHIFTED216 = A216 << 2;
const int BITS216 = SHIFTED216 | (B216 & 7) ^ 1;

function run216() returns int {
    string s = string `${F216}${D216}${S216}${LIST216.length()}${MAP216.length()}${TEMPLATE216}${NESTED216.length()}`;
    return s.length() + PICK216 + NEG216 + DEF216 + BITS216;
}

const int A217 = 3;
const int B217 = A217 * 7 + 2;
const int C217 = (B217 - A217) % 5;
const float F217 = <float>B217 / 2.0;
const decimal D217 = 1.5d * 3;
const string S217 = "prefix" + "x";
const boolean FLAG217 = B217 > 10;
const int[] LIST217 = [A217, B217, C217];
const map<int> MAP217 = {a: A217, b: B217};
const map<map<int>> NESTED217 = {x: MAP217, y: {c: C217}};
const int PICK217 = FLAG217 ? A217 : B217;
const int NEG217 = -A217;
const int? MAYBE217 = ();
const int DEF217 = MAYBE217 ?: 0;
const string TEMPLATE217 = string `${A217}-${S217}`;
const int SHIFTED217 = A217 << 2;
const int BITS217 = SHIFTED217 | (B217 & 7) ^ 1;

function run217() returns int {
    string s = string `${F217}${D217}${S217}${LIST217.length()}${MAP217.length()}${TEMPLATE217}${NESTED217.length()}`;
    return s.length() + PICK217 + NEG217 + DEF217 + BITS217;
}

const int A218 = 3;
const int B218 = A218 * 7 + 2;
const int C218 = (B218 - A218) % 5;
const float F218 = <float>B218 / 2.0;
const decimal D218 = 1.5d * 3;
const string S218 = "prefix" + "x";
const boolean FLAG218 = B218 > 10;
const int[] LIST218 = [A218, B218, C218];
const map<int> MAP218 = {a: A218, b: B218};
const map<map<int>> NESTED218 = {x: MAP218, y: {c: C218}};
const int PICK218 = FLAG218 ? A218 : B218;
const int NEG218 = -A218;
const int? MAYBE218 = ();
const int DEF218 = MAYBE218 ?: 0;
const string TEMPLATE218 = string `${A218}-${S218}`;
const int SHIFTED218 = A218 << 2;
const int BITS218 = SHIFTED218 | (B218 & 7) ^ 1;

function run218() returns int {
    string s = string `${F218}${D218}${S218}${LIST218.length()}${MAP218.length()}${TEMPLATE218}${NESTED218.length()}`;
    return s.length() + PICK218 + NEG218 + DEF218 + BITS218;
}

const int A219 = 3;
const int B219 = A219 * 7 + 2;
const int C219 = (B219 - A219) % 5;
const float F219 = <float>B219 / 2.0;
const decimal D219 = 1.5d * 3;
const string S219 = "prefix" + "x";
const boolean FLAG219 = B219 > 10;
const int[] LIST219 = [A219, B219, C219];
const map<int> MAP219 = {a: A219, b: B219};
const map<map<int>> NESTED219 = {x: MAP219, y: {c: C219}};
const int PICK219 = FLAG219 ? A219 : B219;
const int NEG219 = -A219;
const int? MAYBE219 = ();
const int DEF219 = MAYBE219 ?: 0;
const string TEMPLATE219 = string `${A219}-${S219}`;
const int SHIFTED219 = A219 << 2;
const int BITS219 = SHIFTED219 | (B219 & 7) ^ 1;

function run219() returns int {
    string s = string `${F219}${D219}${S219}${LIST219.length()}${MAP219.length()}${TEMPLATE219}${NESTED219.length()}`;
    return s.length() + PICK219 + NEG219 + DEF219 + BITS219;
}

const int A220 = 3;
const int B220 = A220 * 7 + 2;
const int C220 = (B220 - A220) % 5;
const float F220 = <float>B220 / 2.0;
const decimal D220 = 1.5d * 3;
const string S220 = "prefix" + "x";
const boolean FLAG220 = B220 > 10;
const int[] LIST220 = [A220, B220, C220];
const map<int> MAP220 = {a: A220, b: B220};
const map<map<int>> NESTED220 = {x: MAP220, y: {c: C220}};
const int PICK220 = FLAG220 ? A220 : B220;
const int NEG220 = -A220;
const int? MAYBE220 = ();
const int DEF220 = MAYBE220 ?: 0;
const string TEMPLATE220 = string `${A220}-${S220}`;
const int SHIFTED220 = A220 << 2;
const int BITS220 = SHIFTED220 | (B220 & 7) ^ 1;

function run220() returns int {
    string s = string `${F220}${D220}${S220}${LIST220.length()}${MAP220.length()}${TEMPLATE220}${NESTED220.length()}`;
    return s.length() + PICK220 + NEG220 + DEF220 + BITS220;
}

const int A221 = 3;
const int B221 = A221 * 7 + 2;
const int C221 = (B221 - A221) % 5;
const float F221 = <float>B221 / 2.0;
const decimal D221 = 1.5d * 3;
const string S221 = "prefix" + "x";
const boolean FLAG221 = B221 > 10;
const int[] LIST221 = [A221, B221, C221];
const map<int> MAP221 = {a: A221, b: B221};
const map<map<int>> NESTED221 = {x: MAP221, y: {c: C221}};
const int PICK221 = FLAG221 ? A221 : B221;
const int NEG221 = -A221;
const int? MAYBE221 = ();
const int DEF221 = MAYBE221 ?: 0;
const string TEMPLATE221 = string `${A221}-${S221}`;
const int SHIFTED221 = A221 << 2;
const int BITS221 = SHIFTED221 | (B221 & 7) ^ 1;

function run221() returns int {
    string s = string `${F221}${D221}${S221}${LIST221.length()}${MAP221.length()}${TEMPLATE221}${NESTED221.length()}`;
    return s.length() + PICK221 + NEG221 + DEF221 + BITS221;
}

const int A222 = 3;
const int B222 = A222 * 7 + 2;
const int C222 = (B222 - A222) % 5;
const float F222 = <float>B222 / 2.0;
const decimal D222 = 1.5d * 3;
const string S222 = "prefix" + "x";
const boolean FLAG222 = B222 > 10;
const int[] LIST222 = [A222, B222, C222];
const map<int> MAP222 = {a: A222, b: B222};
const map<map<int>> NESTED222 = {x: MAP222, y: {c: C222}};
const int PICK222 = FLAG222 ? A222 : B222;
const int NEG222 = -A222;
const int? MAYBE222 = ();
const int DEF222 = MAYBE222 ?: 0;
const string TEMPLATE222 = string `${A222}-${S222}`;
const int SHIFTED222 = A222 << 2;
const int BITS222 = SHIFTED222 | (B222 & 7) ^ 1;

function run222() returns int {
    string s = string `${F222}${D222}${S222}${LIST222.length()}${MAP222.length()}${TEMPLATE222}${NESTED222.length()}`;
    return s.length() + PICK222 + NEG222 + DEF222 + BITS222;
}

const int A223 = 3;
const int B223 = A223 * 7 + 2;
const int C223 = (B223 - A223) % 5;
const float F223 = <float>B223 / 2.0;
const decimal D223 = 1.5d * 3;
const string S223 = "prefix" + "x";
const boolean FLAG223 = B223 > 10;
const int[] LIST223 = [A223, B223, C223];
const map<int> MAP223 = {a: A223, b: B223};
const map<map<int>> NESTED223 = {x: MAP223, y: {c: C223}};
const int PICK223 = FLAG223 ? A223 : B223;
const int NEG223 = -A223;
const int? MAYBE223 = ();
const int DEF223 = MAYBE223 ?: 0;
const string TEMPLATE223 = string `${A223}-${S223}`;
const int SHIFTED223 = A223 << 2;
const int BITS223 = SHIFTED223 | (B223 & 7) ^ 1;

function run223() returns int {
    string s = string `${F223}${D223}${S223}${LIST223.length()}${MAP223.length()}${TEMPLATE223}${NESTED223.length()}`;
    return s.length() + PICK223 + NEG223 + DEF223 + BITS223;
}

const int A224 = 3;
const int B224 = A224 * 7 + 2;
const int C224 = (B224 - A224) % 5;
const float F224 = <float>B224 / 2.0;
const decimal D224 = 1.5d * 3;
const string S224 = "prefix" + "x";
const boolean FLAG224 = B224 > 10;
const int[] LIST224 = [A224, B224, C224];
const map<int> MAP224 = {a: A224, b: B224};
const map<map<int>> NESTED224 = {x: MAP224, y: {c: C224}};
const int PICK224 = FLAG224 ? A224 : B224;
const int NEG224 = -A224;
const int? MAYBE224 = ();
const int DEF224 = MAYBE224 ?: 0;
const string TEMPLATE224 = string `${A224}-${S224}`;
const int SHIFTED224 = A224 << 2;
const int BITS224 = SHIFTED224 | (B224 & 7) ^ 1;

function run224() returns int {
    string s = string `${F224}${D224}${S224}${LIST224.length()}${MAP224.length()}${TEMPLATE224}${NESTED224.length()}`;
    return s.length() + PICK224 + NEG224 + DEF224 + BITS224;
}

const int A225 = 3;
const int B225 = A225 * 7 + 2;
const int C225 = (B225 - A225) % 5;
const float F225 = <float>B225 / 2.0;
const decimal D225 = 1.5d * 3;
const string S225 = "prefix" + "x";
const boolean FLAG225 = B225 > 10;
const int[] LIST225 = [A225, B225, C225];
const map<int> MAP225 = {a: A225, b: B225};
const map<map<int>> NESTED225 = {x: MAP225, y: {c: C225}};
const int PICK225 = FLAG225 ? A225 : B225;
const int NEG225 = -A225;
const int? MAYBE225 = ();
const int DEF225 = MAYBE225 ?: 0;
const string TEMPLATE225 = string `${A225}-${S225}`;
const int SHIFTED225 = A225 << 2;
const int BITS225 = SHIFTED225 | (B225 & 7) ^ 1;

function run225() returns int {
    string s = string `${F225}${D225}${S225}${LIST225.length()}${MAP225.length()}${TEMPLATE225}${NESTED225.length()}`;
    return s.length() + PICK225 + NEG225 + DEF225 + BITS225;
}

const int A226 = 3;
const int B226 = A226 * 7 + 2;
const int C226 = (B226 - A226) % 5;
const float F226 = <float>B226 / 2.0;
const decimal D226 = 1.5d * 3;
const string S226 = "prefix" + "x";
const boolean FLAG226 = B226 > 10;
const int[] LIST226 = [A226, B226, C226];
const map<int> MAP226 = {a: A226, b: B226};
const map<map<int>> NESTED226 = {x: MAP226, y: {c: C226}};
const int PICK226 = FLAG226 ? A226 : B226;
const int NEG226 = -A226;
const int? MAYBE226 = ();
const int DEF226 = MAYBE226 ?: 0;
const string TEMPLATE226 = string `${A226}-${S226}`;
const int SHIFTED226 = A226 << 2;
const int BITS226 = SHIFTED226 | (B226 & 7) ^ 1;

function run226() returns int {
    string s = string `${F226}${D226}${S226}${LIST226.length()}${MAP226.length()}${TEMPLATE226}${NESTED226.length()}`;
    return s.length() + PICK226 + NEG226 + DEF226 + BITS226;
}

const int A227 = 3;
const int B227 = A227 * 7 + 2;
const int C227 = (B227 - A227) % 5;
const float F227 = <float>B227 / 2.0;
const decimal D227 = 1.5d * 3;
const string S227 = "prefix" + "x";
const boolean FLAG227 = B227 > 10;
const int[] LIST227 = [A227, B227, C227];
const map<int> MAP227 = {a: A227, b: B227};
const map<map<int>> NESTED227 = {x: MAP227, y: {c: C227}};
const int PICK227 = FLAG227 ? A227 : B227;
const int NEG227 = -A227;
const int? MAYBE227 = ();
const int DEF227 = MAYBE227 ?: 0;
const string TEMPLATE227 = string `${A227}-${S227}`;
const int SHIFTED227 = A227 << 2;
const int BITS227 = SHIFTED227 | (B227 & 7) ^ 1;

function run227() returns int {
    string s = string `${F227}${D227}${S227}${LIST227.length()}${MAP227.length()}${TEMPLATE227}${NESTED227.length()}`;
    return s.length() + PICK227 + NEG227 + DEF227 + BITS227;
}

const int A228 = 3;
const int B228 = A228 * 7 + 2;
const int C228 = (B228 - A228) % 5;
const float F228 = <float>B228 / 2.0;
const decimal D228 = 1.5d * 3;
const string S228 = "prefix" + "x";
const boolean FLAG228 = B228 > 10;
const int[] LIST228 = [A228, B228, C228];
const map<int> MAP228 = {a: A228, b: B228};
const map<map<int>> NESTED228 = {x: MAP228, y: {c: C228}};
const int PICK228 = FLAG228 ? A228 : B228;
const int NEG228 = -A228;
const int? MAYBE228 = ();
const int DEF228 = MAYBE228 ?: 0;
const string TEMPLATE228 = string `${A228}-${S228}`;
const int SHIFTED228 = A228 << 2;
const int BITS228 = SHIFTED228 | (B228 & 7) ^ 1;

function run228() returns int {
    string s = string `${F228}${D228}${S228}${LIST228.length()}${MAP228.length()}${TEMPLATE228}${NESTED228.length()}`;
    return s.length() + PICK228 + NEG228 + DEF228 + BITS228;
}

const int A229 = 3;
const int B229 = A229 * 7 + 2;
const int C229 = (B229 - A229) % 5;
const float F229 = <float>B229 / 2.0;
const decimal D229 = 1.5d * 3;
const string S229 = "prefix" + "x";
const boolean FLAG229 = B229 > 10;
const int[] LIST229 = [A229, B229, C229];
const map<int> MAP229 = {a: A229, b: B229};
const map<map<int>> NESTED229 = {x: MAP229, y: {c: C229}};
const int PICK229 = FLAG229 ? A229 : B229;
const int NEG229 = -A229;
const int? MAYBE229 = ();
const int DEF229 = MAYBE229 ?: 0;
const string TEMPLATE229 = string `${A229}-${S229}`;
const int SHIFTED229 = A229 << 2;
const int BITS229 = SHIFTED229 | (B229 & 7) ^ 1;

function run229() returns int {
    string s = string `${F229}${D229}${S229}${LIST229.length()}${MAP229.length()}${TEMPLATE229}${NESTED229.length()}`;
    return s.length() + PICK229 + NEG229 + DEF229 + BITS229;
}

const int A230 = 3;
const int B230 = A230 * 7 + 2;
const int C230 = (B230 - A230) % 5;
const float F230 = <float>B230 / 2.0;
const decimal D230 = 1.5d * 3;
const string S230 = "prefix" + "x";
const boolean FLAG230 = B230 > 10;
const int[] LIST230 = [A230, B230, C230];
const map<int> MAP230 = {a: A230, b: B230};
const map<map<int>> NESTED230 = {x: MAP230, y: {c: C230}};
const int PICK230 = FLAG230 ? A230 : B230;
const int NEG230 = -A230;
const int? MAYBE230 = ();
const int DEF230 = MAYBE230 ?: 0;
const string TEMPLATE230 = string `${A230}-${S230}`;
const int SHIFTED230 = A230 << 2;
const int BITS230 = SHIFTED230 | (B230 & 7) ^ 1;

function run230() returns int {
    string s = string `${F230}${D230}${S230}${LIST230.length()}${MAP230.length()}${TEMPLATE230}${NESTED230.length()}`;
    return s.length() + PICK230 + NEG230 + DEF230 + BITS230;
}

const int A231 = 3;
const int B231 = A231 * 7 + 2;
const int C231 = (B231 - A231) % 5;
const float F231 = <float>B231 / 2.0;
const decimal D231 = 1.5d * 3;
const string S231 = "prefix" + "x";
const boolean FLAG231 = B231 > 10;
const int[] LIST231 = [A231, B231, C231];
const map<int> MAP231 = {a: A231, b: B231};
const map<map<int>> NESTED231 = {x: MAP231, y: {c: C231}};
const int PICK231 = FLAG231 ? A231 : B231;
const int NEG231 = -A231;
const int? MAYBE231 = ();
const int DEF231 = MAYBE231 ?: 0;
const string TEMPLATE231 = string `${A231}-${S231}`;
const int SHIFTED231 = A231 << 2;
const int BITS231 = SHIFTED231 | (B231 & 7) ^ 1;

function run231() returns int {
    string s = string `${F231}${D231}${S231}${LIST231.length()}${MAP231.length()}${TEMPLATE231}${NESTED231.length()}`;
    return s.length() + PICK231 + NEG231 + DEF231 + BITS231;
}

const int A232 = 3;
const int B232 = A232 * 7 + 2;
const int C232 = (B232 - A232) % 5;
const float F232 = <float>B232 / 2.0;
const decimal D232 = 1.5d * 3;
const string S232 = "prefix" + "x";
const boolean FLAG232 = B232 > 10;
const int[] LIST232 = [A232, B232, C232];
const map<int> MAP232 = {a: A232, b: B232};
const map<map<int>> NESTED232 = {x: MAP232, y: {c: C232}};
const int PICK232 = FLAG232 ? A232 : B232;
const int NEG232 = -A232;
const int? MAYBE232 = ();
const int DEF232 = MAYBE232 ?: 0;
const string TEMPLATE232 = string `${A232}-${S232}`;
const int SHIFTED232 = A232 << 2;
const int BITS232 = SHIFTED232 | (B232 & 7) ^ 1;

function run232() returns int {
    string s = string `${F232}${D232}${S232}${LIST232.length()}${MAP232.length()}${TEMPLATE232}${NESTED232.length()}`;
    return s.length() + PICK232 + NEG232 + DEF232 + BITS232;
}

const int A233 = 3;
const int B233 = A233 * 7 + 2;
const int C233 = (B233 - A233) % 5;
const float F233 = <float>B233 / 2.0;
const decimal D233 = 1.5d * 3;
const string S233 = "prefix" + "x";
const boolean FLAG233 = B233 > 10;
const int[] LIST233 = [A233, B233, C233];
const map<int> MAP233 = {a: A233, b: B233};
const map<map<int>> NESTED233 = {x: MAP233, y: {c: C233}};
const int PICK233 = FLAG233 ? A233 : B233;
const int NEG233 = -A233;
const int? MAYBE233 = ();
const int DEF233 = MAYBE233 ?: 0;
const string TEMPLATE233 = string `${A233}-${S233}`;
const int SHIFTED233 = A233 << 2;
const int BITS233 = SHIFTED233 | (B233 & 7) ^ 1;

function run233() returns int {
    string s = string `${F233}${D233}${S233}${LIST233.length()}${MAP233.length()}${TEMPLATE233}${NESTED233.length()}`;
    return s.length() + PICK233 + NEG233 + DEF233 + BITS233;
}

const int A234 = 3;
const int B234 = A234 * 7 + 2;
const int C234 = (B234 - A234) % 5;
const float F234 = <float>B234 / 2.0;
const decimal D234 = 1.5d * 3;
const string S234 = "prefix" + "x";
const boolean FLAG234 = B234 > 10;
const int[] LIST234 = [A234, B234, C234];
const map<int> MAP234 = {a: A234, b: B234};
const map<map<int>> NESTED234 = {x: MAP234, y: {c: C234}};
const int PICK234 = FLAG234 ? A234 : B234;
const int NEG234 = -A234;
const int? MAYBE234 = ();
const int DEF234 = MAYBE234 ?: 0;
const string TEMPLATE234 = string `${A234}-${S234}`;
const int SHIFTED234 = A234 << 2;
const int BITS234 = SHIFTED234 | (B234 & 7) ^ 1;

function run234() returns int {
    string s = string `${F234}${D234}${S234}${LIST234.length()}${MAP234.length()}${TEMPLATE234}${NESTED234.length()}`;
    return s.length() + PICK234 + NEG234 + DEF234 + BITS234;
}

const int A235 = 3;
const int B235 = A235 * 7 + 2;
const int C235 = (B235 - A235) % 5;
const float F235 = <float>B235 / 2.0;
const decimal D235 = 1.5d * 3;
const string S235 = "prefix" + "x";
const boolean FLAG235 = B235 > 10;
const int[] LIST235 = [A235, B235, C235];
const map<int> MAP235 = {a: A235, b: B235};
const map<map<int>> NESTED235 = {x: MAP235, y: {c: C235}};
const int PICK235 = FLAG235 ? A235 : B235;
const int NEG235 = -A235;
const int? MAYBE235 = ();
const int DEF235 = MAYBE235 ?: 0;
const string TEMPLATE235 = string `${A235}-${S235}`;
const int SHIFTED235 = A235 << 2;
const int BITS235 = SHIFTED235 | (B235 & 7) ^ 1;

function run235() returns int {
    string s = string `${F235}${D235}${S235}${LIST235.length()}${MAP235.length()}${TEMPLATE235}${NESTED235.length()}`;
    return s.length() + PICK235 + NEG235 + DEF235 + BITS235;
}

const int A236 = 3;
const int B236 = A236 * 7 + 2;
const int C236 = (B236 - A236) % 5;
const float F236 = <float>B236 / 2.0;
const decimal D236 = 1.5d * 3;
const string S236 = "prefix" + "x";
const boolean FLAG236 = B236 > 10;
const int[] LIST236 = [A236, B236, C236];
const map<int> MAP236 = {a: A236, b: B236};
const map<map<int>> NESTED236 = {x: MAP236, y: {c: C236}};
const int PICK236 = FLAG236 ? A236 : B236;
const int NEG236 = -A236;
const int? MAYBE236 = ();
const int DEF236 = MAYBE236 ?: 0;
const string TEMPLATE236 = string `${A236}-${S236}`;
const int SHIFTED236 = A236 << 2;
const int BITS236 = SHIFTED236 | (B236 & 7) ^ 1;

function run236() returns int {
    string s = string `${F236}${D236}${S236}${LIST236.length()}${MAP236.length()}${TEMPLATE236}${NESTED236.length()}`;
    return s.length() + PICK236 + NEG236 + DEF236 + BITS236;
}

const int A237 = 3;
const int B237 = A237 * 7 + 2;
const int C237 = (B237 - A237) % 5;
const float F237 = <float>B237 / 2.0;
const decimal D237 = 1.5d * 3;
const string S237 = "prefix" + "x";
const boolean FLAG237 = B237 > 10;
const int[] LIST237 = [A237, B237, C237];
const map<int> MAP237 = {a: A237, b: B237};
const map<map<int>> NESTED237 = {x: MAP237, y: {c: C237}};
const int PICK237 = FLAG237 ? A237 : B237;
const int NEG237 = -A237;
const int? MAYBE237 = ();
const int DEF237 = MAYBE237 ?: 0;
const string TEMPLATE237 = string `${A237}-${S237}`;
const int SHIFTED237 = A237 << 2;
const int BITS237 = SHIFTED237 | (B237 & 7) ^ 1;

function run237() returns int {
    string s = string `${F237}${D237}${S237}${LIST237.length()}${MAP237.length()}${TEMPLATE237}${NESTED237.length()}`;
    return s.length() + PICK237 + NEG237 + DEF237 + BITS237;
}

const int A238 = 3;
const int B238 = A238 * 7 + 2;
const int C238 = (B238 - A238) % 5;
const float F238 = <float>B238 / 2.0;
const decimal D238 = 1.5d * 3;
const string S238 = "prefix" + "x";
const boolean FLAG238 = B238 > 10;
const int[] LIST238 = [A238, B238, C238];
const map<int> MAP238 = {a: A238, b: B238};
const map<map<int>> NESTED238 = {x: MAP238, y: {c: C238}};
const int PICK238 = FLAG238 ? A238 : B238;
const int NEG238 = -A238;
const int? MAYBE238 = ();
const int DEF238 = MAYBE238 ?: 0;
const string TEMPLATE238 = string `${A238}-${S238}`;
const int SHIFTED238 = A238 << 2;
const int BITS238 = SHIFTED238 | (B238 & 7) ^ 1;

function run238() returns int {
    string s = string `${F238}${D238}${S238}${LIST238.length()}${MAP238.length()}${TEMPLATE238}${NESTED238.length()}`;
    return s.length() + PICK238 + NEG238 + DEF238 + BITS238;
}

const int A239 = 3;
const int B239 = A239 * 7 + 2;
const int C239 = (B239 - A239) % 5;
const float F239 = <float>B239 / 2.0;
const decimal D239 = 1.5d * 3;
const string S239 = "prefix" + "x";
const boolean FLAG239 = B239 > 10;
const int[] LIST239 = [A239, B239, C239];
const map<int> MAP239 = {a: A239, b: B239};
const map<map<int>> NESTED239 = {x: MAP239, y: {c: C239}};
const int PICK239 = FLAG239 ? A239 : B239;
const int NEG239 = -A239;
const int? MAYBE239 = ();
const int DEF239 = MAYBE239 ?: 0;
const string TEMPLATE239 = string `${A239}-${S239}`;
const int SHIFTED239 = A239 << 2;
const int BITS239 = SHIFTED239 | (B239 & 7) ^ 1;

function run239() returns int {
    string s = string `${F239}${D239}${S239}${LIST239.length()}${MAP239.length()}${TEMPLATE239}${NESTED239.length()}`;
    return s.length() + PICK239 + NEG239 + DEF239 + BITS239;
}

const int A240 = 3;
const int B240 = A240 * 7 + 2;
const int C240 = (B240 - A240) % 5;
const float F240 = <float>B240 / 2.0;
const decimal D240 = 1.5d * 3;
const string S240 = "prefix" + "x";
const boolean FLAG240 = B240 > 10;
const int[] LIST240 = [A240, B240, C240];
const map<int> MAP240 = {a: A240, b: B240};
const map<map<int>> NESTED240 = {x: MAP240, y: {c: C240}};
const int PICK240 = FLAG240 ? A240 : B240;
const int NEG240 = -A240;
const int? MAYBE240 = ();
const int DEF240 = MAYBE240 ?: 0;
const string TEMPLATE240 = string `${A240}-${S240}`;
const int SHIFTED240 = A240 << 2;
const int BITS240 = SHIFTED240 | (B240 & 7) ^ 1;

function run240() returns int {
    string s = string `${F240}${D240}${S240}${LIST240.length()}${MAP240.length()}${TEMPLATE240}${NESTED240.length()}`;
    return s.length() + PICK240 + NEG240 + DEF240 + BITS240;
}

const int A241 = 3;
const int B241 = A241 * 7 + 2;
const int C241 = (B241 - A241) % 5;
const float F241 = <float>B241 / 2.0;
const decimal D241 = 1.5d * 3;
const string S241 = "prefix" + "x";
const boolean FLAG241 = B241 > 10;
const int[] LIST241 = [A241, B241, C241];
const map<int> MAP241 = {a: A241, b: B241};
const map<map<int>> NESTED241 = {x: MAP241, y: {c: C241}};
const int PICK241 = FLAG241 ? A241 : B241;
const int NEG241 = -A241;
const int? MAYBE241 = ();
const int DEF241 = MAYBE241 ?: 0;
const string TEMPLATE241 = string `${A241}-${S241}`;
const int SHIFTED241 = A241 << 2;
const int BITS241 = SHIFTED241 | (B241 & 7) ^ 1;

function run241() returns int {
    string s = string `${F241}${D241}${S241}${LIST241.length()}${MAP241.length()}${TEMPLATE241}${NESTED241.length()}`;
    return s.length() + PICK241 + NEG241 + DEF241 + BITS241;
}

const int A242 = 3;
const int B242 = A242 * 7 + 2;
const int C242 = (B242 - A242) % 5;
const float F242 = <float>B242 / 2.0;
const decimal D242 = 1.5d * 3;
const string S242 = "prefix" + "x";
const boolean FLAG242 = B242 > 10;
const int[] LIST242 = [A242, B242, C242];
const map<int> MAP242 = {a: A242, b: B242};
const map<map<int>> NESTED242 = {x: MAP242, y: {c: C242}};
const int PICK242 = FLAG242 ? A242 : B242;
const int NEG242 = -A242;
const int? MAYBE242 = ();
const int DEF242 = MAYBE242 ?: 0;
const string TEMPLATE242 = string `${A242}-${S242}`;
const int SHIFTED242 = A242 << 2;
const int BITS242 = SHIFTED242 | (B242 & 7) ^ 1;

function run242() returns int {
    string s = string `${F242}${D242}${S242}${LIST242.length()}${MAP242.length()}${TEMPLATE242}${NESTED242.length()}`;
    return s.length() + PICK242 + NEG242 + DEF242 + BITS242;
}

const int A243 = 3;
const int B243 = A243 * 7 + 2;
const int C243 = (B243 - A243) % 5;
const float F243 = <float>B243 / 2.0;
const decimal D243 = 1.5d * 3;
const string S243 = "prefix" + "x";
const boolean FLAG243 = B243 > 10;
const int[] LIST243 = [A243, B243, C243];
const map<int> MAP243 = {a: A243, b: B243};
const map<map<int>> NESTED243 = {x: MAP243, y: {c: C243}};
const int PICK243 = FLAG243 ? A243 : B243;
const int NEG243 = -A243;
const int? MAYBE243 = ();
const int DEF243 = MAYBE243 ?: 0;
const string TEMPLATE243 = string `${A243}-${S243}`;
const int SHIFTED243 = A243 << 2;
const int BITS243 = SHIFTED243 | (B243 & 7) ^ 1;

function run243() returns int {
    string s = string `${F243}${D243}${S243}${LIST243.length()}${MAP243.length()}${TEMPLATE243}${NESTED243.length()}`;
    return s.length() + PICK243 + NEG243 + DEF243 + BITS243;
}

const int A244 = 3;
const int B244 = A244 * 7 + 2;
const int C244 = (B244 - A244) % 5;
const float F244 = <float>B244 / 2.0;
const decimal D244 = 1.5d * 3;
const string S244 = "prefix" + "x";
const boolean FLAG244 = B244 > 10;
const int[] LIST244 = [A244, B244, C244];
const map<int> MAP244 = {a: A244, b: B244};
const map<map<int>> NESTED244 = {x: MAP244, y: {c: C244}};
const int PICK244 = FLAG244 ? A244 : B244;
const int NEG244 = -A244;
const int? MAYBE244 = ();
const int DEF244 = MAYBE244 ?: 0;
const string TEMPLATE244 = string `${A244}-${S244}`;
const int SHIFTED244 = A244 << 2;
const int BITS244 = SHIFTED244 | (B244 & 7) ^ 1;

function run244() returns int {
    string s = string `${F244}${D244}${S244}${LIST244.length()}${MAP244.length()}${TEMPLATE244}${NESTED244.length()}`;
    return s.length() + PICK244 + NEG244 + DEF244 + BITS244;
}

const int A245 = 3;
const int B245 = A245 * 7 + 2;
const int C245 = (B245 - A245) % 5;
const float F245 = <float>B245 / 2.0;
const decimal D245 = 1.5d * 3;
const string S245 = "prefix" + "x";
const boolean FLAG245 = B245 > 10;
const int[] LIST245 = [A245, B245, C245];
const map<int> MAP245 = {a: A245, b: B245};
const map<map<int>> NESTED245 = {x: MAP245, y: {c: C245}};
const int PICK245 = FLAG245 ? A245 : B245;
const int NEG245 = -A245;
const int? MAYBE245 = ();
const int DEF245 = MAYBE245 ?: 0;
const string TEMPLATE245 = string `${A245}-${S245}`;
const int SHIFTED245 = A245 << 2;
const int BITS245 = SHIFTED245 | (B245 & 7) ^ 1;

function run245() returns int {
    string s = string `${F245}${D245}${S245}${LIST245.length()}${MAP245.length()}${TEMPLATE245}${NESTED245.length()}`;
    return s.length() + PICK245 + NEG245 + DEF245 + BITS245;
}

const int A246 = 3;
const int B246 = A246 * 7 + 2;
const int C246 = (B246 - A246) % 5;
const float F246 = <float>B246 / 2.0;
const decimal D246 = 1.5d * 3;
const string S246 = "prefix" + "x";
const boolean FLAG246 = B246 > 10;
const int[] LIST246 = [A246, B246, C246];
const map<int> MAP246 = {a: A246, b: B246};
const map<map<int>> NESTED246 = {x: MAP246, y: {c: C246}};
const int PICK246 = FLAG246 ? A246 : B246;
const int NEG246 = -A246;
const int? MAYBE246 = ();
const int DEF246 = MAYBE246 ?: 0;
const string TEMPLATE246 = string `${A246}-${S246}`;
const int SHIFTED246 = A246 << 2;
const int BITS246 = SHIFTED246 | (B246 & 7) ^ 1;

function run246() returns int {
    string s = string `${F246}${D246}${S246}${LIST246.length()}${MAP246.length()}${TEMPLATE246}${NESTED246.length()}`;
    return s.length() + PICK246 + NEG246 + DEF246 + BITS246;
}

const int A247 = 3;
const int B247 = A247 * 7 + 2;
const int C247 = (B247 - A247) % 5;
const float F247 = <float>B247 / 2.0;
const decimal D247 = 1.5d * 3;
const string S247 = "prefix" + "x";
const boolean FLAG247 = B247 > 10;
const int[] LIST247 = [A247, B247, C247];
const map<int> MAP247 = {a: A247, b: B247};
const map<map<int>> NESTED247 = {x: MAP247, y: {c: C247}};
const int PICK247 = FLAG247 ? A247 : B247;
const int NEG247 = -A247;
const int? MAYBE247 = ();
const int DEF247 = MAYBE247 ?: 0;
const string TEMPLATE247 = string `${A247}-${S247}`;
const int SHIFTED247 = A247 << 2;
const int BITS247 = SHIFTED247 | (B247 & 7) ^ 1;

function run247() returns int {
    string s = string `${F247}${D247}${S247}${LIST247.length()}${MAP247.length()}${TEMPLATE247}${NESTED247.length()}`;
    return s.length() + PICK247 + NEG247 + DEF247 + BITS247;
}

const int A248 = 3;
const int B248 = A248 * 7 + 2;
const int C248 = (B248 - A248) % 5;
const float F248 = <float>B248 / 2.0;
const decimal D248 = 1.5d * 3;
const string S248 = "prefix" + "x";
const boolean FLAG248 = B248 > 10;
const int[] LIST248 = [A248, B248, C248];
const map<int> MAP248 = {a: A248, b: B248};
const map<map<int>> NESTED248 = {x: MAP248, y: {c: C248}};
const int PICK248 = FLAG248 ? A248 : B248;
const int NEG248 = -A248;
const int? MAYBE248 = ();
const int DEF248 = MAYBE248 ?: 0;
const string TEMPLATE248 = string `${A248}-${S248}`;
const int SHIFTED248 = A248 << 2;
const int BITS248 = SHIFTED248 | (B248 & 7) ^ 1;

function run248() returns int {
    string s = string `${F248}${D248}${S248}${LIST248.length()}${MAP248.length()}${TEMPLATE248}${NESTED248.length()}`;
    return s.length() + PICK248 + NEG248 + DEF248 + BITS248;
}

const int A249 = 3;
const int B249 = A249 * 7 + 2;
const int C249 = (B249 - A249) % 5;
const float F249 = <float>B249 / 2.0;
const decimal D249 = 1.5d * 3;
const string S249 = "prefix" + "x";
const boolean FLAG249 = B249 > 10;
const int[] LIST249 = [A249, B249, C249];
const map<int> MAP249 = {a: A249, b: B249};
const map<map<int>> NESTED249 = {x: MAP249, y: {c: C249}};
const int PICK249 = FLAG249 ? A249 : B249;
const int NEG249 = -A249;
const int? MAYBE249 = ();
const int DEF249 = MAYBE249 ?: 0;
const string TEMPLATE249 = string `${A249}-${S249}`;
const int SHIFTED249 = A249 << 2;
const int BITS249 = SHIFTED249 | (B249 & 7) ^ 1;

function run249() returns int {
    string s = string `${F249}${D249}${S249}${LIST249.length()}${MAP249.length()}${TEMPLATE249}${NESTED249.length()}`;
    return s.length() + PICK249 + NEG249 + DEF249 + BITS249;
}

const int A250 = 3;
const int B250 = A250 * 7 + 2;
const int C250 = (B250 - A250) % 5;
const float F250 = <float>B250 / 2.0;
const decimal D250 = 1.5d * 3;
const string S250 = "prefix" + "x";
const boolean FLAG250 = B250 > 10;
const int[] LIST250 = [A250, B250, C250];
const map<int> MAP250 = {a: A250, b: B250};
const map<map<int>> NESTED250 = {x: MAP250, y: {c: C250}};
const int PICK250 = FLAG250 ? A250 : B250;
const int NEG250 = -A250;
const int? MAYBE250 = ();
const int DEF250 = MAYBE250 ?: 0;
const string TEMPLATE250 = string `${A250}-${S250}`;
const int SHIFTED250 = A250 << 2;
const int BITS250 = SHIFTED250 | (B250 & 7) ^ 1;

function run250() returns int {
    string s = string `${F250}${D250}${S250}${LIST250.length()}${MAP250.length()}${TEMPLATE250}${NESTED250.length()}`;
    return s.length() + PICK250 + NEG250 + DEF250 + BITS250;
}

const int A251 = 3;
const int B251 = A251 * 7 + 2;
const int C251 = (B251 - A251) % 5;
const float F251 = <float>B251 / 2.0;
const decimal D251 = 1.5d * 3;
const string S251 = "prefix" + "x";
const boolean FLAG251 = B251 > 10;
const int[] LIST251 = [A251, B251, C251];
const map<int> MAP251 = {a: A251, b: B251};
const map<map<int>> NESTED251 = {x: MAP251, y: {c: C251}};
const int PICK251 = FLAG251 ? A251 : B251;
const int NEG251 = -A251;
const int? MAYBE251 = ();
const int DEF251 = MAYBE251 ?: 0;
const string TEMPLATE251 = string `${A251}-${S251}`;
const int SHIFTED251 = A251 << 2;
const int BITS251 = SHIFTED251 | (B251 & 7) ^ 1;

function run251() returns int {
    string s = string `${F251}${D251}${S251}${LIST251.length()}${MAP251.length()}${TEMPLATE251}${NESTED251.length()}`;
    return s.length() + PICK251 + NEG251 + DEF251 + BITS251;
}

const int A252 = 3;
const int B252 = A252 * 7 + 2;
const int C252 = (B252 - A252) % 5;
const float F252 = <float>B252 / 2.0;
const decimal D252 = 1.5d * 3;
const string S252 = "prefix" + "x";
const boolean FLAG252 = B252 > 10;
const int[] LIST252 = [A252, B252, C252];
const map<int> MAP252 = {a: A252, b: B252};
const map<map<int>> NESTED252 = {x: MAP252, y: {c: C252}};
const int PICK252 = FLAG252 ? A252 : B252;
const int NEG252 = -A252;
const int? MAYBE252 = ();
const int DEF252 = MAYBE252 ?: 0;
const string TEMPLATE252 = string `${A252}-${S252}`;
const int SHIFTED252 = A252 << 2;
const int BITS252 = SHIFTED252 | (B252 & 7) ^ 1;

function run252() returns int {
    string s = string `${F252}${D252}${S252}${LIST252.length()}${MAP252.length()}${TEMPLATE252}${NESTED252.length()}`;
    return s.length() + PICK252 + NEG252 + DEF252 + BITS252;
}

const int A253 = 3;
const int B253 = A253 * 7 + 2;
const int C253 = (B253 - A253) % 5;
const float F253 = <float>B253 / 2.0;
const decimal D253 = 1.5d * 3;
const string S253 = "prefix" + "x";
const boolean FLAG253 = B253 > 10;
const int[] LIST253 = [A253, B253, C253];
const map<int> MAP253 = {a: A253, b: B253};
const map<map<int>> NESTED253 = {x: MAP253, y: {c: C253}};
const int PICK253 = FLAG253 ? A253 : B253;
const int NEG253 = -A253;
const int? MAYBE253 = ();
const int DEF253 = MAYBE253 ?: 0;
const string TEMPLATE253 = string `${A253}-${S253}`;
const int SHIFTED253 = A253 << 2;
const int BITS253 = SHIFTED253 | (B253 & 7) ^ 1;

function run253() returns int {
    string s = string `${F253}${D253}${S253}${LIST253.length()}${MAP253.length()}${TEMPLATE253}${NESTED253.length()}`;
    return s.length() + PICK253 + NEG253 + DEF253 + BITS253;
}

const int A254 = 3;
const int B254 = A254 * 7 + 2;
const int C254 = (B254 - A254) % 5;
const float F254 = <float>B254 / 2.0;
const decimal D254 = 1.5d * 3;
const string S254 = "prefix" + "x";
const boolean FLAG254 = B254 > 10;
const int[] LIST254 = [A254, B254, C254];
const map<int> MAP254 = {a: A254, b: B254};
const map<map<int>> NESTED254 = {x: MAP254, y: {c: C254}};
const int PICK254 = FLAG254 ? A254 : B254;
const int NEG254 = -A254;
const int? MAYBE254 = ();
const int DEF254 = MAYBE254 ?: 0;
const string TEMPLATE254 = string `${A254}-${S254}`;
const int SHIFTED254 = A254 << 2;
const int BITS254 = SHIFTED254 | (B254 & 7) ^ 1;

function run254() returns int {
    string s = string `${F254}${D254}${S254}${LIST254.length()}${MAP254.length()}${TEMPLATE254}${NESTED254.length()}`;
    return s.length() + PICK254 + NEG254 + DEF254 + BITS254;
}

const int A255 = 3;
const int B255 = A255 * 7 + 2;
const int C255 = (B255 - A255) % 5;
const float F255 = <float>B255 / 2.0;
const decimal D255 = 1.5d * 3;
const string S255 = "prefix" + "x";
const boolean FLAG255 = B255 > 10;
const int[] LIST255 = [A255, B255, C255];
const map<int> MAP255 = {a: A255, b: B255};
const map<map<int>> NESTED255 = {x: MAP255, y: {c: C255}};
const int PICK255 = FLAG255 ? A255 : B255;
const int NEG255 = -A255;
const int? MAYBE255 = ();
const int DEF255 = MAYBE255 ?: 0;
const string TEMPLATE255 = string `${A255}-${S255}`;
const int SHIFTED255 = A255 << 2;
const int BITS255 = SHIFTED255 | (B255 & 7) ^ 1;

function run255() returns int {
    string s = string `${F255}${D255}${S255}${LIST255.length()}${MAP255.length()}${TEMPLATE255}${NESTED255.length()}`;
    return s.length() + PICK255 + NEG255 + DEF255 + BITS255;
}

const int A256 = 3;
const int B256 = A256 * 7 + 2;
const int C256 = (B256 - A256) % 5;
const float F256 = <float>B256 / 2.0;
const decimal D256 = 1.5d * 3;
const string S256 = "prefix" + "x";
const boolean FLAG256 = B256 > 10;
const int[] LIST256 = [A256, B256, C256];
const map<int> MAP256 = {a: A256, b: B256};
const map<map<int>> NESTED256 = {x: MAP256, y: {c: C256}};
const int PICK256 = FLAG256 ? A256 : B256;
const int NEG256 = -A256;
const int? MAYBE256 = ();
const int DEF256 = MAYBE256 ?: 0;
const string TEMPLATE256 = string `${A256}-${S256}`;
const int SHIFTED256 = A256 << 2;
const int BITS256 = SHIFTED256 | (B256 & 7) ^ 1;

function run256() returns int {
    string s = string `${F256}${D256}${S256}${LIST256.length()}${MAP256.length()}${TEMPLATE256}${NESTED256.length()}`;
    return s.length() + PICK256 + NEG256 + DEF256 + BITS256;
}

const int A257 = 3;
const int B257 = A257 * 7 + 2;
const int C257 = (B257 - A257) % 5;
const float F257 = <float>B257 / 2.0;
const decimal D257 = 1.5d * 3;
const string S257 = "prefix" + "x";
const boolean FLAG257 = B257 > 10;
const int[] LIST257 = [A257, B257, C257];
const map<int> MAP257 = {a: A257, b: B257};
const map<map<int>> NESTED257 = {x: MAP257, y: {c: C257}};
const int PICK257 = FLAG257 ? A257 : B257;
const int NEG257 = -A257;
const int? MAYBE257 = ();
const int DEF257 = MAYBE257 ?: 0;
const string TEMPLATE257 = string `${A257}-${S257}`;
const int SHIFTED257 = A257 << 2;
const int BITS257 = SHIFTED257 | (B257 & 7) ^ 1;

function run257() returns int {
    string s = string `${F257}${D257}${S257}${LIST257.length()}${MAP257.length()}${TEMPLATE257}${NESTED257.length()}`;
    return s.length() + PICK257 + NEG257 + DEF257 + BITS257;
}

const int A258 = 3;
const int B258 = A258 * 7 + 2;
const int C258 = (B258 - A258) % 5;
const float F258 = <float>B258 / 2.0;
const decimal D258 = 1.5d * 3;
const string S258 = "prefix" + "x";
const boolean FLAG258 = B258 > 10;
const int[] LIST258 = [A258, B258, C258];
const map<int> MAP258 = {a: A258, b: B258};
const map<map<int>> NESTED258 = {x: MAP258, y: {c: C258}};
const int PICK258 = FLAG258 ? A258 : B258;
const int NEG258 = -A258;
const int? MAYBE258 = ();
const int DEF258 = MAYBE258 ?: 0;
const string TEMPLATE258 = string `${A258}-${S258}`;
const int SHIFTED258 = A258 << 2;
const int BITS258 = SHIFTED258 | (B258 & 7) ^ 1;

function run258() returns int {
    string s = string `${F258}${D258}${S258}${LIST258.length()}${MAP258.length()}${TEMPLATE258}${NESTED258.length()}`;
    return s.length() + PICK258 + NEG258 + DEF258 + BITS258;
}

const int A259 = 3;
const int B259 = A259 * 7 + 2;
const int C259 = (B259 - A259) % 5;
const float F259 = <float>B259 / 2.0;
const decimal D259 = 1.5d * 3;
const string S259 = "prefix" + "x";
const boolean FLAG259 = B259 > 10;
const int[] LIST259 = [A259, B259, C259];
const map<int> MAP259 = {a: A259, b: B259};
const map<map<int>> NESTED259 = {x: MAP259, y: {c: C259}};
const int PICK259 = FLAG259 ? A259 : B259;
const int NEG259 = -A259;
const int? MAYBE259 = ();
const int DEF259 = MAYBE259 ?: 0;
const string TEMPLATE259 = string `${A259}-${S259}`;
const int SHIFTED259 = A259 << 2;
const int BITS259 = SHIFTED259 | (B259 & 7) ^ 1;

function run259() returns int {
    string s = string `${F259}${D259}${S259}${LIST259.length()}${MAP259.length()}${TEMPLATE259}${NESTED259.length()}`;
    return s.length() + PICK259 + NEG259 + DEF259 + BITS259;
}

const int A260 = 3;
const int B260 = A260 * 7 + 2;
const int C260 = (B260 - A260) % 5;
const float F260 = <float>B260 / 2.0;
const decimal D260 = 1.5d * 3;
const string S260 = "prefix" + "x";
const boolean FLAG260 = B260 > 10;
const int[] LIST260 = [A260, B260, C260];
const map<int> MAP260 = {a: A260, b: B260};
const map<map<int>> NESTED260 = {x: MAP260, y: {c: C260}};
const int PICK260 = FLAG260 ? A260 : B260;
const int NEG260 = -A260;
const int? MAYBE260 = ();
const int DEF260 = MAYBE260 ?: 0;
const string TEMPLATE260 = string `${A260}-${S260}`;
const int SHIFTED260 = A260 << 2;
const int BITS260 = SHIFTED260 | (B260 & 7) ^ 1;

function run260() returns int {
    string s = string `${F260}${D260}${S260}${LIST260.length()}${MAP260.length()}${TEMPLATE260}${NESTED260.length()}`;
    return s.length() + PICK260 + NEG260 + DEF260 + BITS260;
}

const int A261 = 3;
const int B261 = A261 * 7 + 2;
const int C261 = (B261 - A261) % 5;
const float F261 = <float>B261 / 2.0;
const decimal D261 = 1.5d * 3;
const string S261 = "prefix" + "x";
const boolean FLAG261 = B261 > 10;
const int[] LIST261 = [A261, B261, C261];
const map<int> MAP261 = {a: A261, b: B261};
const map<map<int>> NESTED261 = {x: MAP261, y: {c: C261}};
const int PICK261 = FLAG261 ? A261 : B261;
const int NEG261 = -A261;
const int? MAYBE261 = ();
const int DEF261 = MAYBE261 ?: 0;
const string TEMPLATE261 = string `${A261}-${S261}`;
const int SHIFTED261 = A261 << 2;
const int BITS261 = SHIFTED261 | (B261 & 7) ^ 1;

function run261() returns int {
    string s = string `${F261}${D261}${S261}${LIST261.length()}${MAP261.length()}${TEMPLATE261}${NESTED261.length()}`;
    return s.length() + PICK261 + NEG261 + DEF261 + BITS261;
}

const int A262 = 3;
const int B262 = A262 * 7 + 2;
const int C262 = (B262 - A262) % 5;
const float F262 = <float>B262 / 2.0;
const decimal D262 = 1.5d * 3;
const string S262 = "prefix" + "x";
const boolean FLAG262 = B262 > 10;
const int[] LIST262 = [A262, B262, C262];
const map<int> MAP262 = {a: A262, b: B262};
const map<map<int>> NESTED262 = {x: MAP262, y: {c: C262}};
const int PICK262 = FLAG262 ? A262 : B262;
const int NEG262 = -A262;
const int? MAYBE262 = ();
const int DEF262 = MAYBE262 ?: 0;
const string TEMPLATE262 = string `${A262}-${S262}`;
const int SHIFTED262 = A262 << 2;
const int BITS262 = SHIFTED262 | (B262 & 7) ^ 1;

function run262() returns int {
    string s = string `${F262}${D262}${S262}${LIST262.length()}${MAP262.length()}${TEMPLATE262}${NESTED262.length()}`;
    return s.length() + PICK262 + NEG262 + DEF262 + BITS262;
}

const int A263 = 3;
const int B263 = A263 * 7 + 2;
const int C263 = (B263 - A263) % 5;
const float F263 = <float>B263 / 2.0;
const decimal D263 = 1.5d * 3;
const string S263 = "prefix" + "x";
const boolean FLAG263 = B263 > 10;
const int[] LIST263 = [A263, B263, C263];
const map<int> MAP263 = {a: A263, b: B263};
const map<map<int>> NESTED263 = {x: MAP263, y: {c: C263}};
const int PICK263 = FLAG263 ? A263 : B263;
const int NEG263 = -A263;
const int? MAYBE263 = ();
const int DEF263 = MAYBE263 ?: 0;
const string TEMPLATE263 = string `${A263}-${S263}`;
const int SHIFTED263 = A263 << 2;
const int BITS263 = SHIFTED263 | (B263 & 7) ^ 1;

function run263() returns int {
    string s = string `${F263}${D263}${S263}${LIST263.length()}${MAP263.length()}${TEMPLATE263}${NESTED263.length()}`;
    return s.length() + PICK263 + NEG263 + DEF263 + BITS263;
}

const int A264 = 3;
const int B264 = A264 * 7 + 2;
const int C264 = (B264 - A264) % 5;
const float F264 = <float>B264 / 2.0;
const decimal D264 = 1.5d * 3;
const string S264 = "prefix" + "x";
const boolean FLAG264 = B264 > 10;
const int[] LIST264 = [A264, B264, C264];
const map<int> MAP264 = {a: A264, b: B264};
const map<map<int>> NESTED264 = {x: MAP264, y: {c: C264}};
const int PICK264 = FLAG264 ? A264 : B264;
const int NEG264 = -A264;
const int? MAYBE264 = ();
const int DEF264 = MAYBE264 ?: 0;
const string TEMPLATE264 = string `${A264}-${S264}`;
const int SHIFTED264 = A264 << 2;
const int BITS264 = SHIFTED264 | (B264 & 7) ^ 1;

function run264() returns int {
    string s = string `${F264}${D264}${S264}${LIST264.length()}${MAP264.length()}${TEMPLATE264}${NESTED264.length()}`;
    return s.length() + PICK264 + NEG264 + DEF264 + BITS264;
}

const int A265 = 3;
const int B265 = A265 * 7 + 2;
const int C265 = (B265 - A265) % 5;
const float F265 = <float>B265 / 2.0;
const decimal D265 = 1.5d * 3;
const string S265 = "prefix" + "x";
const boolean FLAG265 = B265 > 10;
const int[] LIST265 = [A265, B265, C265];
const map<int> MAP265 = {a: A265, b: B265};
const map<map<int>> NESTED265 = {x: MAP265, y: {c: C265}};
const int PICK265 = FLAG265 ? A265 : B265;
const int NEG265 = -A265;
const int? MAYBE265 = ();
const int DEF265 = MAYBE265 ?: 0;
const string TEMPLATE265 = string `${A265}-${S265}`;
const int SHIFTED265 = A265 << 2;
const int BITS265 = SHIFTED265 | (B265 & 7) ^ 1;

function run265() returns int {
    string s = string `${F265}${D265}${S265}${LIST265.length()}${MAP265.length()}${TEMPLATE265}${NESTED265.length()}`;
    return s.length() + PICK265 + NEG265 + DEF265 + BITS265;
}

const int A266 = 3;
const int B266 = A266 * 7 + 2;
const int C266 = (B266 - A266) % 5;
const float F266 = <float>B266 / 2.0;
const decimal D266 = 1.5d * 3;
const string S266 = "prefix" + "x";
const boolean FLAG266 = B266 > 10;
const int[] LIST266 = [A266, B266, C266];
const map<int> MAP266 = {a: A266, b: B266};
const map<map<int>> NESTED266 = {x: MAP266, y: {c: C266}};
const int PICK266 = FLAG266 ? A266 : B266;
const int NEG266 = -A266;
const int? MAYBE266 = ();
const int DEF266 = MAYBE266 ?: 0;
const string TEMPLATE266 = string `${A266}-${S266}`;
const int SHIFTED266 = A266 << 2;
const int BITS266 = SHIFTED266 | (B266 & 7) ^ 1;

function run266() returns int {
    string s = string `${F266}${D266}${S266}${LIST266.length()}${MAP266.length()}${TEMPLATE266}${NESTED266.length()}`;
    return s.length() + PICK266 + NEG266 + DEF266 + BITS266;
}

const int A267 = 3;
const int B267 = A267 * 7 + 2;
const int C267 = (B267 - A267) % 5;
const float F267 = <float>B267 / 2.0;
const decimal D267 = 1.5d * 3;
const string S267 = "prefix" + "x";
const boolean FLAG267 = B267 > 10;
const int[] LIST267 = [A267, B267, C267];
const map<int> MAP267 = {a: A267, b: B267};
const map<map<int>> NESTED267 = {x: MAP267, y: {c: C267}};
const int PICK267 = FLAG267 ? A267 : B267;
const int NEG267 = -A267;
const int? MAYBE267 = ();
const int DEF267 = MAYBE267 ?: 0;
const string TEMPLATE267 = string `${A267}-${S267}`;
const int SHIFTED267 = A267 << 2;
const int BITS267 = SHIFTED267 | (B267 & 7) ^ 1;

function run267() returns int {
    string s = string `${F267}${D267}${S267}${LIST267.length()}${MAP267.length()}${TEMPLATE267}${NESTED267.length()}`;
    return s.length() + PICK267 + NEG267 + DEF267 + BITS267;
}

const int A268 = 3;
const int B268 = A268 * 7 + 2;
const int C268 = (B268 - A268) % 5;
const float F268 = <float>B268 / 2.0;
const decimal D268 = 1.5d * 3;
const string S268 = "prefix" + "x";
const boolean FLAG268 = B268 > 10;
const int[] LIST268 = [A268, B268, C268];
const map<int> MAP268 = {a: A268, b: B268};
const map<map<int>> NESTED268 = {x: MAP268, y: {c: C268}};
const int PICK268 = FLAG268 ? A268 : B268;
const int NEG268 = -A268;
const int? MAYBE268 = ();
const int DEF268 = MAYBE268 ?: 0;
const string TEMPLATE268 = string `${A268}-${S268}`;
const int SHIFTED268 = A268 << 2;
const int BITS268 = SHIFTED268 | (B268 & 7) ^ 1;

function run268() returns int {
    string s = string `${F268}${D268}${S268}${LIST268.length()}${MAP268.length()}${TEMPLATE268}${NESTED268.length()}`;
    return s.length() + PICK268 + NEG268 + DEF268 + BITS268;
}

const int A269 = 3;
const int B269 = A269 * 7 + 2;
const int C269 = (B269 - A269) % 5;
const float F269 = <float>B269 / 2.0;
const decimal D269 = 1.5d * 3;
const string S269 = "prefix" + "x";
const boolean FLAG269 = B269 > 10;
const int[] LIST269 = [A269, B269, C269];
const map<int> MAP269 = {a: A269, b: B269};
const map<map<int>> NESTED269 = {x: MAP269, y: {c: C269}};
const int PICK269 = FLAG269 ? A269 : B269;
const int NEG269 = -A269;
const int? MAYBE269 = ();
const int DEF269 = MAYBE269 ?: 0;
const string TEMPLATE269 = string `${A269}-${S269}`;
const int SHIFTED269 = A269 << 2;
const int BITS269 = SHIFTED269 | (B269 & 7) ^ 1;

function run269() returns int {
    string s = string `${F269}${D269}${S269}${LIST269.length()}${MAP269.length()}${TEMPLATE269}${NESTED269.length()}`;
    return s.length() + PICK269 + NEG269 + DEF269 + BITS269;
}

const int A270 = 3;
const int B270 = A270 * 7 + 2;
const int C270 = (B270 - A270) % 5;
const float F270 = <float>B270 / 2.0;
const decimal D270 = 1.5d * 3;
const string S270 = "prefix" + "x";
const boolean FLAG270 = B270 > 10;
const int[] LIST270 = [A270, B270, C270];
const map<int> MAP270 = {a: A270, b: B270};
const map<map<int>> NESTED270 = {x: MAP270, y: {c: C270}};
const int PICK270 = FLAG270 ? A270 : B270;
const int NEG270 = -A270;
const int? MAYBE270 = ();
const int DEF270 = MAYBE270 ?: 0;
const string TEMPLATE270 = string `${A270}-${S270}`;
const int SHIFTED270 = A270 << 2;
const int BITS270 = SHIFTED270 | (B270 & 7) ^ 1;

function run270() returns int {
    string s = string `${F270}${D270}${S270}${LIST270.length()}${MAP270.length()}${TEMPLATE270}${NESTED270.length()}`;
    return s.length() + PICK270 + NEG270 + DEF270 + BITS270;
}

const int A271 = 3;
const int B271 = A271 * 7 + 2;
const int C271 = (B271 - A271) % 5;
const float F271 = <float>B271 / 2.0;
const decimal D271 = 1.5d * 3;
const string S271 = "prefix" + "x";
const boolean FLAG271 = B271 > 10;
const int[] LIST271 = [A271, B271, C271];
const map<int> MAP271 = {a: A271, b: B271};
const map<map<int>> NESTED271 = {x: MAP271, y: {c: C271}};
const int PICK271 = FLAG271 ? A271 : B271;
const int NEG271 = -A271;
const int? MAYBE271 = ();
const int DEF271 = MAYBE271 ?: 0;
const string TEMPLATE271 = string `${A271}-${S271}`;
const int SHIFTED271 = A271 << 2;
const int BITS271 = SHIFTED271 | (B271 & 7) ^ 1;

function run271() returns int {
    string s = string `${F271}${D271}${S271}${LIST271.length()}${MAP271.length()}${TEMPLATE271}${NESTED271.length()}`;
    return s.length() + PICK271 + NEG271 + DEF271 + BITS271;
}

const int A272 = 3;
const int B272 = A272 * 7 + 2;
const int C272 = (B272 - A272) % 5;
const float F272 = <float>B272 / 2.0;
const decimal D272 = 1.5d * 3;
const string S272 = "prefix" + "x";
const boolean FLAG272 = B272 > 10;
const int[] LIST272 = [A272, B272, C272];
const map<int> MAP272 = {a: A272, b: B272};
const map<map<int>> NESTED272 = {x: MAP272, y: {c: C272}};
const int PICK272 = FLAG272 ? A272 : B272;
const int NEG272 = -A272;
const int? MAYBE272 = ();
const int DEF272 = MAYBE272 ?: 0;
const string TEMPLATE272 = string `${A272}-${S272}`;
const int SHIFTED272 = A272 << 2;
const int BITS272 = SHIFTED272 | (B272 & 7) ^ 1;

function run272() returns int {
    string s = string `${F272}${D272}${S272}${LIST272.length()}${MAP272.length()}${TEMPLATE272}${NESTED272.length()}`;
    return s.length() + PICK272 + NEG272 + DEF272 + BITS272;
}

const int A273 = 3;
const int B273 = A273 * 7 + 2;
const int C273 = (B273 - A273) % 5;
const float F273 = <float>B273 / 2.0;
const decimal D273 = 1.5d * 3;
const string S273 = "prefix" + "x";
const boolean FLAG273 = B273 > 10;
const int[] LIST273 = [A273, B273, C273];
const map<int> MAP273 = {a: A273, b: B273};
const map<map<int>> NESTED273 = {x: MAP273, y: {c: C273}};
const int PICK273 = FLAG273 ? A273 : B273;
const int NEG273 = -A273;
const int? MAYBE273 = ();
const int DEF273 = MAYBE273 ?: 0;
const string TEMPLATE273 = string `${A273}-${S273}`;
const int SHIFTED273 = A273 << 2;
const int BITS273 = SHIFTED273 | (B273 & 7) ^ 1;

function run273() returns int {
    string s = string `${F273}${D273}${S273}${LIST273.length()}${MAP273.length()}${TEMPLATE273}${NESTED273.length()}`;
    return s.length() + PICK273 + NEG273 + DEF273 + BITS273;
}

const int A274 = 3;
const int B274 = A274 * 7 + 2;
const int C274 = (B274 - A274) % 5;
const float F274 = <float>B274 / 2.0;
const decimal D274 = 1.5d * 3;
const string S274 = "prefix" + "x";
const boolean FLAG274 = B274 > 10;
const int[] LIST274 = [A274, B274, C274];
const map<int> MAP274 = {a: A274, b: B274};
const map<map<int>> NESTED274 = {x: MAP274, y: {c: C274}};
const int PICK274 = FLAG274 ? A274 : B274;
const int NEG274 = -A274;
const int? MAYBE274 = ();
const int DEF274 = MAYBE274 ?: 0;
const string TEMPLATE274 = string `${A274}-${S274}`;
const int SHIFTED274 = A274 << 2;
const int BITS274 = SHIFTED274 | (B274 & 7) ^ 1;

function run274() returns int {
    string s = string `${F274}${D274}${S274}${LIST274.length()}${MAP274.length()}${TEMPLATE274}${NESTED274.length()}`;
    return s.length() + PICK274 + NEG274 + DEF274 + BITS274;
}

const int A275 = 3;
const int B275 = A275 * 7 + 2;
const int C275 = (B275 - A275) % 5;
const float F275 = <float>B275 / 2.0;
const decimal D275 = 1.5d * 3;
const string S275 = "prefix" + "x";
const boolean FLAG275 = B275 > 10;
const int[] LIST275 = [A275, B275, C275];
const map<int> MAP275 = {a: A275, b: B275};
const map<map<int>> NESTED275 = {x: MAP275, y: {c: C275}};
const int PICK275 = FLAG275 ? A275 : B275;
const int NEG275 = -A275;
const int? MAYBE275 = ();
const int DEF275 = MAYBE275 ?: 0;
const string TEMPLATE275 = string `${A275}-${S275}`;
const int SHIFTED275 = A275 << 2;
const int BITS275 = SHIFTED275 | (B275 & 7) ^ 1;

function run275() returns int {
    string s = string `${F275}${D275}${S275}${LIST275.length()}${MAP275.length()}${TEMPLATE275}${NESTED275.length()}`;
    return s.length() + PICK275 + NEG275 + DEF275 + BITS275;
}

const int A276 = 3;
const int B276 = A276 * 7 + 2;
const int C276 = (B276 - A276) % 5;
const float F276 = <float>B276 / 2.0;
const decimal D276 = 1.5d * 3;
const string S276 = "prefix" + "x";
const boolean FLAG276 = B276 > 10;
const int[] LIST276 = [A276, B276, C276];
const map<int> MAP276 = {a: A276, b: B276};
const map<map<int>> NESTED276 = {x: MAP276, y: {c: C276}};
const int PICK276 = FLAG276 ? A276 : B276;
const int NEG276 = -A276;
const int? MAYBE276 = ();
const int DEF276 = MAYBE276 ?: 0;
const string TEMPLATE276 = string `${A276}-${S276}`;
const int SHIFTED276 = A276 << 2;
const int BITS276 = SHIFTED276 | (B276 & 7) ^ 1;

function run276() returns int {
    string s = string `${F276}${D276}${S276}${LIST276.length()}${MAP276.length()}${TEMPLATE276}${NESTED276.length()}`;
    return s.length() + PICK276 + NEG276 + DEF276 + BITS276;
}

const int A277 = 3;
const int B277 = A277 * 7 + 2;
const int C277 = (B277 - A277) % 5;
const float F277 = <float>B277 / 2.0;
const decimal D277 = 1.5d * 3;
const string S277 = "prefix" + "x";
const boolean FLAG277 = B277 > 10;
const int[] LIST277 = [A277, B277, C277];
const map<int> MAP277 = {a: A277, b: B277};
const map<map<int>> NESTED277 = {x: MAP277, y: {c: C277}};
const int PICK277 = FLAG277 ? A277 : B277;
const int NEG277 = -A277;
const int? MAYBE277 = ();
const int DEF277 = MAYBE277 ?: 0;
const string TEMPLATE277 = string `${A277}-${S277}`;
const int SHIFTED277 = A277 << 2;
const int BITS277 = SHIFTED277 | (B277 & 7) ^ 1;

function run277() returns int {
    string s = string `${F277}${D277}${S277}${LIST277.length()}${MAP277.length()}${TEMPLATE277}${NESTED277.length()}`;
    return s.length() + PICK277 + NEG277 + DEF277 + BITS277;
}

const int A278 = 3;
const int B278 = A278 * 7 + 2;
const int C278 = (B278 - A278) % 5;
const float F278 = <float>B278 / 2.0;
const decimal D278 = 1.5d * 3;
const string S278 = "prefix" + "x";
const boolean FLAG278 = B278 > 10;
const int[] LIST278 = [A278, B278, C278];
const map<int> MAP278 = {a: A278, b: B278};
const map<map<int>> NESTED278 = {x: MAP278, y: {c: C278}};
const int PICK278 = FLAG278 ? A278 : B278;
const int NEG278 = -A278;
const int? MAYBE278 = ();
const int DEF278 = MAYBE278 ?: 0;
const string TEMPLATE278 = string `${A278}-${S278}`;
const int SHIFTED278 = A278 << 2;
const int BITS278 = SHIFTED278 | (B278 & 7) ^ 1;

function run278() returns int {
    string s = string `${F278}${D278}${S278}${LIST278.length()}${MAP278.length()}${TEMPLATE278}${NESTED278.length()}`;
    return s.length() + PICK278 + NEG278 + DEF278 + BITS278;
}

const int A279 = 3;
const int B279 = A279 * 7 + 2;
const int C279 = (B279 - A279) % 5;
const float F279 = <float>B279 / 2.0;
const decimal D279 = 1.5d * 3;
const string S279 = "prefix" + "x";
const boolean FLAG279 = B279 > 10;
const int[] LIST279 = [A279, B279, C279];
const map<int> MAP279 = {a: A279, b: B279};
const map<map<int>> NESTED279 = {x: MAP279, y: {c: C279}};
const int PICK279 = FLAG279 ? A279 : B279;
const int NEG279 = -A279;
const int? MAYBE279 = ();
const int DEF279 = MAYBE279 ?: 0;
const string TEMPLATE279 = string `${A279}-${S279}`;
const int SHIFTED279 = A279 << 2;
const int BITS279 = SHIFTED279 | (B279 & 7) ^ 1;

function run279() returns int {
    string s = string `${F279}${D279}${S279}${LIST279.length()}${MAP279.length()}${TEMPLATE279}${NESTED279.length()}`;
    return s.length() + PICK279 + NEG279 + DEF279 + BITS279;
}

const int A280 = 3;
const int B280 = A280 * 7 + 2;
const int C280 = (B280 - A280) % 5;
const float F280 = <float>B280 / 2.0;
const decimal D280 = 1.5d * 3;
const string S280 = "prefix" + "x";
const boolean FLAG280 = B280 > 10;
const int[] LIST280 = [A280, B280, C280];
const map<int> MAP280 = {a: A280, b: B280};
const map<map<int>> NESTED280 = {x: MAP280, y: {c: C280}};
const int PICK280 = FLAG280 ? A280 : B280;
const int NEG280 = -A280;
const int? MAYBE280 = ();
const int DEF280 = MAYBE280 ?: 0;
const string TEMPLATE280 = string `${A280}-${S280}`;
const int SHIFTED280 = A280 << 2;
const int BITS280 = SHIFTED280 | (B280 & 7) ^ 1;

function run280() returns int {
    string s = string `${F280}${D280}${S280}${LIST280.length()}${MAP280.length()}${TEMPLATE280}${NESTED280.length()}`;
    return s.length() + PICK280 + NEG280 + DEF280 + BITS280;
}

const int A281 = 3;
const int B281 = A281 * 7 + 2;
const int C281 = (B281 - A281) % 5;
const float F281 = <float>B281 / 2.0;
const decimal D281 = 1.5d * 3;
const string S281 = "prefix" + "x";
const boolean FLAG281 = B281 > 10;
const int[] LIST281 = [A281, B281, C281];
const map<int> MAP281 = {a: A281, b: B281};
const map<map<int>> NESTED281 = {x: MAP281, y: {c: C281}};
const int PICK281 = FLAG281 ? A281 : B281;
const int NEG281 = -A281;
const int? MAYBE281 = ();
const int DEF281 = MAYBE281 ?: 0;
const string TEMPLATE281 = string `${A281}-${S281}`;
const int SHIFTED281 = A281 << 2;
const int BITS281 = SHIFTED281 | (B281 & 7) ^ 1;

function run281() returns int {
    string s = string `${F281}${D281}${S281}${LIST281.length()}${MAP281.length()}${TEMPLATE281}${NESTED281.length()}`;
    return s.length() + PICK281 + NEG281 + DEF281 + BITS281;
}

const int A282 = 3;
const int B282 = A282 * 7 + 2;
const int C282 = (B282 - A282) % 5;
const float F282 = <float>B282 / 2.0;
const decimal D282 = 1.5d * 3;
const string S282 = "prefix" + "x";
const boolean FLAG282 = B282 > 10;
const int[] LIST282 = [A282, B282, C282];
const map<int> MAP282 = {a: A282, b: B282};
const map<map<int>> NESTED282 = {x: MAP282, y: {c: C282}};
const int PICK282 = FLAG282 ? A282 : B282;
const int NEG282 = -A282;
const int? MAYBE282 = ();
const int DEF282 = MAYBE282 ?: 0;
const string TEMPLATE282 = string `${A282}-${S282}`;
const int SHIFTED282 = A282 << 2;
const int BITS282 = SHIFTED282 | (B282 & 7) ^ 1;

function run282() returns int {
    string s = string `${F282}${D282}${S282}${LIST282.length()}${MAP282.length()}${TEMPLATE282}${NESTED282.length()}`;
    return s.length() + PICK282 + NEG282 + DEF282 + BITS282;
}

const int A283 = 3;
const int B283 = A283 * 7 + 2;
const int C283 = (B283 - A283) % 5;
const float F283 = <float>B283 / 2.0;
const decimal D283 = 1.5d * 3;
const string S283 = "prefix" + "x";
const boolean FLAG283 = B283 > 10;
const int[] LIST283 = [A283, B283, C283];
const map<int> MAP283 = {a: A283, b: B283};
const map<map<int>> NESTED283 = {x: MAP283, y: {c: C283}};
const int PICK283 = FLAG283 ? A283 : B283;
const int NEG283 = -A283;
const int? MAYBE283 = ();
const int DEF283 = MAYBE283 ?: 0;
const string TEMPLATE283 = string `${A283}-${S283}`;
const int SHIFTED283 = A283 << 2;
const int BITS283 = SHIFTED283 | (B283 & 7) ^ 1;

function run283() returns int {
    string s = string `${F283}${D283}${S283}${LIST283.length()}${MAP283.length()}${TEMPLATE283}${NESTED283.length()}`;
    return s.length() + PICK283 + NEG283 + DEF283 + BITS283;
}

const int A284 = 3;
const int B284 = A284 * 7 + 2;
const int C284 = (B284 - A284) % 5;
const float F284 = <float>B284 / 2.0;
const decimal D284 = 1.5d * 3;
const string S284 = "prefix" + "x";
const boolean FLAG284 = B284 > 10;
const int[] LIST284 = [A284, B284, C284];
const map<int> MAP284 = {a: A284, b: B284};
const map<map<int>> NESTED284 = {x: MAP284, y: {c: C284}};
const int PICK284 = FLAG284 ? A284 : B284;
const int NEG284 = -A284;
const int? MAYBE284 = ();
const int DEF284 = MAYBE284 ?: 0;
const string TEMPLATE284 = string `${A284}-${S284}`;
const int SHIFTED284 = A284 << 2;
const int BITS284 = SHIFTED284 | (B284 & 7) ^ 1;

function run284() returns int {
    string s = string `${F284}${D284}${S284}${LIST284.length()}${MAP284.length()}${TEMPLATE284}${NESTED284.length()}`;
    return s.length() + PICK284 + NEG284 + DEF284 + BITS284;
}

const int A285 = 3;
const int B285 = A285 * 7 + 2;
const int C285 = (B285 - A285) % 5;
const float F285 = <float>B285 / 2.0;
const decimal D285 = 1.5d * 3;
const string S285 = "prefix" + "x";
const boolean FLAG285 = B285 > 10;
const int[] LIST285 = [A285, B285, C285];
const map<int> MAP285 = {a: A285, b: B285};
const map<map<int>> NESTED285 = {x: MAP285, y: {c: C285}};
const int PICK285 = FLAG285 ? A285 : B285;
const int NEG285 = -A285;
const int? MAYBE285 = ();
const int DEF285 = MAYBE285 ?: 0;
const string TEMPLATE285 = string `${A285}-${S285}`;
const int SHIFTED285 = A285 << 2;
const int BITS285 = SHIFTED285 | (B285 & 7) ^ 1;

function run285() returns int {
    string s = string `${F285}${D285}${S285}${LIST285.length()}${MAP285.length()}${TEMPLATE285}${NESTED285.length()}`;
    return s.length() + PICK285 + NEG285 + DEF285 + BITS285;
}

const int A286 = 3;
const int B286 = A286 * 7 + 2;
const int C286 = (B286 - A286) % 5;
const float F286 = <float>B286 / 2.0;
const decimal D286 = 1.5d * 3;
const string S286 = "prefix" + "x";
const boolean FLAG286 = B286 > 10;
const int[] LIST286 = [A286, B286, C286];
const map<int> MAP286 = {a: A286, b: B286};
const map<map<int>> NESTED286 = {x: MAP286, y: {c: C286}};
const int PICK286 = FLAG286 ? A286 : B286;
const int NEG286 = -A286;
const int? MAYBE286 = ();
const int DEF286 = MAYBE286 ?: 0;
const string TEMPLATE286 = string `${A286}-${S286}`;
const int SHIFTED286 = A286 << 2;
const int BITS286 = SHIFTED286 | (B286 & 7) ^ 1;

function run286() returns int {
    string s = string `${F286}${D286}${S286}${LIST286.length()}${MAP286.length()}${TEMPLATE286}${NESTED286.length()}`;
    return s.length() + PICK286 + NEG286 + DEF286 + BITS286;
}

const int A287 = 3;
const int B287 = A287 * 7 + 2;
const int C287 = (B287 - A287) % 5;
const float F287 = <float>B287 / 2.0;
const decimal D287 = 1.5d * 3;
const string S287 = "prefix" + "x";
const boolean FLAG287 = B287 > 10;
const int[] LIST287 = [A287, B287, C287];
const map<int> MAP287 = {a: A287, b: B287};
const map<map<int>> NESTED287 = {x: MAP287, y: {c: C287}};
const int PICK287 = FLAG287 ? A287 : B287;
const int NEG287 = -A287;
const int? MAYBE287 = ();
const int DEF287 = MAYBE287 ?: 0;
const string TEMPLATE287 = string `${A287}-${S287}`;
const int SHIFTED287 = A287 << 2;
const int BITS287 = SHIFTED287 | (B287 & 7) ^ 1;

function run287() returns int {
    string s = string `${F287}${D287}${S287}${LIST287.length()}${MAP287.length()}${TEMPLATE287}${NESTED287.length()}`;
    return s.length() + PICK287 + NEG287 + DEF287 + BITS287;
}

const int A288 = 3;
const int B288 = A288 * 7 + 2;
const int C288 = (B288 - A288) % 5;
const float F288 = <float>B288 / 2.0;
const decimal D288 = 1.5d * 3;
const string S288 = "prefix" + "x";
const boolean FLAG288 = B288 > 10;
const int[] LIST288 = [A288, B288, C288];
const map<int> MAP288 = {a: A288, b: B288};
const map<map<int>> NESTED288 = {x: MAP288, y: {c: C288}};
const int PICK288 = FLAG288 ? A288 : B288;
const int NEG288 = -A288;
const int? MAYBE288 = ();
const int DEF288 = MAYBE288 ?: 0;
const string TEMPLATE288 = string `${A288}-${S288}`;
const int SHIFTED288 = A288 << 2;
const int BITS288 = SHIFTED288 | (B288 & 7) ^ 1;

function run288() returns int {
    string s = string `${F288}${D288}${S288}${LIST288.length()}${MAP288.length()}${TEMPLATE288}${NESTED288.length()}`;
    return s.length() + PICK288 + NEG288 + DEF288 + BITS288;
}

const int A289 = 3;
const int B289 = A289 * 7 + 2;
const int C289 = (B289 - A289) % 5;
const float F289 = <float>B289 / 2.0;
const decimal D289 = 1.5d * 3;
const string S289 = "prefix" + "x";
const boolean FLAG289 = B289 > 10;
const int[] LIST289 = [A289, B289, C289];
const map<int> MAP289 = {a: A289, b: B289};
const map<map<int>> NESTED289 = {x: MAP289, y: {c: C289}};
const int PICK289 = FLAG289 ? A289 : B289;
const int NEG289 = -A289;
const int? MAYBE289 = ();
const int DEF289 = MAYBE289 ?: 0;
const string TEMPLATE289 = string `${A289}-${S289}`;
const int SHIFTED289 = A289 << 2;
const int BITS289 = SHIFTED289 | (B289 & 7) ^ 1;

function run289() returns int {
    string s = string `${F289}${D289}${S289}${LIST289.length()}${MAP289.length()}${TEMPLATE289}${NESTED289.length()}`;
    return s.length() + PICK289 + NEG289 + DEF289 + BITS289;
}

const int A290 = 3;
const int B290 = A290 * 7 + 2;
const int C290 = (B290 - A290) % 5;
const float F290 = <float>B290 / 2.0;
const decimal D290 = 1.5d * 3;
const string S290 = "prefix" + "x";
const boolean FLAG290 = B290 > 10;
const int[] LIST290 = [A290, B290, C290];
const map<int> MAP290 = {a: A290, b: B290};
const map<map<int>> NESTED290 = {x: MAP290, y: {c: C290}};
const int PICK290 = FLAG290 ? A290 : B290;
const int NEG290 = -A290;
const int? MAYBE290 = ();
const int DEF290 = MAYBE290 ?: 0;
const string TEMPLATE290 = string `${A290}-${S290}`;
const int SHIFTED290 = A290 << 2;
const int BITS290 = SHIFTED290 | (B290 & 7) ^ 1;

function run290() returns int {
    string s = string `${F290}${D290}${S290}${LIST290.length()}${MAP290.length()}${TEMPLATE290}${NESTED290.length()}`;
    return s.length() + PICK290 + NEG290 + DEF290 + BITS290;
}

const int A291 = 3;
const int B291 = A291 * 7 + 2;
const int C291 = (B291 - A291) % 5;
const float F291 = <float>B291 / 2.0;
const decimal D291 = 1.5d * 3;
const string S291 = "prefix" + "x";
const boolean FLAG291 = B291 > 10;
const int[] LIST291 = [A291, B291, C291];
const map<int> MAP291 = {a: A291, b: B291};
const map<map<int>> NESTED291 = {x: MAP291, y: {c: C291}};
const int PICK291 = FLAG291 ? A291 : B291;
const int NEG291 = -A291;
const int? MAYBE291 = ();
const int DEF291 = MAYBE291 ?: 0;
const string TEMPLATE291 = string `${A291}-${S291}`;
const int SHIFTED291 = A291 << 2;
const int BITS291 = SHIFTED291 | (B291 & 7) ^ 1;

function run291() returns int {
    string s = string `${F291}${D291}${S291}${LIST291.length()}${MAP291.length()}${TEMPLATE291}${NESTED291.length()}`;
    return s.length() + PICK291 + NEG291 + DEF291 + BITS291;
}

const int A292 = 3;
const int B292 = A292 * 7 + 2;
const int C292 = (B292 - A292) % 5;
const float F292 = <float>B292 / 2.0;
const decimal D292 = 1.5d * 3;
const string S292 = "prefix" + "x";
const boolean FLAG292 = B292 > 10;
const int[] LIST292 = [A292, B292, C292];
const map<int> MAP292 = {a: A292, b: B292};
const map<map<int>> NESTED292 = {x: MAP292, y: {c: C292}};
const int PICK292 = FLAG292 ? A292 : B292;
const int NEG292 = -A292;
const int? MAYBE292 = ();
const int DEF292 = MAYBE292 ?: 0;
const string TEMPLATE292 = string `${A292}-${S292}`;
const int SHIFTED292 = A292 << 2;
const int BITS292 = SHIFTED292 | (B292 & 7) ^ 1;

function run292() returns int {
    string s = string `${F292}${D292}${S292}${LIST292.length()}${MAP292.length()}${TEMPLATE292}${NESTED292.length()}`;
    return s.length() + PICK292 + NEG292 + DEF292 + BITS292;
}

const int A293 = 3;
const int B293 = A293 * 7 + 2;
const int C293 = (B293 - A293) % 5;
const float F293 = <float>B293 / 2.0;
const decimal D293 = 1.5d * 3;
const string S293 = "prefix" + "x";
const boolean FLAG293 = B293 > 10;
const int[] LIST293 = [A293, B293, C293];
const map<int> MAP293 = {a: A293, b: B293};
const map<map<int>> NESTED293 = {x: MAP293, y: {c: C293}};
const int PICK293 = FLAG293 ? A293 : B293;
const int NEG293 = -A293;
const int? MAYBE293 = ();
const int DEF293 = MAYBE293 ?: 0;
const string TEMPLATE293 = string `${A293}-${S293}`;
const int SHIFTED293 = A293 << 2;
const int BITS293 = SHIFTED293 | (B293 & 7) ^ 1;

function run293() returns int {
    string s = string `${F293}${D293}${S293}${LIST293.length()}${MAP293.length()}${TEMPLATE293}${NESTED293.length()}`;
    return s.length() + PICK293 + NEG293 + DEF293 + BITS293;
}

const int A294 = 3;
const int B294 = A294 * 7 + 2;
const int C294 = (B294 - A294) % 5;
const float F294 = <float>B294 / 2.0;
const decimal D294 = 1.5d * 3;
const string S294 = "prefix" + "x";
const boolean FLAG294 = B294 > 10;
const int[] LIST294 = [A294, B294, C294];
const map<int> MAP294 = {a: A294, b: B294};
const map<map<int>> NESTED294 = {x: MAP294, y: {c: C294}};
const int PICK294 = FLAG294 ? A294 : B294;
const int NEG294 = -A294;
const int? MAYBE294 = ();
const int DEF294 = MAYBE294 ?: 0;
const string TEMPLATE294 = string `${A294}-${S294}`;
const int SHIFTED294 = A294 << 2;
const int BITS294 = SHIFTED294 | (B294 & 7) ^ 1;

function run294() returns int {
    string s = string `${F294}${D294}${S294}${LIST294.length()}${MAP294.length()}${TEMPLATE294}${NESTED294.length()}`;
    return s.length() + PICK294 + NEG294 + DEF294 + BITS294;
}

const int A295 = 3;
const int B295 = A295 * 7 + 2;
const int C295 = (B295 - A295) % 5;
const float F295 = <float>B295 / 2.0;
const decimal D295 = 1.5d * 3;
const string S295 = "prefix" + "x";
const boolean FLAG295 = B295 > 10;
const int[] LIST295 = [A295, B295, C295];
const map<int> MAP295 = {a: A295, b: B295};
const map<map<int>> NESTED295 = {x: MAP295, y: {c: C295}};
const int PICK295 = FLAG295 ? A295 : B295;
const int NEG295 = -A295;
const int? MAYBE295 = ();
const int DEF295 = MAYBE295 ?: 0;
const string TEMPLATE295 = string `${A295}-${S295}`;
const int SHIFTED295 = A295 << 2;
const int BITS295 = SHIFTED295 | (B295 & 7) ^ 1;

function run295() returns int {
    string s = string `${F295}${D295}${S295}${LIST295.length()}${MAP295.length()}${TEMPLATE295}${NESTED295.length()}`;
    return s.length() + PICK295 + NEG295 + DEF295 + BITS295;
}

const int A296 = 3;
const int B296 = A296 * 7 + 2;
const int C296 = (B296 - A296) % 5;
const float F296 = <float>B296 / 2.0;
const decimal D296 = 1.5d * 3;
const string S296 = "prefix" + "x";
const boolean FLAG296 = B296 > 10;
const int[] LIST296 = [A296, B296, C296];
const map<int> MAP296 = {a: A296, b: B296};
const map<map<int>> NESTED296 = {x: MAP296, y: {c: C296}};
const int PICK296 = FLAG296 ? A296 : B296;
const int NEG296 = -A296;
const int? MAYBE296 = ();
const int DEF296 = MAYBE296 ?: 0;
const string TEMPLATE296 = string `${A296}-${S296}`;
const int SHIFTED296 = A296 << 2;
const int BITS296 = SHIFTED296 | (B296 & 7) ^ 1;

function run296() returns int {
    string s = string `${F296}${D296}${S296}${LIST296.length()}${MAP296.length()}${TEMPLATE296}${NESTED296.length()}`;
    return s.length() + PICK296 + NEG296 + DEF296 + BITS296;
}

const int A297 = 3;
const int B297 = A297 * 7 + 2;
const int C297 = (B297 - A297) % 5;
const float F297 = <float>B297 / 2.0;
const decimal D297 = 1.5d * 3;
const string S297 = "prefix" + "x";
const boolean FLAG297 = B297 > 10;
const int[] LIST297 = [A297, B297, C297];
const map<int> MAP297 = {a: A297, b: B297};
const map<map<int>> NESTED297 = {x: MAP297, y: {c: C297}};
const int PICK297 = FLAG297 ? A297 : B297;
const int NEG297 = -A297;
const int? MAYBE297 = ();
const int DEF297 = MAYBE297 ?: 0;
const string TEMPLATE297 = string `${A297}-${S297}`;
const int SHIFTED297 = A297 << 2;
const int BITS297 = SHIFTED297 | (B297 & 7) ^ 1;

function run297() returns int {
    string s = string `${F297}${D297}${S297}${LIST297.length()}${MAP297.length()}${TEMPLATE297}${NESTED297.length()}`;
    return s.length() + PICK297 + NEG297 + DEF297 + BITS297;
}

const int A298 = 3;
const int B298 = A298 * 7 + 2;
const int C298 = (B298 - A298) % 5;
const float F298 = <float>B298 / 2.0;
const decimal D298 = 1.5d * 3;
const string S298 = "prefix" + "x";
const boolean FLAG298 = B298 > 10;
const int[] LIST298 = [A298, B298, C298];
const map<int> MAP298 = {a: A298, b: B298};
const map<map<int>> NESTED298 = {x: MAP298, y: {c: C298}};
const int PICK298 = FLAG298 ? A298 : B298;
const int NEG298 = -A298;
const int? MAYBE298 = ();
const int DEF298 = MAYBE298 ?: 0;
const string TEMPLATE298 = string `${A298}-${S298}`;
const int SHIFTED298 = A298 << 2;
const int BITS298 = SHIFTED298 | (B298 & 7) ^ 1;

function run298() returns int {
    string s = string `${F298}${D298}${S298}${LIST298.length()}${MAP298.length()}${TEMPLATE298}${NESTED298.length()}`;
    return s.length() + PICK298 + NEG298 + DEF298 + BITS298;
}

const int A299 = 3;
const int B299 = A299 * 7 + 2;
const int C299 = (B299 - A299) % 5;
const float F299 = <float>B299 / 2.0;
const decimal D299 = 1.5d * 3;
const string S299 = "prefix" + "x";
const boolean FLAG299 = B299 > 10;
const int[] LIST299 = [A299, B299, C299];
const map<int> MAP299 = {a: A299, b: B299};
const map<map<int>> NESTED299 = {x: MAP299, y: {c: C299}};
const int PICK299 = FLAG299 ? A299 : B299;
const int NEG299 = -A299;
const int? MAYBE299 = ();
const int DEF299 = MAYBE299 ?: 0;
const string TEMPLATE299 = string `${A299}-${S299}`;
const int SHIFTED299 = A299 << 2;
const int BITS299 = SHIFTED299 | (B299 & 7) ^ 1;

function run299() returns int {
    string s = string `${F299}${D299}${S299}${LIST299.length()}${MAP299.length()}${TEMPLATE299}${NESTED299.length()}`;
    return s.length() + PICK299 + NEG299 + DEF299 + BITS299;
}

const int A300 = 3;
const int B300 = A300 * 7 + 2;
const int C300 = (B300 - A300) % 5;
const float F300 = <float>B300 / 2.0;
const decimal D300 = 1.5d * 3;
const string S300 = "prefix" + "x";
const boolean FLAG300 = B300 > 10;
const int[] LIST300 = [A300, B300, C300];
const map<int> MAP300 = {a: A300, b: B300};
const map<map<int>> NESTED300 = {x: MAP300, y: {c: C300}};
const int PICK300 = FLAG300 ? A300 : B300;
const int NEG300 = -A300;
const int? MAYBE300 = ();
const int DEF300 = MAYBE300 ?: 0;
const string TEMPLATE300 = string `${A300}-${S300}`;
const int SHIFTED300 = A300 << 2;
const int BITS300 = SHIFTED300 | (B300 & 7) ^ 1;

function run300() returns int {
    string s = string `${F300}${D300}${S300}${LIST300.length()}${MAP300.length()}${TEMPLATE300}${NESTED300.length()}`;
    return s.length() + PICK300 + NEG300 + DEF300 + BITS300;
}

const int A301 = 3;
const int B301 = A301 * 7 + 2;
const int C301 = (B301 - A301) % 5;
const float F301 = <float>B301 / 2.0;
const decimal D301 = 1.5d * 3;
const string S301 = "prefix" + "x";
const boolean FLAG301 = B301 > 10;
const int[] LIST301 = [A301, B301, C301];
const map<int> MAP301 = {a: A301, b: B301};
const map<map<int>> NESTED301 = {x: MAP301, y: {c: C301}};
const int PICK301 = FLAG301 ? A301 : B301;
const int NEG301 = -A301;
const int? MAYBE301 = ();
const int DEF301 = MAYBE301 ?: 0;
const string TEMPLATE301 = string `${A301}-${S301}`;
const int SHIFTED301 = A301 << 2;
const int BITS301 = SHIFTED301 | (B301 & 7) ^ 1;

function run301() returns int {
    string s = string `${F301}${D301}${S301}${LIST301.length()}${MAP301.length()}${TEMPLATE301}${NESTED301.length()}`;
    return s.length() + PICK301 + NEG301 + DEF301 + BITS301;
}

const int A302 = 3;
const int B302 = A302 * 7 + 2;
const int C302 = (B302 - A302) % 5;
const float F302 = <float>B302 / 2.0;
const decimal D302 = 1.5d * 3;
const string S302 = "prefix" + "x";
const boolean FLAG302 = B302 > 10;
const int[] LIST302 = [A302, B302, C302];
const map<int> MAP302 = {a: A302, b: B302};
const map<map<int>> NESTED302 = {x: MAP302, y: {c: C302}};
const int PICK302 = FLAG302 ? A302 : B302;
const int NEG302 = -A302;
const int? MAYBE302 = ();
const int DEF302 = MAYBE302 ?: 0;
const string TEMPLATE302 = string `${A302}-${S302}`;
const int SHIFTED302 = A302 << 2;
const int BITS302 = SHIFTED302 | (B302 & 7) ^ 1;

function run302() returns int {
    string s = string `${F302}${D302}${S302}${LIST302.length()}${MAP302.length()}${TEMPLATE302}${NESTED302.length()}`;
    return s.length() + PICK302 + NEG302 + DEF302 + BITS302;
}

const int A303 = 3;
const int B303 = A303 * 7 + 2;
const int C303 = (B303 - A303) % 5;
const float F303 = <float>B303 / 2.0;
const decimal D303 = 1.5d * 3;
const string S303 = "prefix" + "x";
const boolean FLAG303 = B303 > 10;
const int[] LIST303 = [A303, B303, C303];
const map<int> MAP303 = {a: A303, b: B303};
const map<map<int>> NESTED303 = {x: MAP303, y: {c: C303}};
const int PICK303 = FLAG303 ? A303 : B303;
const int NEG303 = -A303;
const int? MAYBE303 = ();
const int DEF303 = MAYBE303 ?: 0;
const string TEMPLATE303 = string `${A303}-${S303}`;
const int SHIFTED303 = A303 << 2;
const int BITS303 = SHIFTED303 | (B303 & 7) ^ 1;

function run303() returns int {
    string s = string `${F303}${D303}${S303}${LIST303.length()}${MAP303.length()}${TEMPLATE303}${NESTED303.length()}`;
    return s.length() + PICK303 + NEG303 + DEF303 + BITS303;
}

const int A304 = 3;
const int B304 = A304 * 7 + 2;
const int C304 = (B304 - A304) % 5;
const float F304 = <float>B304 / 2.0;
const decimal D304 = 1.5d * 3;
const string S304 = "prefix" + "x";
const boolean FLAG304 = B304 > 10;
const int[] LIST304 = [A304, B304, C304];
const map<int> MAP304 = {a: A304, b: B304};
const map<map<int>> NESTED304 = {x: MAP304, y: {c: C304}};
const int PICK304 = FLAG304 ? A304 : B304;
const int NEG304 = -A304;
const int? MAYBE304 = ();
const int DEF304 = MAYBE304 ?: 0;
const string TEMPLATE304 = string `${A304}-${S304}`;
const int SHIFTED304 = A304 << 2;
const int BITS304 = SHIFTED304 | (B304 & 7) ^ 1;

function run304() returns int {
    string s = string `${F304}${D304}${S304}${LIST304.length()}${MAP304.length()}${TEMPLATE304}${NESTED304.length()}`;
    return s.length() + PICK304 + NEG304 + DEF304 + BITS304;
}

const int A305 = 3;
const int B305 = A305 * 7 + 2;
const int C305 = (B305 - A305) % 5;
const float F305 = <float>B305 / 2.0;
const decimal D305 = 1.5d * 3;
const string S305 = "prefix" + "x";
const boolean FLAG305 = B305 > 10;
const int[] LIST305 = [A305, B305, C305];
const map<int> MAP305 = {a: A305, b: B305};
const map<map<int>> NESTED305 = {x: MAP305, y: {c: C305}};
const int PICK305 = FLAG305 ? A305 : B305;
const int NEG305 = -A305;
const int? MAYBE305 = ();
const int DEF305 = MAYBE305 ?: 0;
const string TEMPLATE305 = string `${A305}-${S305}`;
const int SHIFTED305 = A305 << 2;
const int BITS305 = SHIFTED305 | (B305 & 7) ^ 1;

function run305() returns int {
    string s = string `${F305}${D305}${S305}${LIST305.length()}${MAP305.length()}${TEMPLATE305}${NESTED305.length()}`;
    return s.length() + PICK305 + NEG305 + DEF305 + BITS305;
}

const int A306 = 3;
const int B306 = A306 * 7 + 2;
const int C306 = (B306 - A306) % 5;
const float F306 = <float>B306 / 2.0;
const decimal D306 = 1.5d * 3;
const string S306 = "prefix" + "x";
const boolean FLAG306 = B306 > 10;
const int[] LIST306 = [A306, B306, C306];
const map<int> MAP306 = {a: A306, b: B306};
const map<map<int>> NESTED306 = {x: MAP306, y: {c: C306}};
const int PICK306 = FLAG306 ? A306 : B306;
const int NEG306 = -A306;
const int? MAYBE306 = ();
const int DEF306 = MAYBE306 ?: 0;
const string TEMPLATE306 = string `${A306}-${S306}`;
const int SHIFTED306 = A306 << 2;
const int BITS306 = SHIFTED306 | (B306 & 7) ^ 1;

function run306() returns int {
    string s = string `${F306}${D306}${S306}${LIST306.length()}${MAP306.length()}${TEMPLATE306}${NESTED306.length()}`;
    return s.length() + PICK306 + NEG306 + DEF306 + BITS306;
}

const int A307 = 3;
const int B307 = A307 * 7 + 2;
const int C307 = (B307 - A307) % 5;
const float F307 = <float>B307 / 2.0;
const decimal D307 = 1.5d * 3;
const string S307 = "prefix" + "x";
const boolean FLAG307 = B307 > 10;
const int[] LIST307 = [A307, B307, C307];
const map<int> MAP307 = {a: A307, b: B307};
const map<map<int>> NESTED307 = {x: MAP307, y: {c: C307}};
const int PICK307 = FLAG307 ? A307 : B307;
const int NEG307 = -A307;
const int? MAYBE307 = ();
const int DEF307 = MAYBE307 ?: 0;
const string TEMPLATE307 = string `${A307}-${S307}`;
const int SHIFTED307 = A307 << 2;
const int BITS307 = SHIFTED307 | (B307 & 7) ^ 1;

function run307() returns int {
    string s = string `${F307}${D307}${S307}${LIST307.length()}${MAP307.length()}${TEMPLATE307}${NESTED307.length()}`;
    return s.length() + PICK307 + NEG307 + DEF307 + BITS307;
}

const int A308 = 3;
const int B308 = A308 * 7 + 2;
const int C308 = (B308 - A308) % 5;
const float F308 = <float>B308 / 2.0;
const decimal D308 = 1.5d * 3;
const string S308 = "prefix" + "x";
const boolean FLAG308 = B308 > 10;
const int[] LIST308 = [A308, B308, C308];
const map<int> MAP308 = {a: A308, b: B308};
const map<map<int>> NESTED308 = {x: MAP308, y: {c: C308}};
const int PICK308 = FLAG308 ? A308 : B308;
const int NEG308 = -A308;
const int? MAYBE308 = ();
const int DEF308 = MAYBE308 ?: 0;
const string TEMPLATE308 = string `${A308}-${S308}`;
const int SHIFTED308 = A308 << 2;
const int BITS308 = SHIFTED308 | (B308 & 7) ^ 1;

function run308() returns int {
    string s = string `${F308}${D308}${S308}${LIST308.length()}${MAP308.length()}${TEMPLATE308}${NESTED308.length()}`;
    return s.length() + PICK308 + NEG308 + DEF308 + BITS308;
}

const int A309 = 3;
const int B309 = A309 * 7 + 2;
const int C309 = (B309 - A309) % 5;
const float F309 = <float>B309 / 2.0;
const decimal D309 = 1.5d * 3;
const string S309 = "prefix" + "x";
const boolean FLAG309 = B309 > 10;
const int[] LIST309 = [A309, B309, C309];
const map<int> MAP309 = {a: A309, b: B309};
const map<map<int>> NESTED309 = {x: MAP309, y: {c: C309}};
const int PICK309 = FLAG309 ? A309 : B309;
const int NEG309 = -A309;
const int? MAYBE309 = ();
const int DEF309 = MAYBE309 ?: 0;
const string TEMPLATE309 = string `${A309}-${S309}`;
const int SHIFTED309 = A309 << 2;
const int BITS309 = SHIFTED309 | (B309 & 7) ^ 1;

function run309() returns int {
    string s = string `${F309}${D309}${S309}${LIST309.length()}${MAP309.length()}${TEMPLATE309}${NESTED309.length()}`;
    return s.length() + PICK309 + NEG309 + DEF309 + BITS309;
}

const int A310 = 3;
const int B310 = A310 * 7 + 2;
const int C310 = (B310 - A310) % 5;
const float F310 = <float>B310 / 2.0;
const decimal D310 = 1.5d * 3;
const string S310 = "prefix" + "x";
const boolean FLAG310 = B310 > 10;
const int[] LIST310 = [A310, B310, C310];
const map<int> MAP310 = {a: A310, b: B310};
const map<map<int>> NESTED310 = {x: MAP310, y: {c: C310}};
const int PICK310 = FLAG310 ? A310 : B310;
const int NEG310 = -A310;
const int? MAYBE310 = ();
const int DEF310 = MAYBE310 ?: 0;
const string TEMPLATE310 = string `${A310}-${S310}`;
const int SHIFTED310 = A310 << 2;
const int BITS310 = SHIFTED310 | (B310 & 7) ^ 1;

function run310() returns int {
    string s = string `${F310}${D310}${S310}${LIST310.length()}${MAP310.length()}${TEMPLATE310}${NESTED310.length()}`;
    return s.length() + PICK310 + NEG310 + DEF310 + BITS310;
}

const int A311 = 3;
const int B311 = A311 * 7 + 2;
const int C311 = (B311 - A311) % 5;
const float F311 = <float>B311 / 2.0;
const decimal D311 = 1.5d * 3;
const string S311 = "prefix" + "x";
const boolean FLAG311 = B311 > 10;
const int[] LIST311 = [A311, B311, C311];
const map<int> MAP311 = {a: A311, b: B311};
const map<map<int>> NESTED311 = {x: MAP311, y: {c: C311}};
const int PICK311 = FLAG311 ? A311 : B311;
const int NEG311 = -A311;
const int? MAYBE311 = ();
const int DEF311 = MAYBE311 ?: 0;
const string TEMPLATE311 = string `${A311}-${S311}`;
const int SHIFTED311 = A311 << 2;
const int BITS311 = SHIFTED311 | (B311 & 7) ^ 1;

function run311() returns int {
    string s = string `${F311}${D311}${S311}${LIST311.length()}${MAP311.length()}${TEMPLATE311}${NESTED311.length()}`;
    return s.length() + PICK311 + NEG311 + DEF311 + BITS311;
}

const int A312 = 3;
const int B312 = A312 * 7 + 2;
const int C312 = (B312 - A312) % 5;
const float F312 = <float>B312 / 2.0;
const decimal D312 = 1.5d * 3;
const string S312 = "prefix" + "x";
const boolean FLAG312 = B312 > 10;
const int[] LIST312 = [A312, B312, C312];
const map<int> MAP312 = {a: A312, b: B312};
const map<map<int>> NESTED312 = {x: MAP312, y: {c: C312}};
const int PICK312 = FLAG312 ? A312 : B312;
const int NEG312 = -A312;
const int? MAYBE312 = ();
const int DEF312 = MAYBE312 ?: 0;
const string TEMPLATE312 = string `${A312}-${S312}`;
const int SHIFTED312 = A312 << 2;
const int BITS312 = SHIFTED312 | (B312 & 7) ^ 1;

function run312() returns int {
    string s = string `${F312}${D312}${S312}${LIST312.length()}${MAP312.length()}${TEMPLATE312}${NESTED312.length()}`;
    return s.length() + PICK312 + NEG312 + DEF312 + BITS312;
}

const int A313 = 3;
const int B313 = A313 * 7 + 2;
const int C313 = (B313 - A313) % 5;
const float F313 = <float>B313 / 2.0;
const decimal D313 = 1.5d * 3;
const string S313 = "prefix" + "x";
const boolean FLAG313 = B313 > 10;
const int[] LIST313 = [A313, B313, C313];
const map<int> MAP313 = {a: A313, b: B313};
const map<map<int>> NESTED313 = {x: MAP313, y: {c: C313}};
const int PICK313 = FLAG313 ? A313 : B313;
const int NEG313 = -A313;
const int? MAYBE313 = ();
const int DEF313 = MAYBE313 ?: 0;
const string TEMPLATE313 = string `${A313}-${S313}`;
const int SHIFTED313 = A313 << 2;
const int BITS313 = SHIFTED313 | (B313 & 7) ^ 1;

function run313() returns int {
    string s = string `${F313}${D313}${S313}${LIST313.length()}${MAP313.length()}${TEMPLATE313}${NESTED313.length()}`;
    return s.length() + PICK313 + NEG313 + DEF313 + BITS313;
}

const int A314 = 3;
const int B314 = A314 * 7 + 2;
const int C314 = (B314 - A314) % 5;
const float F314 = <float>B314 / 2.0;
const decimal D314 = 1.5d * 3;
const string S314 = "prefix" + "x";
const boolean FLAG314 = B314 > 10;
const int[] LIST314 = [A314, B314, C314];
const map<int> MAP314 = {a: A314, b: B314};
const map<map<int>> NESTED314 = {x: MAP314, y: {c: C314}};
const int PICK314 = FLAG314 ? A314 : B314;
const int NEG314 = -A314;
const int? MAYBE314 = ();
const int DEF314 = MAYBE314 ?: 0;
const string TEMPLATE314 = string `${A314}-${S314}`;
const int SHIFTED314 = A314 << 2;
const int BITS314 = SHIFTED314 | (B314 & 7) ^ 1;

function run314() returns int {
    string s = string `${F314}${D314}${S314}${LIST314.length()}${MAP314.length()}${TEMPLATE314}${NESTED314.length()}`;
    return s.length() + PICK314 + NEG314 + DEF314 + BITS314;
}

const int A315 = 3;
const int B315 = A315 * 7 + 2;
const int C315 = (B315 - A315) % 5;
const float F315 = <float>B315 / 2.0;
const decimal D315 = 1.5d * 3;
const string S315 = "prefix" + "x";
const boolean FLAG315 = B315 > 10;
const int[] LIST315 = [A315, B315, C315];
const map<int> MAP315 = {a: A315, b: B315};
const map<map<int>> NESTED315 = {x: MAP315, y: {c: C315}};
const int PICK315 = FLAG315 ? A315 : B315;
const int NEG315 = -A315;
const int? MAYBE315 = ();
const int DEF315 = MAYBE315 ?: 0;
const string TEMPLATE315 = string `${A315}-${S315}`;
const int SHIFTED315 = A315 << 2;
const int BITS315 = SHIFTED315 | (B315 & 7) ^ 1;

function run315() returns int {
    string s = string `${F315}${D315}${S315}${LIST315.length()}${MAP315.length()}${TEMPLATE315}${NESTED315.length()}`;
    return s.length() + PICK315 + NEG315 + DEF315 + BITS315;
}

const int A316 = 3;
const int B316 = A316 * 7 + 2;
const int C316 = (B316 - A316) % 5;
const float F316 = <float>B316 / 2.0;
const decimal D316 = 1.5d * 3;
const string S316 = "prefix" + "x";
const boolean FLAG316 = B316 > 10;
const int[] LIST316 = [A316, B316, C316];
const map<int> MAP316 = {a: A316, b: B316};
const map<map<int>> NESTED316 = {x: MAP316, y: {c: C316}};
const int PICK316 = FLAG316 ? A316 : B316;
const int NEG316 = -A316;
const int? MAYBE316 = ();
const int DEF316 = MAYBE316 ?: 0;
const string TEMPLATE316 = string `${A316}-${S316}`;
const int SHIFTED316 = A316 << 2;
const int BITS316 = SHIFTED316 | (B316 & 7) ^ 1;

function run316() returns int {
    string s = string `${F316}${D316}${S316}${LIST316.length()}${MAP316.length()}${TEMPLATE316}${NESTED316.length()}`;
    return s.length() + PICK316 + NEG316 + DEF316 + BITS316;
}

const int A317 = 3;
const int B317 = A317 * 7 + 2;
const int C317 = (B317 - A317) % 5;
const float F317 = <float>B317 / 2.0;
const decimal D317 = 1.5d * 3;
const string S317 = "prefix" + "x";
const boolean FLAG317 = B317 > 10;
const int[] LIST317 = [A317, B317, C317];
const map<int> MAP317 = {a: A317, b: B317};
const map<map<int>> NESTED317 = {x: MAP317, y: {c: C317}};
const int PICK317 = FLAG317 ? A317 : B317;
const int NEG317 = -A317;
const int? MAYBE317 = ();
const int DEF317 = MAYBE317 ?: 0;
const string TEMPLATE317 = string `${A317}-${S317}`;
const int SHIFTED317 = A317 << 2;
const int BITS317 = SHIFTED317 | (B317 & 7) ^ 1;

function run317() returns int {
    string s = string `${F317}${D317}${S317}${LIST317.length()}${MAP317.length()}${TEMPLATE317}${NESTED317.length()}`;
    return s.length() + PICK317 + NEG317 + DEF317 + BITS317;
}

const int A318 = 3;
const int B318 = A318 * 7 + 2;
const int C318 = (B318 - A318) % 5;
const float F318 = <float>B318 / 2.0;
const decimal D318 = 1.5d * 3;
const string S318 = "prefix" + "x";
const boolean FLAG318 = B318 > 10;
const int[] LIST318 = [A318, B318, C318];
const map<int> MAP318 = {a: A318, b: B318};
const map<map<int>> NESTED318 = {x: MAP318, y: {c: C318}};
const int PICK318 = FLAG318 ? A318 : B318;
const int NEG318 = -A318;
const int? MAYBE318 = ();
const int DEF318 = MAYBE318 ?: 0;
const string TEMPLATE318 = string `${A318}-${S318}`;
const int SHIFTED318 = A318 << 2;
const int BITS318 = SHIFTED318 | (B318 & 7) ^ 1;

function run318() returns int {
    string s = string `${F318}${D318}${S318}${LIST318.length()}${MAP318.length()}${TEMPLATE318}${NESTED318.length()}`;
    return s.length() + PICK318 + NEG318 + DEF318 + BITS318;
}

const int A319 = 3;
const int B319 = A319 * 7 + 2;
const int C319 = (B319 - A319) % 5;
const float F319 = <float>B319 / 2.0;
const decimal D319 = 1.5d * 3;
const string S319 = "prefix" + "x";
const boolean FLAG319 = B319 > 10;
const int[] LIST319 = [A319, B319, C319];
const map<int> MAP319 = {a: A319, b: B319};
const map<map<int>> NESTED319 = {x: MAP319, y: {c: C319}};
const int PICK319 = FLAG319 ? A319 : B319;
const int NEG319 = -A319;
const int? MAYBE319 = ();
const int DEF319 = MAYBE319 ?: 0;
const string TEMPLATE319 = string `${A319}-${S319}`;
const int SHIFTED319 = A319 << 2;
const int BITS319 = SHIFTED319 | (B319 & 7) ^ 1;

function run319() returns int {
    string s = string `${F319}${D319}${S319}${LIST319.length()}${MAP319.length()}${TEMPLATE319}${NESTED319.length()}`;
    return s.length() + PICK319 + NEG319 + DEF319 + BITS319;
}

const int A320 = 3;
const int B320 = A320 * 7 + 2;
const int C320 = (B320 - A320) % 5;
const float F320 = <float>B320 / 2.0;
const decimal D320 = 1.5d * 3;
const string S320 = "prefix" + "x";
const boolean FLAG320 = B320 > 10;
const int[] LIST320 = [A320, B320, C320];
const map<int> MAP320 = {a: A320, b: B320};
const map<map<int>> NESTED320 = {x: MAP320, y: {c: C320}};
const int PICK320 = FLAG320 ? A320 : B320;
const int NEG320 = -A320;
const int? MAYBE320 = ();
const int DEF320 = MAYBE320 ?: 0;
const string TEMPLATE320 = string `${A320}-${S320}`;
const int SHIFTED320 = A320 << 2;
const int BITS320 = SHIFTED320 | (B320 & 7) ^ 1;

function run320() returns int {
    string s = string `${F320}${D320}${S320}${LIST320.length()}${MAP320.length()}${TEMPLATE320}${NESTED320.length()}`;
    return s.length() + PICK320 + NEG320 + DEF320 + BITS320;
}

const int A321 = 3;
const int B321 = A321 * 7 + 2;
const int C321 = (B321 - A321) % 5;
const float F321 = <float>B321 / 2.0;
const decimal D321 = 1.5d * 3;
const string S321 = "prefix" + "x";
const boolean FLAG321 = B321 > 10;
const int[] LIST321 = [A321, B321, C321];
const map<int> MAP321 = {a: A321, b: B321};
const map<map<int>> NESTED321 = {x: MAP321, y: {c: C321}};
const int PICK321 = FLAG321 ? A321 : B321;
const int NEG321 = -A321;
const int? MAYBE321 = ();
const int DEF321 = MAYBE321 ?: 0;
const string TEMPLATE321 = string `${A321}-${S321}`;
const int SHIFTED321 = A321 << 2;
const int BITS321 = SHIFTED321 | (B321 & 7) ^ 1;

function run321() returns int {
    string s = string `${F321}${D321}${S321}${LIST321.length()}${MAP321.length()}${TEMPLATE321}${NESTED321.length()}`;
    return s.length() + PICK321 + NEG321 + DEF321 + BITS321;
}

const int A322 = 3;
const int B322 = A322 * 7 + 2;
const int C322 = (B322 - A322) % 5;
const float F322 = <float>B322 / 2.0;
const decimal D322 = 1.5d * 3;
const string S322 = "prefix" + "x";
const boolean FLAG322 = B322 > 10;
const int[] LIST322 = [A322, B322, C322];
const map<int> MAP322 = {a: A322, b: B322};
const map<map<int>> NESTED322 = {x: MAP322, y: {c: C322}};
const int PICK322 = FLAG322 ? A322 : B322;
const int NEG322 = -A322;
const int? MAYBE322 = ();
const int DEF322 = MAYBE322 ?: 0;
const string TEMPLATE322 = string `${A322}-${S322}`;
const int SHIFTED322 = A322 << 2;
const int BITS322 = SHIFTED322 | (B322 & 7) ^ 1;

function run322() returns int {
    string s = string `${F322}${D322}${S322}${LIST322.length()}${MAP322.length()}${TEMPLATE322}${NESTED322.length()}`;
    return s.length() + PICK322 + NEG322 + DEF322 + BITS322;
}

const int A323 = 3;
const int B323 = A323 * 7 + 2;
const int C323 = (B323 - A323) % 5;
const float F323 = <float>B323 / 2.0;
const decimal D323 = 1.5d * 3;
const string S323 = "prefix" + "x";
const boolean FLAG323 = B323 > 10;
const int[] LIST323 = [A323, B323, C323];
const map<int> MAP323 = {a: A323, b: B323};
const map<map<int>> NESTED323 = {x: MAP323, y: {c: C323}};
const int PICK323 = FLAG323 ? A323 : B323;
const int NEG323 = -A323;
const int? MAYBE323 = ();
const int DEF323 = MAYBE323 ?: 0;
const string TEMPLATE323 = string `${A323}-${S323}`;
const int SHIFTED323 = A323 << 2;
const int BITS323 = SHIFTED323 | (B323 & 7) ^ 1;

function run323() returns int {
    string s = string `${F323}${D323}${S323}${LIST323.length()}${MAP323.length()}${TEMPLATE323}${NESTED323.length()}`;
    return s.length() + PICK323 + NEG323 + DEF323 + BITS323;
}

const int A324 = 3;
const int B324 = A324 * 7 + 2;
const int C324 = (B324 - A324) % 5;
const float F324 = <float>B324 / 2.0;
const decimal D324 = 1.5d * 3;
const string S324 = "prefix" + "x";
const boolean FLAG324 = B324 > 10;
const int[] LIST324 = [A324, B324, C324];
const map<int> MAP324 = {a: A324, b: B324};
const map<map<int>> NESTED324 = {x: MAP324, y: {c: C324}};
const int PICK324 = FLAG324 ? A324 : B324;
const int NEG324 = -A324;
const int? MAYBE324 = ();
const int DEF324 = MAYBE324 ?: 0;
const string TEMPLATE324 = string `${A324}-${S324}`;
const int SHIFTED324 = A324 << 2;
const int BITS324 = SHIFTED324 | (B324 & 7) ^ 1;

function run324() returns int {
    string s = string `${F324}${D324}${S324}${LIST324.length()}${MAP324.length()}${TEMPLATE324}${NESTED324.length()}`;
    return s.length() + PICK324 + NEG324 + DEF324 + BITS324;
}

const int A325 = 3;
const int B325 = A325 * 7 + 2;
const int C325 = (B325 - A325) % 5;
const float F325 = <float>B325 / 2.0;
const decimal D325 = 1.5d * 3;
const string S325 = "prefix" + "x";
const boolean FLAG325 = B325 > 10;
const int[] LIST325 = [A325, B325, C325];
const map<int> MAP325 = {a: A325, b: B325};
const map<map<int>> NESTED325 = {x: MAP325, y: {c: C325}};
const int PICK325 = FLAG325 ? A325 : B325;
const int NEG325 = -A325;
const int? MAYBE325 = ();
const int DEF325 = MAYBE325 ?: 0;
const string TEMPLATE325 = string `${A325}-${S325}`;
const int SHIFTED325 = A325 << 2;
const int BITS325 = SHIFTED325 | (B325 & 7) ^ 1;

function run325() returns int {
    string s = string `${F325}${D325}${S325}${LIST325.length()}${MAP325.length()}${TEMPLATE325}${NESTED325.length()}`;
    return s.length() + PICK325 + NEG325 + DEF325 + BITS325;
}

const int A326 = 3;
const int B326 = A326 * 7 + 2;
const int C326 = (B326 - A326) % 5;
const float F326 = <float>B326 / 2.0;
const decimal D326 = 1.5d * 3;
const string S326 = "prefix" + "x";
const boolean FLAG326 = B326 > 10;
const int[] LIST326 = [A326, B326, C326];
const map<int> MAP326 = {a: A326, b: B326};
const map<map<int>> NESTED326 = {x: MAP326, y: {c: C326}};
const int PICK326 = FLAG326 ? A326 : B326;
const int NEG326 = -A326;
const int? MAYBE326 = ();
const int DEF326 = MAYBE326 ?: 0;
const string TEMPLATE326 = string `${A326}-${S326}`;
const int SHIFTED326 = A326 << 2;
const int BITS326 = SHIFTED326 | (B326 & 7) ^ 1;

function run326() returns int {
    string s = string `${F326}${D326}${S326}${LIST326.length()}${MAP326.length()}${TEMPLATE326}${NESTED326.length()}`;
    return s.length() + PICK326 + NEG326 + DEF326 + BITS326;
}

const int A327 = 3;
const int B327 = A327 * 7 + 2;
const int C327 = (B327 - A327) % 5;
const float F327 = <float>B327 / 2.0;
const decimal D327 = 1.5d * 3;
const string S327 = "prefix" + "x";
const boolean FLAG327 = B327 > 10;
const int[] LIST327 = [A327, B327, C327];
const map<int> MAP327 = {a: A327, b: B327};
const map<map<int>> NESTED327 = {x: MAP327, y: {c: C327}};
const int PICK327 = FLAG327 ? A327 : B327;
const int NEG327 = -A327;
const int? MAYBE327 = ();
const int DEF327 = MAYBE327 ?: 0;
const string TEMPLATE327 = string `${A327}-${S327}`;
const int SHIFTED327 = A327 << 2;
const int BITS327 = SHIFTED327 | (B327 & 7) ^ 1;

function run327() returns int {
    string s = string `${F327}${D327}${S327}${LIST327.length()}${MAP327.length()}${TEMPLATE327}${NESTED327.length()}`;
    return s.length() + PICK327 + NEG327 + DEF327 + BITS327;
}

const int A328 = 3;
const int B328 = A328 * 7 + 2;
const int C328 = (B328 - A328) % 5;
const float F328 = <float>B328 / 2.0;
const decimal D328 = 1.5d * 3;
const string S328 = "prefix" + "x";
const boolean FLAG328 = B328 > 10;
const int[] LIST328 = [A328, B328, C328];
const map<int> MAP328 = {a: A328, b: B328};
const map<map<int>> NESTED328 = {x: MAP328, y: {c: C328}};
const int PICK328 = FLAG328 ? A328 : B328;
const int NEG328 = -A328;
const int? MAYBE328 = ();
const int DEF328 = MAYBE328 ?: 0;
const string TEMPLATE328 = string `${A328}-${S328}`;
const int SHIFTED328 = A328 << 2;
const int BITS328 = SHIFTED328 | (B328 & 7) ^ 1;

function run328() returns int {
    string s = string `${F328}${D328}${S328}${LIST328.length()}${MAP328.length()}${TEMPLATE328}${NESTED328.length()}`;
    return s.length() + PICK328 + NEG328 + DEF328 + BITS328;
}

const int A329 = 3;
const int B329 = A329 * 7 + 2;
const int C329 = (B329 - A329) % 5;
const float F329 = <float>B329 / 2.0;
const decimal D329 = 1.5d * 3;
const string S329 = "prefix" + "x";
const boolean FLAG329 = B329 > 10;
const int[] LIST329 = [A329, B329, C329];
const map<int> MAP329 = {a: A329, b: B329};
const map<map<int>> NESTED329 = {x: MAP329, y: {c: C329}};
const int PICK329 = FLAG329 ? A329 : B329;
const int NEG329 = -A329;
const int? MAYBE329 = ();
const int DEF329 = MAYBE329 ?: 0;
const string TEMPLATE329 = string `${A329}-${S329}`;
const int SHIFTED329 = A329 << 2;
const int BITS329 = SHIFTED329 | (B329 & 7) ^ 1;

function run329() returns int {
    string s = string `${F329}${D329}${S329}${LIST329.length()}${MAP329.length()}${TEMPLATE329}${NESTED329.length()}`;
    return s.length() + PICK329 + NEG329 + DEF329 + BITS329;
}

const int A330 = 3;
const int B330 = A330 * 7 + 2;
const int C330 = (B330 - A330) % 5;
const float F330 = <float>B330 / 2.0;
const decimal D330 = 1.5d * 3;
const string S330 = "prefix" + "x";
const boolean FLAG330 = B330 > 10;
const int[] LIST330 = [A330, B330, C330];
const map<int> MAP330 = {a: A330, b: B330};
const map<map<int>> NESTED330 = {x: MAP330, y: {c: C330}};
const int PICK330 = FLAG330 ? A330 : B330;
const int NEG330 = -A330;
const int? MAYBE330 = ();
const int DEF330 = MAYBE330 ?: 0;
const string TEMPLATE330 = string `${A330}-${S330}`;
const int SHIFTED330 = A330 << 2;
const int BITS330 = SHIFTED330 | (B330 & 7) ^ 1;

function run330() returns int {
    string s = string `${F330}${D330}${S330}${LIST330.length()}${MAP330.length()}${TEMPLATE330}${NESTED330.length()}`;
    return s.length() + PICK330 + NEG330 + DEF330 + BITS330;
}

const int A331 = 3;
const int B331 = A331 * 7 + 2;
const int C331 = (B331 - A331) % 5;
const float F331 = <float>B331 / 2.0;
const decimal D331 = 1.5d * 3;
const string S331 = "prefix" + "x";
const boolean FLAG331 = B331 > 10;
const int[] LIST331 = [A331, B331, C331];
const map<int> MAP331 = {a: A331, b: B331};
const map<map<int>> NESTED331 = {x: MAP331, y: {c: C331}};
const int PICK331 = FLAG331 ? A331 : B331;
const int NEG331 = -A331;
const int? MAYBE331 = ();
const int DEF331 = MAYBE331 ?: 0;
const string TEMPLATE331 = string `${A331}-${S331}`;
const int SHIFTED331 = A331 << 2;
const int BITS331 = SHIFTED331 | (B331 & 7) ^ 1;

function run331() returns int {
    string s = string `${F331}${D331}${S331}${LIST331.length()}${MAP331.length()}${TEMPLATE331}${NESTED331.length()}`;
    return s.length() + PICK331 + NEG331 + DEF331 + BITS331;
}

const int A332 = 3;
const int B332 = A332 * 7 + 2;
const int C332 = (B332 - A332) % 5;
const float F332 = <float>B332 / 2.0;
const decimal D332 = 1.5d * 3;
const string S332 = "prefix" + "x";
const boolean FLAG332 = B332 > 10;
const int[] LIST332 = [A332, B332, C332];
const map<int> MAP332 = {a: A332, b: B332};
const map<map<int>> NESTED332 = {x: MAP332, y: {c: C332}};
const int PICK332 = FLAG332 ? A332 : B332;
const int NEG332 = -A332;
const int? MAYBE332 = ();
const int DEF332 = MAYBE332 ?: 0;
const string TEMPLATE332 = string `${A332}-${S332}`;
const int SHIFTED332 = A332 << 2;
const int BITS332 = SHIFTED332 | (B332 & 7) ^ 1;

function run332() returns int {
    string s = string `${F332}${D332}${S332}${LIST332.length()}${MAP332.length()}${TEMPLATE332}${NESTED332.length()}`;
    return s.length() + PICK332 + NEG332 + DEF332 + BITS332;
}

const int A333 = 3;
const int B333 = A333 * 7 + 2;
const int C333 = (B333 - A333) % 5;
const float F333 = <float>B333 / 2.0;
const decimal D333 = 1.5d * 3;
const string S333 = "prefix" + "x";
const boolean FLAG333 = B333 > 10;
const int[] LIST333 = [A333, B333, C333];
const map<int> MAP333 = {a: A333, b: B333};
const map<map<int>> NESTED333 = {x: MAP333, y: {c: C333}};
const int PICK333 = FLAG333 ? A333 : B333;
const int NEG333 = -A333;
const int? MAYBE333 = ();
const int DEF333 = MAYBE333 ?: 0;
const string TEMPLATE333 = string `${A333}-${S333}`;
const int SHIFTED333 = A333 << 2;
const int BITS333 = SHIFTED333 | (B333 & 7) ^ 1;

function run333() returns int {
    string s = string `${F333}${D333}${S333}${LIST333.length()}${MAP333.length()}${TEMPLATE333}${NESTED333.length()}`;
    return s.length() + PICK333 + NEG333 + DEF333 + BITS333;
}

const int A334 = 3;
const int B334 = A334 * 7 + 2;
const int C334 = (B334 - A334) % 5;
const float F334 = <float>B334 / 2.0;
const decimal D334 = 1.5d * 3;
const string S334 = "prefix" + "x";
const boolean FLAG334 = B334 > 10;
const int[] LIST334 = [A334, B334, C334];
const map<int> MAP334 = {a: A334, b: B334};
const map<map<int>> NESTED334 = {x: MAP334, y: {c: C334}};
const int PICK334 = FLAG334 ? A334 : B334;
const int NEG334 = -A334;
const int? MAYBE334 = ();
const int DEF334 = MAYBE334 ?: 0;
const string TEMPLATE334 = string `${A334}-${S334}`;
const int SHIFTED334 = A334 << 2;
const int BITS334 = SHIFTED334 | (B334 & 7) ^ 1;

function run334() returns int {
    string s = string `${F334}${D334}${S334}${LIST334.length()}${MAP334.length()}${TEMPLATE334}${NESTED334.length()}`;
    return s.length() + PICK334 + NEG334 + DEF334 + BITS334;
}

const int A335 = 3;
const int B335 = A335 * 7 + 2;
const int C335 = (B335 - A335) % 5;
const float F335 = <float>B335 / 2.0;
const decimal D335 = 1.5d * 3;
const string S335 = "prefix" + "x";
const boolean FLAG335 = B335 > 10;
const int[] LIST335 = [A335, B335, C335];
const map<int> MAP335 = {a: A335, b: B335};
const map<map<int>> NESTED335 = {x: MAP335, y: {c: C335}};
const int PICK335 = FLAG335 ? A335 : B335;
const int NEG335 = -A335;
const int? MAYBE335 = ();
const int DEF335 = MAYBE335 ?: 0;
const string TEMPLATE335 = string `${A335}-${S335}`;
const int SHIFTED335 = A335 << 2;
const int BITS335 = SHIFTED335 | (B335 & 7) ^ 1;

function run335() returns int {
    string s = string `${F335}${D335}${S335}${LIST335.length()}${MAP335.length()}${TEMPLATE335}${NESTED335.length()}`;
    return s.length() + PICK335 + NEG335 + DEF335 + BITS335;
}

const int A336 = 3;
const int B336 = A336 * 7 + 2;
const int C336 = (B336 - A336) % 5;
const float F336 = <float>B336 / 2.0;
const decimal D336 = 1.5d * 3;
const string S336 = "prefix" + "x";
const boolean FLAG336 = B336 > 10;
const int[] LIST336 = [A336, B336, C336];
const map<int> MAP336 = {a: A336, b: B336};
const map<map<int>> NESTED336 = {x: MAP336, y: {c: C336}};
const int PICK336 = FLAG336 ? A336 : B336;
const int NEG336 = -A336;
const int? MAYBE336 = ();
const int DEF336 = MAYBE336 ?: 0;
const string TEMPLATE336 = string `${A336}-${S336}`;
const int SHIFTED336 = A336 << 2;
const int BITS336 = SHIFTED336 | (B336 & 7) ^ 1;

function run336() returns int {
    string s = string `${F336}${D336}${S336}${LIST336.length()}${MAP336.length()}${TEMPLATE336}${NESTED336.length()}`;
    return s.length() + PICK336 + NEG336 + DEF336 + BITS336;
}

const int A337 = 3;
const int B337 = A337 * 7 + 2;
const int C337 = (B337 - A337) % 5;
const float F337 = <float>B337 / 2.0;
const decimal D337 = 1.5d * 3;
const string S337 = "prefix" + "x";
const boolean FLAG337 = B337 > 10;
const int[] LIST337 = [A337, B337, C337];
const map<int> MAP337 = {a: A337, b: B337};
const map<map<int>> NESTED337 = {x: MAP337, y: {c: C337}};
const int PICK337 = FLAG337 ? A337 : B337;
const int NEG337 = -A337;
const int? MAYBE337 = ();
const int DEF337 = MAYBE337 ?: 0;
const string TEMPLATE337 = string `${A337}-${S337}`;
const int SHIFTED337 = A337 << 2;
const int BITS337 = SHIFTED337 | (B337 & 7) ^ 1;

function run337() returns int {
    string s = string `${F337}${D337}${S337}${LIST337.length()}${MAP337.length()}${TEMPLATE337}${NESTED337.length()}`;
    return s.length() + PICK337 + NEG337 + DEF337 + BITS337;
}

const int A338 = 3;
const int B338 = A338 * 7 + 2;
const int C338 = (B338 - A338) % 5;
const float F338 = <float>B338 / 2.0;
const decimal D338 = 1.5d * 3;
const string S338 = "prefix" + "x";
const boolean FLAG338 = B338 > 10;
const int[] LIST338 = [A338, B338, C338];
const map<int> MAP338 = {a: A338, b: B338};
const map<map<int>> NESTED338 = {x: MAP338, y: {c: C338}};
const int PICK338 = FLAG338 ? A338 : B338;
const int NEG338 = -A338;
const int? MAYBE338 = ();
const int DEF338 = MAYBE338 ?: 0;
const string TEMPLATE338 = string `${A338}-${S338}`;
const int SHIFTED338 = A338 << 2;
const int BITS338 = SHIFTED338 | (B338 & 7) ^ 1;

function run338() returns int {
    string s = string `${F338}${D338}${S338}${LIST338.length()}${MAP338.length()}${TEMPLATE338}${NESTED338.length()}`;
    return s.length() + PICK338 + NEG338 + DEF338 + BITS338;
}

const int A339 = 3;
const int B339 = A339 * 7 + 2;
const int C339 = (B339 - A339) % 5;
const float F339 = <float>B339 / 2.0;
const decimal D339 = 1.5d * 3;
const string S339 = "prefix" + "x";
const boolean FLAG339 = B339 > 10;
const int[] LIST339 = [A339, B339, C339];
const map<int> MAP339 = {a: A339, b: B339};
const map<map<int>> NESTED339 = {x: MAP339, y: {c: C339}};
const int PICK339 = FLAG339 ? A339 : B339;
const int NEG339 = -A339;
const int? MAYBE339 = ();
const int DEF339 = MAYBE339 ?: 0;
const string TEMPLATE339 = string `${A339}-${S339}`;
const int SHIFTED339 = A339 << 2;
const int BITS339 = SHIFTED339 | (B339 & 7) ^ 1;

function run339() returns int {
    string s = string `${F339}${D339}${S339}${LIST339.length()}${MAP339.length()}${TEMPLATE339}${NESTED339.length()}`;
    return s.length() + PICK339 + NEG339 + DEF339 + BITS339;
}

const int A340 = 3;
const int B340 = A340 * 7 + 2;
const int C340 = (B340 - A340) % 5;
const float F340 = <float>B340 / 2.0;
const decimal D340 = 1.5d * 3;
const string S340 = "prefix" + "x";
const boolean FLAG340 = B340 > 10;
const int[] LIST340 = [A340, B340, C340];
const map<int> MAP340 = {a: A340, b: B340};
const map<map<int>> NESTED340 = {x: MAP340, y: {c: C340}};
const int PICK340 = FLAG340 ? A340 : B340;
const int NEG340 = -A340;
const int? MAYBE340 = ();
const int DEF340 = MAYBE340 ?: 0;
const string TEMPLATE340 = string `${A340}-${S340}`;
const int SHIFTED340 = A340 << 2;
const int BITS340 = SHIFTED340 | (B340 & 7) ^ 1;

function run340() returns int {
    string s = string `${F340}${D340}${S340}${LIST340.length()}${MAP340.length()}${TEMPLATE340}${NESTED340.length()}`;
    return s.length() + PICK340 + NEG340 + DEF340 + BITS340;
}

const int A341 = 3;
const int B341 = A341 * 7 + 2;
const int C341 = (B341 - A341) % 5;
const float F341 = <float>B341 / 2.0;
const decimal D341 = 1.5d * 3;
const string S341 = "prefix" + "x";
const boolean FLAG341 = B341 > 10;
const int[] LIST341 = [A341, B341, C341];
const map<int> MAP341 = {a: A341, b: B341};
const map<map<int>> NESTED341 = {x: MAP341, y: {c: C341}};
const int PICK341 = FLAG341 ? A341 : B341;
const int NEG341 = -A341;
const int? MAYBE341 = ();
const int DEF341 = MAYBE341 ?: 0;
const string TEMPLATE341 = string `${A341}-${S341}`;
const int SHIFTED341 = A341 << 2;
const int BITS341 = SHIFTED341 | (B341 & 7) ^ 1;

function run341() returns int {
    string s = string `${F341}${D341}${S341}${LIST341.length()}${MAP341.length()}${TEMPLATE341}${NESTED341.length()}`;
    return s.length() + PICK341 + NEG341 + DEF341 + BITS341;
}

const int A342 = 3;
const int B342 = A342 * 7 + 2;
const int C342 = (B342 - A342) % 5;
const float F342 = <float>B342 / 2.0;
const decimal D342 = 1.5d * 3;
const string S342 = "prefix" + "x";
const boolean FLAG342 = B342 > 10;
const int[] LIST342 = [A342, B342, C342];
const map<int> MAP342 = {a: A342, b: B342};
const map<map<int>> NESTED342 = {x: MAP342, y: {c: C342}};
const int PICK342 = FLAG342 ? A342 : B342;
const int NEG342 = -A342;
const int? MAYBE342 = ();
const int DEF342 = MAYBE342 ?: 0;
const string TEMPLATE342 = string `${A342}-${S342}`;
const int SHIFTED342 = A342 << 2;
const int BITS342 = SHIFTED342 | (B342 & 7) ^ 1;

function run342() returns int {
    string s = string `${F342}${D342}${S342}${LIST342.length()}${MAP342.length()}${TEMPLATE342}${NESTED342.length()}`;
    return s.length() + PICK342 + NEG342 + DEF342 + BITS342;
}

const int A343 = 3;
const int B343 = A343 * 7 + 2;
const int C343 = (B343 - A343) % 5;
const float F343 = <float>B343 / 2.0;
const decimal D343 = 1.5d * 3;
const string S343 = "prefix" + "x";
const boolean FLAG343 = B343 > 10;
const int[] LIST343 = [A343, B343, C343];
const map<int> MAP343 = {a: A343, b: B343};
const map<map<int>> NESTED343 = {x: MAP343, y: {c: C343}};
const int PICK343 = FLAG343 ? A343 : B343;
const int NEG343 = -A343;
const int? MAYBE343 = ();
const int DEF343 = MAYBE343 ?: 0;
const string TEMPLATE343 = string `${A343}-${S343}`;
const int SHIFTED343 = A343 << 2;
const int BITS343 = SHIFTED343 | (B343 & 7) ^ 1;

function run343() returns int {
    string s = string `${F343}${D343}${S343}${LIST343.length()}${MAP343.length()}${TEMPLATE343}${NESTED343.length()}`;
    return s.length() + PICK343 + NEG343 + DEF343 + BITS343;
}

const int A344 = 3;
const int B344 = A344 * 7 + 2;
const int C344 = (B344 - A344) % 5;
const float F344 = <float>B344 / 2.0;
const decimal D344 = 1.5d * 3;
const string S344 = "prefix" + "x";
const boolean FLAG344 = B344 > 10;
const int[] LIST344 = [A344, B344, C344];
const map<int> MAP344 = {a: A344, b: B344};
const map<map<int>> NESTED344 = {x: MAP344, y: {c: C344}};
const int PICK344 = FLAG344 ? A344 : B344;
const int NEG344 = -A344;
const int? MAYBE344 = ();
const int DEF344 = MAYBE344 ?: 0;
const string TEMPLATE344 = string `${A344}-${S344}`;
const int SHIFTED344 = A344 << 2;
const int BITS344 = SHIFTED344 | (B344 & 7) ^ 1;

function run344() returns int {
    string s = string `${F344}${D344}${S344}${LIST344.length()}${MAP344.length()}${TEMPLATE344}${NESTED344.length()}`;
    return s.length() + PICK344 + NEG344 + DEF344 + BITS344;
}

const int A345 = 3;
const int B345 = A345 * 7 + 2;
const int C345 = (B345 - A345) % 5;
const float F345 = <float>B345 / 2.0;
const decimal D345 = 1.5d * 3;
const string S345 = "prefix" + "x";
const boolean FLAG345 = B345 > 10;
const int[] LIST345 = [A345, B345, C345];
const map<int> MAP345 = {a: A345, b: B345};
const map<map<int>> NESTED345 = {x: MAP345, y: {c: C345}};
const int PICK345 = FLAG345 ? A345 : B345;
const int NEG345 = -A345;
const int? MAYBE345 = ();
const int DEF345 = MAYBE345 ?: 0;
const string TEMPLATE345 = string `${A345}-${S345}`;
const int SHIFTED345 = A345 << 2;
const int BITS345 = SHIFTED345 | (B345 & 7) ^ 1;

function run345() returns int {
    string s = string `${F345}${D345}${S345}${LIST345.length()}${MAP345.length()}${TEMPLATE345}${NESTED345.length()}`;
    return s.length() + PICK345 + NEG345 + DEF345 + BITS345;
}

const int A346 = 3;
const int B346 = A346 * 7 + 2;
const int C346 = (B346 - A346) % 5;
const float F346 = <float>B346 / 2.0;
const decimal D346 = 1.5d * 3;
const string S346 = "prefix" + "x";
const boolean FLAG346 = B346 > 10;
const int[] LIST346 = [A346, B346, C346];
const map<int> MAP346 = {a: A346, b: B346};
const map<map<int>> NESTED346 = {x: MAP346, y: {c: C346}};
const int PICK346 = FLAG346 ? A346 : B346;
const int NEG346 = -A346;
const int? MAYBE346 = ();
const int DEF346 = MAYBE346 ?: 0;
const string TEMPLATE346 = string `${A346}-${S346}`;
const int SHIFTED346 = A346 << 2;
const int BITS346 = SHIFTED346 | (B346 & 7) ^ 1;

function run346() returns int {
    string s = string `${F346}${D346}${S346}${LIST346.length()}${MAP346.length()}${TEMPLATE346}${NESTED346.length()}`;
    return s.length() + PICK346 + NEG346 + DEF346 + BITS346;
}

const int A347 = 3;
const int B347 = A347 * 7 + 2;
const int C347 = (B347 - A347) % 5;
const float F347 = <float>B347 / 2.0;
const decimal D347 = 1.5d * 3;
const string S347 = "prefix" + "x";
const boolean FLAG347 = B347 > 10;
const int[] LIST347 = [A347, B347, C347];
const map<int> MAP347 = {a: A347, b: B347};
const map<map<int>> NESTED347 = {x: MAP347, y: {c: C347}};
const int PICK347 = FLAG347 ? A347 : B347;
const int NEG347 = -A347;
const int? MAYBE347 = ();
const int DEF347 = MAYBE347 ?: 0;
const string TEMPLATE347 = string `${A347}-${S347}`;
const int SHIFTED347 = A347 << 2;
const int BITS347 = SHIFTED347 | (B347 & 7) ^ 1;

function run347() returns int {
    string s = string `${F347}${D347}${S347}${LIST347.length()}${MAP347.length()}${TEMPLATE347}${NESTED347.length()}`;
    return s.length() + PICK347 + NEG347 + DEF347 + BITS347;
}

const int A348 = 3;
const int B348 = A348 * 7 + 2;
const int C348 = (B348 - A348) % 5;
const float F348 = <float>B348 / 2.0;
const decimal D348 = 1.5d * 3;
const string S348 = "prefix" + "x";
const boolean FLAG348 = B348 > 10;
const int[] LIST348 = [A348, B348, C348];
const map<int> MAP348 = {a: A348, b: B348};
const map<map<int>> NESTED348 = {x: MAP348, y: {c: C348}};
const int PICK348 = FLAG348 ? A348 : B348;
const int NEG348 = -A348;
const int? MAYBE348 = ();
const int DEF348 = MAYBE348 ?: 0;
const string TEMPLATE348 = string `${A348}-${S348}`;
const int SHIFTED348 = A348 << 2;
const int BITS348 = SHIFTED348 | (B348 & 7) ^ 1;

function run348() returns int {
    string s = string `${F348}${D348}${S348}${LIST348.length()}${MAP348.length()}${TEMPLATE348}${NESTED348.length()}`;
    return s.length() + PICK348 + NEG348 + DEF348 + BITS348;
}

const int A349 = 3;
const int B349 = A349 * 7 + 2;
const int C349 = (B349 - A349) % 5;
const float F349 = <float>B349 / 2.0;
const decimal D349 = 1.5d * 3;
const string S349 = "prefix" + "x";
const boolean FLAG349 = B349 > 10;
const int[] LIST349 = [A349, B349, C349];
const map<int> MAP349 = {a: A349, b: B349};
const map<map<int>> NESTED349 = {x: MAP349, y: {c: C349}};
const int PICK349 = FLAG349 ? A349 : B349;
const int NEG349 = -A349;
const int? MAYBE349 = ();
const int DEF349 = MAYBE349 ?: 0;
const string TEMPLATE349 = string `${A349}-${S349}`;
const int SHIFTED349 = A349 << 2;
const int BITS349 = SHIFTED349 | (B349 & 7) ^ 1;

function run349() returns int {
    string s = string `${F349}${D349}${S349}${LIST349.length()}${MAP349.length()}${TEMPLATE349}${NESTED349.length()}`;
    return s.length() + PICK349 + NEG349 + DEF349 + BITS349;
}

const int A350 = 3;
const int B350 = A350 * 7 + 2;
const int C350 = (B350 - A350) % 5;
const float F350 = <float>B350 / 2.0;
const decimal D350 = 1.5d * 3;
const string S350 = "prefix" + "x";
const boolean FLAG350 = B350 > 10;
const int[] LIST350 = [A350, B350, C350];
const map<int> MAP350 = {a: A350, b: B350};
const map<map<int>> NESTED350 = {x: MAP350, y: {c: C350}};
const int PICK350 = FLAG350 ? A350 : B350;
const int NEG350 = -A350;
const int? MAYBE350 = ();
const int DEF350 = MAYBE350 ?: 0;
const string TEMPLATE350 = string `${A350}-${S350}`;
const int SHIFTED350 = A350 << 2;
const int BITS350 = SHIFTED350 | (B350 & 7) ^ 1;

function run350() returns int {
    string s = string `${F350}${D350}${S350}${LIST350.length()}${MAP350.length()}${TEMPLATE350}${NESTED350.length()}`;
    return s.length() + PICK350 + NEG350 + DEF350 + BITS350;
}

const int A351 = 3;
const int B351 = A351 * 7 + 2;
const int C351 = (B351 - A351) % 5;
const float F351 = <float>B351 / 2.0;
const decimal D351 = 1.5d * 3;
const string S351 = "prefix" + "x";
const boolean FLAG351 = B351 > 10;
const int[] LIST351 = [A351, B351, C351];
const map<int> MAP351 = {a: A351, b: B351};
const map<map<int>> NESTED351 = {x: MAP351, y: {c: C351}};
const int PICK351 = FLAG351 ? A351 : B351;
const int NEG351 = -A351;
const int? MAYBE351 = ();
const int DEF351 = MAYBE351 ?: 0;
const string TEMPLATE351 = string `${A351}-${S351}`;
const int SHIFTED351 = A351 << 2;
const int BITS351 = SHIFTED351 | (B351 & 7) ^ 1;

function run351() returns int {
    string s = string `${F351}${D351}${S351}${LIST351.length()}${MAP351.length()}${TEMPLATE351}${NESTED351.length()}`;
    return s.length() + PICK351 + NEG351 + DEF351 + BITS351;
}

const int A352 = 3;
const int B352 = A352 * 7 + 2;
const int C352 = (B352 - A352) % 5;
const float F352 = <float>B352 / 2.0;
const decimal D352 = 1.5d * 3;
const string S352 = "prefix" + "x";
const boolean FLAG352 = B352 > 10;
const int[] LIST352 = [A352, B352, C352];
const map<int> MAP352 = {a: A352, b: B352};
const map<map<int>> NESTED352 = {x: MAP352, y: {c: C352}};
const int PICK352 = FLAG352 ? A352 : B352;
const int NEG352 = -A352;
const int? MAYBE352 = ();
const int DEF352 = MAYBE352 ?: 0;
const string TEMPLATE352 = string `${A352}-${S352}`;
const int SHIFTED352 = A352 << 2;
const int BITS352 = SHIFTED352 | (B352 & 7) ^ 1;

function run352() returns int {
    string s = string `${F352}${D352}${S352}${LIST352.length()}${MAP352.length()}${TEMPLATE352}${NESTED352.length()}`;
    return s.length() + PICK352 + NEG352 + DEF352 + BITS352;
}

const int A353 = 3;
const int B353 = A353 * 7 + 2;
const int C353 = (B353 - A353) % 5;
const float F353 = <float>B353 / 2.0;
const decimal D353 = 1.5d * 3;
const string S353 = "prefix" + "x";
const boolean FLAG353 = B353 > 10;
const int[] LIST353 = [A353, B353, C353];
const map<int> MAP353 = {a: A353, b: B353};
const map<map<int>> NESTED353 = {x: MAP353, y: {c: C353}};
const int PICK353 = FLAG353 ? A353 : B353;
const int NEG353 = -A353;
const int? MAYBE353 = ();
const int DEF353 = MAYBE353 ?: 0;
const string TEMPLATE353 = string `${A353}-${S353}`;
const int SHIFTED353 = A353 << 2;
const int BITS353 = SHIFTED353 | (B353 & 7) ^ 1;

function run353() returns int {
    string s = string `${F353}${D353}${S353}${LIST353.length()}${MAP353.length()}${TEMPLATE353}${NESTED353.length()}`;
    return s.length() + PICK353 + NEG353 + DEF353 + BITS353;
}

const int A354 = 3;
const int B354 = A354 * 7 + 2;
const int C354 = (B354 - A354) % 5;
const float F354 = <float>B354 / 2.0;
const decimal D354 = 1.5d * 3;
const string S354 = "prefix" + "x";
const boolean FLAG354 = B354 > 10;
const int[] LIST354 = [A354, B354, C354];
const map<int> MAP354 = {a: A354, b: B354};
const map<map<int>> NESTED354 = {x: MAP354, y: {c: C354}};
const int PICK354 = FLAG354 ? A354 : B354;
const int NEG354 = -A354;
const int? MAYBE354 = ();
const int DEF354 = MAYBE354 ?: 0;
const string TEMPLATE354 = string `${A354}-${S354}`;
const int SHIFTED354 = A354 << 2;
const int BITS354 = SHIFTED354 | (B354 & 7) ^ 1;

function run354() returns int {
    string s = string `${F354}${D354}${S354}${LIST354.length()}${MAP354.length()}${TEMPLATE354}${NESTED354.length()}`;
    return s.length() + PICK354 + NEG354 + DEF354 + BITS354;
}

const int A355 = 3;
const int B355 = A355 * 7 + 2;
const int C355 = (B355 - A355) % 5;
const float F355 = <float>B355 / 2.0;
const decimal D355 = 1.5d * 3;
const string S355 = "prefix" + "x";
const boolean FLAG355 = B355 > 10;
const int[] LIST355 = [A355, B355, C355];
const map<int> MAP355 = {a: A355, b: B355};
const map<map<int>> NESTED355 = {x: MAP355, y: {c: C355}};
const int PICK355 = FLAG355 ? A355 : B355;
const int NEG355 = -A355;
const int? MAYBE355 = ();
const int DEF355 = MAYBE355 ?: 0;
const string TEMPLATE355 = string `${A355}-${S355}`;
const int SHIFTED355 = A355 << 2;
const int BITS355 = SHIFTED355 | (B355 & 7) ^ 1;

function run355() returns int {
    string s = string `${F355}${D355}${S355}${LIST355.length()}${MAP355.length()}${TEMPLATE355}${NESTED355.length()}`;
    return s.length() + PICK355 + NEG355 + DEF355 + BITS355;
}

const int A356 = 3;
const int B356 = A356 * 7 + 2;
const int C356 = (B356 - A356) % 5;
const float F356 = <float>B356 / 2.0;
const decimal D356 = 1.5d * 3;
const string S356 = "prefix" + "x";
const boolean FLAG356 = B356 > 10;
const int[] LIST356 = [A356, B356, C356];
const map<int> MAP356 = {a: A356, b: B356};
const map<map<int>> NESTED356 = {x: MAP356, y: {c: C356}};
const int PICK356 = FLAG356 ? A356 : B356;
const int NEG356 = -A356;
const int? MAYBE356 = ();
const int DEF356 = MAYBE356 ?: 0;
const string TEMPLATE356 = string `${A356}-${S356}`;
const int SHIFTED356 = A356 << 2;
const int BITS356 = SHIFTED356 | (B356 & 7) ^ 1;

function run356() returns int {
    string s = string `${F356}${D356}${S356}${LIST356.length()}${MAP356.length()}${TEMPLATE356}${NESTED356.length()}`;
    return s.length() + PICK356 + NEG356 + DEF356 + BITS356;
}

const int A357 = 3;
const int B357 = A357 * 7 + 2;
const int C357 = (B357 - A357) % 5;
const float F357 = <float>B357 / 2.0;
const decimal D357 = 1.5d * 3;
const string S357 = "prefix" + "x";
const boolean FLAG357 = B357 > 10;
const int[] LIST357 = [A357, B357, C357];
const map<int> MAP357 = {a: A357, b: B357};
const map<map<int>> NESTED357 = {x: MAP357, y: {c: C357}};
const int PICK357 = FLAG357 ? A357 : B357;
const int NEG357 = -A357;
const int? MAYBE357 = ();
const int DEF357 = MAYBE357 ?: 0;
const string TEMPLATE357 = string `${A357}-${S357}`;
const int SHIFTED357 = A357 << 2;
const int BITS357 = SHIFTED357 | (B357 & 7) ^ 1;

function run357() returns int {
    string s = string `${F357}${D357}${S357}${LIST357.length()}${MAP357.length()}${TEMPLATE357}${NESTED357.length()}`;
    return s.length() + PICK357 + NEG357 + DEF357 + BITS357;
}

const int A358 = 3;
const int B358 = A358 * 7 + 2;
const int C358 = (B358 - A358) % 5;
const float F358 = <float>B358 / 2.0;
const decimal D358 = 1.5d * 3;
const string S358 = "prefix" + "x";
const boolean FLAG358 = B358 > 10;
const int[] LIST358 = [A358, B358, C358];
const map<int> MAP358 = {a: A358, b: B358};
const map<map<int>> NESTED358 = {x: MAP358, y: {c: C358}};
const int PICK358 = FLAG358 ? A358 : B358;
const int NEG358 = -A358;
const int? MAYBE358 = ();
const int DEF358 = MAYBE358 ?: 0;
const string TEMPLATE358 = string `${A358}-${S358}`;
const int SHIFTED358 = A358 << 2;
const int BITS358 = SHIFTED358 | (B358 & 7) ^ 1;

function run358() returns int {
    string s = string `${F358}${D358}${S358}${LIST358.length()}${MAP358.length()}${TEMPLATE358}${NESTED358.length()}`;
    return s.length() + PICK358 + NEG358 + DEF358 + BITS358;
}

const int A359 = 3;
const int B359 = A359 * 7 + 2;
const int C359 = (B359 - A359) % 5;
const float F359 = <float>B359 / 2.0;
const decimal D359 = 1.5d * 3;
const string S359 = "prefix" + "x";
const boolean FLAG359 = B359 > 10;
const int[] LIST359 = [A359, B359, C359];
const map<int> MAP359 = {a: A359, b: B359};
const map<map<int>> NESTED359 = {x: MAP359, y: {c: C359}};
const int PICK359 = FLAG359 ? A359 : B359;
const int NEG359 = -A359;
const int? MAYBE359 = ();
const int DEF359 = MAYBE359 ?: 0;
const string TEMPLATE359 = string `${A359}-${S359}`;
const int SHIFTED359 = A359 << 2;
const int BITS359 = SHIFTED359 | (B359 & 7) ^ 1;

function run359() returns int {
    string s = string `${F359}${D359}${S359}${LIST359.length()}${MAP359.length()}${TEMPLATE359}${NESTED359.length()}`;
    return s.length() + PICK359 + NEG359 + DEF359 + BITS359;
}

const int A360 = 3;
const int B360 = A360 * 7 + 2;
const int C360 = (B360 - A360) % 5;
const float F360 = <float>B360 / 2.0;
const decimal D360 = 1.5d * 3;
const string S360 = "prefix" + "x";
const boolean FLAG360 = B360 > 10;
const int[] LIST360 = [A360, B360, C360];
const map<int> MAP360 = {a: A360, b: B360};
const map<map<int>> NESTED360 = {x: MAP360, y: {c: C360}};
const int PICK360 = FLAG360 ? A360 : B360;
const int NEG360 = -A360;
const int? MAYBE360 = ();
const int DEF360 = MAYBE360 ?: 0;
const string TEMPLATE360 = string `${A360}-${S360}`;
const int SHIFTED360 = A360 << 2;
const int BITS360 = SHIFTED360 | (B360 & 7) ^ 1;

function run360() returns int {
    string s = string `${F360}${D360}${S360}${LIST360.length()}${MAP360.length()}${TEMPLATE360}${NESTED360.length()}`;
    return s.length() + PICK360 + NEG360 + DEF360 + BITS360;
}

const int A361 = 3;
const int B361 = A361 * 7 + 2;
const int C361 = (B361 - A361) % 5;
const float F361 = <float>B361 / 2.0;
const decimal D361 = 1.5d * 3;
const string S361 = "prefix" + "x";
const boolean FLAG361 = B361 > 10;
const int[] LIST361 = [A361, B361, C361];
const map<int> MAP361 = {a: A361, b: B361};
const map<map<int>> NESTED361 = {x: MAP361, y: {c: C361}};
const int PICK361 = FLAG361 ? A361 : B361;
const int NEG361 = -A361;
const int? MAYBE361 = ();
const int DEF361 = MAYBE361 ?: 0;
const string TEMPLATE361 = string `${A361}-${S361}`;
const int SHIFTED361 = A361 << 2;
const int BITS361 = SHIFTED361 | (B361 & 7) ^ 1;

function run361() returns int {
    string s = string `${F361}${D361}${S361}${LIST361.length()}${MAP361.length()}${TEMPLATE361}${NESTED361.length()}`;
    return s.length() + PICK361 + NEG361 + DEF361 + BITS361;
}

const int A362 = 3;
const int B362 = A362 * 7 + 2;
const int C362 = (B362 - A362) % 5;
const float F362 = <float>B362 / 2.0;
const decimal D362 = 1.5d * 3;
const string S362 = "prefix" + "x";
const boolean FLAG362 = B362 > 10;
const int[] LIST362 = [A362, B362, C362];
const map<int> MAP362 = {a: A362, b: B362};
const map<map<int>> NESTED362 = {x: MAP362, y: {c: C362}};
const int PICK362 = FLAG362 ? A362 : B362;
const int NEG362 = -A362;
const int? MAYBE362 = ();
const int DEF362 = MAYBE362 ?: 0;
const string TEMPLATE362 = string `${A362}-${S362}`;
const int SHIFTED362 = A362 << 2;
const int BITS362 = SHIFTED362 | (B362 & 7) ^ 1;

function run362() returns int {
    string s = string `${F362}${D362}${S362}${LIST362.length()}${MAP362.length()}${TEMPLATE362}${NESTED362.length()}`;
    return s.length() + PICK362 + NEG362 + DEF362 + BITS362;
}

const int A363 = 3;
const int B363 = A363 * 7 + 2;
const int C363 = (B363 - A363) % 5;
const float F363 = <float>B363 / 2.0;
const decimal D363 = 1.5d * 3;
const string S363 = "prefix" + "x";
const boolean FLAG363 = B363 > 10;
const int[] LIST363 = [A363, B363, C363];
const map<int> MAP363 = {a: A363, b: B363};
const map<map<int>> NESTED363 = {x: MAP363, y: {c: C363}};
const int PICK363 = FLAG363 ? A363 : B363;
const int NEG363 = -A363;
const int? MAYBE363 = ();
const int DEF363 = MAYBE363 ?: 0;
const string TEMPLATE363 = string `${A363}-${S363}`;
const int SHIFTED363 = A363 << 2;
const int BITS363 = SHIFTED363 | (B363 & 7) ^ 1;

function run363() returns int {
    string s = string `${F363}${D363}${S363}${LIST363.length()}${MAP363.length()}${TEMPLATE363}${NESTED363.length()}`;
    return s.length() + PICK363 + NEG363 + DEF363 + BITS363;
}

const int A364 = 3;
const int B364 = A364 * 7 + 2;
const int C364 = (B364 - A364) % 5;
const float F364 = <float>B364 / 2.0;
const decimal D364 = 1.5d * 3;
const string S364 = "prefix" + "x";
const boolean FLAG364 = B364 > 10;
const int[] LIST364 = [A364, B364, C364];
const map<int> MAP364 = {a: A364, b: B364};
const map<map<int>> NESTED364 = {x: MAP364, y: {c: C364}};
const int PICK364 = FLAG364 ? A364 : B364;
const int NEG364 = -A364;
const int? MAYBE364 = ();
const int DEF364 = MAYBE364 ?: 0;
const string TEMPLATE364 = string `${A364}-${S364}`;
const int SHIFTED364 = A364 << 2;
const int BITS364 = SHIFTED364 | (B364 & 7) ^ 1;

function run364() returns int {
    string s = string `${F364}${D364}${S364}${LIST364.length()}${MAP364.length()}${TEMPLATE364}${NESTED364.length()}`;
    return s.length() + PICK364 + NEG364 + DEF364 + BITS364;
}

const int A365 = 3;
const int B365 = A365 * 7 + 2;
const int C365 = (B365 - A365) % 5;
const float F365 = <float>B365 / 2.0;
const decimal D365 = 1.5d * 3;
const string S365 = "prefix" + "x";
const boolean FLAG365 = B365 > 10;
const int[] LIST365 = [A365, B365, C365];
const map<int> MAP365 = {a: A365, b: B365};
const map<map<int>> NESTED365 = {x: MAP365, y: {c: C365}};
const int PICK365 = FLAG365 ? A365 : B365;
const int NEG365 = -A365;
const int? MAYBE365 = ();
const int DEF365 = MAYBE365 ?: 0;
const string TEMPLATE365 = string `${A365}-${S365}`;
const int SHIFTED365 = A365 << 2;
const int BITS365 = SHIFTED365 | (B365 & 7) ^ 1;

function run365() returns int {
    string s = string `${F365}${D365}${S365}${LIST365.length()}${MAP365.length()}${TEMPLATE365}${NESTED365.length()}`;
    return s.length() + PICK365 + NEG365 + DEF365 + BITS365;
}

const int A366 = 3;
const int B366 = A366 * 7 + 2;
const int C366 = (B366 - A366) % 5;
const float F366 = <float>B366 / 2.0;
const decimal D366 = 1.5d * 3;
const string S366 = "prefix" + "x";
const boolean FLAG366 = B366 > 10;
const int[] LIST366 = [A366, B366, C366];
const map<int> MAP366 = {a: A366, b: B366};
const map<map<int>> NESTED366 = {x: MAP366, y: {c: C366}};
const int PICK366 = FLAG366 ? A366 : B366;
const int NEG366 = -A366;
const int? MAYBE366 = ();
const int DEF366 = MAYBE366 ?: 0;
const string TEMPLATE366 = string `${A366}-${S366}`;
const int SHIFTED366 = A366 << 2;
const int BITS366 = SHIFTED366 | (B366 & 7) ^ 1;

function run366() returns int {
    string s = string `${F366}${D366}${S366}${LIST366.length()}${MAP366.length()}${TEMPLATE366}${NESTED366.length()}`;
    return s.length() + PICK366 + NEG366 + DEF366 + BITS366;
}

const int A367 = 3;
const int B367 = A367 * 7 + 2;
const int C367 = (B367 - A367) % 5;
const float F367 = <float>B367 / 2.0;
const decimal D367 = 1.5d * 3;
const string S367 = "prefix" + "x";
const boolean FLAG367 = B367 > 10;
const int[] LIST367 = [A367, B367, C367];
const map<int> MAP367 = {a: A367, b: B367};
const map<map<int>> NESTED367 = {x: MAP367, y: {c: C367}};
const int PICK367 = FLAG367 ? A367 : B367;
const int NEG367 = -A367;
const int? MAYBE367 = ();
const int DEF367 = MAYBE367 ?: 0;
const string TEMPLATE367 = string `${A367}-${S367}`;
const int SHIFTED367 = A367 << 2;
const int BITS367 = SHIFTED367 | (B367 & 7) ^ 1;

function run367() returns int {
    string s = string `${F367}${D367}${S367}${LIST367.length()}${MAP367.length()}${TEMPLATE367}${NESTED367.length()}`;
    return s.length() + PICK367 + NEG367 + DEF367 + BITS367;
}

const int A368 = 3;
const int B368 = A368 * 7 + 2;
const int C368 = (B368 - A368) % 5;
const float F368 = <float>B368 / 2.0;
const decimal D368 = 1.5d * 3;
const string S368 = "prefix" + "x";
const boolean FLAG368 = B368 > 10;
const int[] LIST368 = [A368, B368, C368];
const map<int> MAP368 = {a: A368, b: B368};
const map<map<int>> NESTED368 = {x: MAP368, y: {c: C368}};
const int PICK368 = FLAG368 ? A368 : B368;
const int NEG368 = -A368;
const int? MAYBE368 = ();
const int DEF368 = MAYBE368 ?: 0;
const string TEMPLATE368 = string `${A368}-${S368}`;
const int SHIFTED368 = A368 << 2;
const int BITS368 = SHIFTED368 | (B368 & 7) ^ 1;

function run368() returns int {
    string s = string `${F368}${D368}${S368}${LIST368.length()}${MAP368.length()}${TEMPLATE368}${NESTED368.length()}`;
    return s.length() + PICK368 + NEG368 + DEF368 + BITS368;
}

const int A369 = 3;
const int B369 = A369 * 7 + 2;
const int C369 = (B369 - A369) % 5;
const float F369 = <float>B369 / 2.0;
const decimal D369 = 1.5d * 3;
const string S369 = "prefix" + "x";
const boolean FLAG369 = B369 > 10;
const int[] LIST369 = [A369, B369, C369];
const map<int> MAP369 = {a: A369, b: B369};
const map<map<int>> NESTED369 = {x: MAP369, y: {c: C369}};
const int PICK369 = FLAG369 ? A369 : B369;
const int NEG369 = -A369;
const int? MAYBE369 = ();
const int DEF369 = MAYBE369 ?: 0;
const string TEMPLATE369 = string `${A369}-${S369}`;
const int SHIFTED369 = A369 << 2;
const int BITS369 = SHIFTED369 | (B369 & 7) ^ 1;

function run369() returns int {
    string s = string `${F369}${D369}${S369}${LIST369.length()}${MAP369.length()}${TEMPLATE369}${NESTED369.length()}`;
    return s.length() + PICK369 + NEG369 + DEF369 + BITS369;
}

const int A370 = 3;
const int B370 = A370 * 7 + 2;
const int C370 = (B370 - A370) % 5;
const float F370 = <float>B370 / 2.0;
const decimal D370 = 1.5d * 3;
const string S370 = "prefix" + "x";
const boolean FLAG370 = B370 > 10;
const int[] LIST370 = [A370, B370, C370];
const map<int> MAP370 = {a: A370, b: B370};
const map<map<int>> NESTED370 = {x: MAP370, y: {c: C370}};
const int PICK370 = FLAG370 ? A370 : B370;
const int NEG370 = -A370;
const int? MAYBE370 = ();
const int DEF370 = MAYBE370 ?: 0;
const string TEMPLATE370 = string `${A370}-${S370}`;
const int SHIFTED370 = A370 << 2;
const int BITS370 = SHIFTED370 | (B370 & 7) ^ 1;

function run370() returns int {
    string s = string `${F370}${D370}${S370}${LIST370.length()}${MAP370.length()}${TEMPLATE370}${NESTED370.length()}`;
    return s.length() + PICK370 + NEG370 + DEF370 + BITS370;
}

const int A371 = 3;
const int B371 = A371 * 7 + 2;
const int C371 = (B371 - A371) % 5;
const float F371 = <float>B371 / 2.0;
const decimal D371 = 1.5d * 3;
const string S371 = "prefix" + "x";
const boolean FLAG371 = B371 > 10;
const int[] LIST371 = [A371, B371, C371];
const map<int> MAP371 = {a: A371, b: B371};
const map<map<int>> NESTED371 = {x: MAP371, y: {c: C371}};
const int PICK371 = FLAG371 ? A371 : B371;
const int NEG371 = -A371;
const int? MAYBE371 = ();
const int DEF371 = MAYBE371 ?: 0;
const string TEMPLATE371 = string `${A371}-${S371}`;
const int SHIFTED371 = A371 << 2;
const int BITS371 = SHIFTED371 | (B371 & 7) ^ 1;

function run371() returns int {
    string s = string `${F371}${D371}${S371}${LIST371.length()}${MAP371.length()}${TEMPLATE371}${NESTED371.length()}`;
    return s.length() + PICK371 + NEG371 + DEF371 + BITS371;
}

const int A372 = 3;
const int B372 = A372 * 7 + 2;
const int C372 = (B372 - A372) % 5;
const float F372 = <float>B372 / 2.0;
const decimal D372 = 1.5d * 3;
const string S372 = "prefix" + "x";
const boolean FLAG372 = B372 > 10;
const int[] LIST372 = [A372, B372, C372];
const map<int> MAP372 = {a: A372, b: B372};
const map<map<int>> NESTED372 = {x: MAP372, y: {c: C372}};
const int PICK372 = FLAG372 ? A372 : B372;
const int NEG372 = -A372;
const int? MAYBE372 = ();
const int DEF372 = MAYBE372 ?: 0;
const string TEMPLATE372 = string `${A372}-${S372}`;
const int SHIFTED372 = A372 << 2;
const int BITS372 = SHIFTED372 | (B372 & 7) ^ 1;

function run372() returns int {
    string s = string `${F372}${D372}${S372}${LIST372.length()}${MAP372.length()}${TEMPLATE372}${NESTED372.length()}`;
    return s.length() + PICK372 + NEG372 + DEF372 + BITS372;
}

const int A373 = 3;
const int B373 = A373 * 7 + 2;
const int C373 = (B373 - A373) % 5;
const float F373 = <float>B373 / 2.0;
const decimal D373 = 1.5d * 3;
const string S373 = "prefix" + "x";
const boolean FLAG373 = B373 > 10;
const int[] LIST373 = [A373, B373, C373];
const map<int> MAP373 = {a: A373, b: B373};
const map<map<int>> NESTED373 = {x: MAP373, y: {c: C373}};
const int PICK373 = FLAG373 ? A373 : B373;
const int NEG373 = -A373;
const int? MAYBE373 = ();
const int DEF373 = MAYBE373 ?: 0;
const string TEMPLATE373 = string `${A373}-${S373}`;
const int SHIFTED373 = A373 << 2;
const int BITS373 = SHIFTED373 | (B373 & 7) ^ 1;

function run373() returns int {
    string s = string `${F373}${D373}${S373}${LIST373.length()}${MAP373.length()}${TEMPLATE373}${NESTED373.length()}`;
    return s.length() + PICK373 + NEG373 + DEF373 + BITS373;
}

const int A374 = 3;
const int B374 = A374 * 7 + 2;
const int C374 = (B374 - A374) % 5;
const float F374 = <float>B374 / 2.0;
const decimal D374 = 1.5d * 3;
const string S374 = "prefix" + "x";
const boolean FLAG374 = B374 > 10;
const int[] LIST374 = [A374, B374, C374];
const map<int> MAP374 = {a: A374, b: B374};
const map<map<int>> NESTED374 = {x: MAP374, y: {c: C374}};
const int PICK374 = FLAG374 ? A374 : B374;
const int NEG374 = -A374;
const int? MAYBE374 = ();
const int DEF374 = MAYBE374 ?: 0;
const string TEMPLATE374 = string `${A374}-${S374}`;
const int SHIFTED374 = A374 << 2;
const int BITS374 = SHIFTED374 | (B374 & 7) ^ 1;

function run374() returns int {
    string s = string `${F374}${D374}${S374}${LIST374.length()}${MAP374.length()}${TEMPLATE374}${NESTED374.length()}`;
    return s.length() + PICK374 + NEG374 + DEF374 + BITS374;
}

const int A375 = 3;
const int B375 = A375 * 7 + 2;
const int C375 = (B375 - A375) % 5;
const float F375 = <float>B375 / 2.0;
const decimal D375 = 1.5d * 3;
const string S375 = "prefix" + "x";
const boolean FLAG375 = B375 > 10;
const int[] LIST375 = [A375, B375, C375];
const map<int> MAP375 = {a: A375, b: B375};
const map<map<int>> NESTED375 = {x: MAP375, y: {c: C375}};
const int PICK375 = FLAG375 ? A375 : B375;
const int NEG375 = -A375;
const int? MAYBE375 = ();
const int DEF375 = MAYBE375 ?: 0;
const string TEMPLATE375 = string `${A375}-${S375}`;
const int SHIFTED375 = A375 << 2;
const int BITS375 = SHIFTED375 | (B375 & 7) ^ 1;

function run375() returns int {
    string s = string `${F375}${D375}${S375}${LIST375.length()}${MAP375.length()}${TEMPLATE375}${NESTED375.length()}`;
    return s.length() + PICK375 + NEG375 + DEF375 + BITS375;
}

const int A376 = 3;
const int B376 = A376 * 7 + 2;
const int C376 = (B376 - A376) % 5;
const float F376 = <float>B376 / 2.0;
const decimal D376 = 1.5d * 3;
const string S376 = "prefix" + "x";
const boolean FLAG376 = B376 > 10;
const int[] LIST376 = [A376, B376, C376];
const map<int> MAP376 = {a: A376, b: B376};
const map<map<int>> NESTED376 = {x: MAP376, y: {c: C376}};
const int PICK376 = FLAG376 ? A376 : B376;
const int NEG376 = -A376;
const int? MAYBE376 = ();
const int DEF376 = MAYBE376 ?: 0;
const string TEMPLATE376 = string `${A376}-${S376}`;
const int SHIFTED376 = A376 << 2;
const int BITS376 = SHIFTED376 | (B376 & 7) ^ 1;

function run376() returns int {
    string s = string `${F376}${D376}${S376}${LIST376.length()}${MAP376.length()}${TEMPLATE376}${NESTED376.length()}`;
    return s.length() + PICK376 + NEG376 + DEF376 + BITS376;
}

const int A377 = 3;
const int B377 = A377 * 7 + 2;
const int C377 = (B377 - A377) % 5;
const float F377 = <float>B377 / 2.0;
const decimal D377 = 1.5d * 3;
const string S377 = "prefix" + "x";
const boolean FLAG377 = B377 > 10;
const int[] LIST377 = [A377, B377, C377];
const map<int> MAP377 = {a: A377, b: B377};
const map<map<int>> NESTED377 = {x: MAP377, y: {c: C377}};
const int PICK377 = FLAG377 ? A377 : B377;
const int NEG377 = -A377;
const int? MAYBE377 = ();
const int DEF377 = MAYBE377 ?: 0;
const string TEMPLATE377 = string `${A377}-${S377}`;
const int SHIFTED377 = A377 << 2;
const int BITS377 = SHIFTED377 | (B377 & 7) ^ 1;

function run377() returns int {
    string s = string `${F377}${D377}${S377}${LIST377.length()}${MAP377.length()}${TEMPLATE377}${NESTED377.length()}`;
    return s.length() + PICK377 + NEG377 + DEF377 + BITS377;
}

const int A378 = 3;
const int B378 = A378 * 7 + 2;
const int C378 = (B378 - A378) % 5;
const float F378 = <float>B378 / 2.0;
const decimal D378 = 1.5d * 3;
const string S378 = "prefix" + "x";
const boolean FLAG378 = B378 > 10;
const int[] LIST378 = [A378, B378, C378];
const map<int> MAP378 = {a: A378, b: B378};
const map<map<int>> NESTED378 = {x: MAP378, y: {c: C378}};
const int PICK378 = FLAG378 ? A378 : B378;
const int NEG378 = -A378;
const int? MAYBE378 = ();
const int DEF378 = MAYBE378 ?: 0;
const string TEMPLATE378 = string `${A378}-${S378}`;
const int SHIFTED378 = A378 << 2;
const int BITS378 = SHIFTED378 | (B378 & 7) ^ 1;

function run378() returns int {
    string s = string `${F378}${D378}${S378}${LIST378.length()}${MAP378.length()}${TEMPLATE378}${NESTED378.length()}`;
    return s.length() + PICK378 + NEG378 + DEF378 + BITS378;
}

const int A379 = 3;
const int B379 = A379 * 7 + 2;
const int C379 = (B379 - A379) % 5;
const float F379 = <float>B379 / 2.0;
const decimal D379 = 1.5d * 3;
const string S379 = "prefix" + "x";
const boolean FLAG379 = B379 > 10;
const int[] LIST379 = [A379, B379, C379];
const map<int> MAP379 = {a: A379, b: B379};
const map<map<int>> NESTED379 = {x: MAP379, y: {c: C379}};
const int PICK379 = FLAG379 ? A379 : B379;
const int NEG379 = -A379;
const int? MAYBE379 = ();
const int DEF379 = MAYBE379 ?: 0;
const string TEMPLATE379 = string `${A379}-${S379}`;
const int SHIFTED379 = A379 << 2;
const int BITS379 = SHIFTED379 | (B379 & 7) ^ 1;

function run379() returns int {
    string s = string `${F379}${D379}${S379}${LIST379.length()}${MAP379.length()}${TEMPLATE379}${NESTED379.length()}`;
    return s.length() + PICK379 + NEG379 + DEF379 + BITS379;
}

const int A380 = 3;
const int B380 = A380 * 7 + 2;
const int C380 = (B380 - A380) % 5;
const float F380 = <float>B380 / 2.0;
const decimal D380 = 1.5d * 3;
const string S380 = "prefix" + "x";
const boolean FLAG380 = B380 > 10;
const int[] LIST380 = [A380, B380, C380];
const map<int> MAP380 = {a: A380, b: B380};
const map<map<int>> NESTED380 = {x: MAP380, y: {c: C380}};
const int PICK380 = FLAG380 ? A380 : B380;
const int NEG380 = -A380;
const int? MAYBE380 = ();
const int DEF380 = MAYBE380 ?: 0;
const string TEMPLATE380 = string `${A380}-${S380}`;
const int SHIFTED380 = A380 << 2;
const int BITS380 = SHIFTED380 | (B380 & 7) ^ 1;

function run380() returns int {
    string s = string `${F380}${D380}${S380}${LIST380.length()}${MAP380.length()}${TEMPLATE380}${NESTED380.length()}`;
    return s.length() + PICK380 + NEG380 + DEF380 + BITS380;
}

const int A381 = 3;
const int B381 = A381 * 7 + 2;
const int C381 = (B381 - A381) % 5;
const float F381 = <float>B381 / 2.0;
const decimal D381 = 1.5d * 3;
const string S381 = "prefix" + "x";
const boolean FLAG381 = B381 > 10;
const int[] LIST381 = [A381, B381, C381];
const map<int> MAP381 = {a: A381, b: B381};
const map<map<int>> NESTED381 = {x: MAP381, y: {c: C381}};
const int PICK381 = FLAG381 ? A381 : B381;
const int NEG381 = -A381;
const int? MAYBE381 = ();
const int DEF381 = MAYBE381 ?: 0;
const string TEMPLATE381 = string `${A381}-${S381}`;
const int SHIFTED381 = A381 << 2;
const int BITS381 = SHIFTED381 | (B381 & 7) ^ 1;

function run381() returns int {
    string s = string `${F381}${D381}${S381}${LIST381.length()}${MAP381.length()}${TEMPLATE381}${NESTED381.length()}`;
    return s.length() + PICK381 + NEG381 + DEF381 + BITS381;
}

const int A382 = 3;
const int B382 = A382 * 7 + 2;
const int C382 = (B382 - A382) % 5;
const float F382 = <float>B382 / 2.0;
const decimal D382 = 1.5d * 3;
const string S382 = "prefix" + "x";
const boolean FLAG382 = B382 > 10;
const int[] LIST382 = [A382, B382, C382];
const map<int> MAP382 = {a: A382, b: B382};
const map<map<int>> NESTED382 = {x: MAP382, y: {c: C382}};
const int PICK382 = FLAG382 ? A382 : B382;
const int NEG382 = -A382;
const int? MAYBE382 = ();
const int DEF382 = MAYBE382 ?: 0;
const string TEMPLATE382 = string `${A382}-${S382}`;
const int SHIFTED382 = A382 << 2;
const int BITS382 = SHIFTED382 | (B382 & 7) ^ 1;

function run382() returns int {
    string s = string `${F382}${D382}${S382}${LIST382.length()}${MAP382.length()}${TEMPLATE382}${NESTED382.length()}`;
    return s.length() + PICK382 + NEG382 + DEF382 + BITS382;
}

const int A383 = 3;
const int B383 = A383 * 7 + 2;
const int C383 = (B383 - A383) % 5;
const float F383 = <float>B383 / 2.0;
const decimal D383 = 1.5d * 3;
const string S383 = "prefix" + "x";
const boolean FLAG383 = B383 > 10;
const int[] LIST383 = [A383, B383, C383];
const map<int> MAP383 = {a: A383, b: B383};
const map<map<int>> NESTED383 = {x: MAP383, y: {c: C383}};
const int PICK383 = FLAG383 ? A383 : B383;
const int NEG383 = -A383;
const int? MAYBE383 = ();
const int DEF383 = MAYBE383 ?: 0;
const string TEMPLATE383 = string `${A383}-${S383}`;
const int SHIFTED383 = A383 << 2;
const int BITS383 = SHIFTED383 | (B383 & 7) ^ 1;

function run383() returns int {
    string s = string `${F383}${D383}${S383}${LIST383.length()}${MAP383.length()}${TEMPLATE383}${NESTED383.length()}`;
    return s.length() + PICK383 + NEG383 + DEF383 + BITS383;
}

const int A384 = 3;
const int B384 = A384 * 7 + 2;
const int C384 = (B384 - A384) % 5;
const float F384 = <float>B384 / 2.0;
const decimal D384 = 1.5d * 3;
const string S384 = "prefix" + "x";
const boolean FLAG384 = B384 > 10;
const int[] LIST384 = [A384, B384, C384];
const map<int> MAP384 = {a: A384, b: B384};
const map<map<int>> NESTED384 = {x: MAP384, y: {c: C384}};
const int PICK384 = FLAG384 ? A384 : B384;
const int NEG384 = -A384;
const int? MAYBE384 = ();
const int DEF384 = MAYBE384 ?: 0;
const string TEMPLATE384 = string `${A384}-${S384}`;
const int SHIFTED384 = A384 << 2;
const int BITS384 = SHIFTED384 | (B384 & 7) ^ 1;

function run384() returns int {
    string s = string `${F384}${D384}${S384}${LIST384.length()}${MAP384.length()}${TEMPLATE384}${NESTED384.length()}`;
    return s.length() + PICK384 + NEG384 + DEF384 + BITS384;
}

const int A385 = 3;
const int B385 = A385 * 7 + 2;
const int C385 = (B385 - A385) % 5;
const float F385 = <float>B385 / 2.0;
const decimal D385 = 1.5d * 3;
const string S385 = "prefix" + "x";
const boolean FLAG385 = B385 > 10;
const int[] LIST385 = [A385, B385, C385];
const map<int> MAP385 = {a: A385, b: B385};
const map<map<int>> NESTED385 = {x: MAP385, y: {c: C385}};
const int PICK385 = FLAG385 ? A385 : B385;
const int NEG385 = -A385;
const int? MAYBE385 = ();
const int DEF385 = MAYBE385 ?: 0;
const string TEMPLATE385 = string `${A385}-${S385}`;
const int SHIFTED385 = A385 << 2;
const int BITS385 = SHIFTED385 | (B385 & 7) ^ 1;

function run385() returns int {
    string s = string `${F385}${D385}${S385}${LIST385.length()}${MAP385.length()}${TEMPLATE385}${NESTED385.length()}`;
    return s.length() + PICK385 + NEG385 + DEF385 + BITS385;
}

const int A386 = 3;
const int B386 = A386 * 7 + 2;
const int C386 = (B386 - A386) % 5;
const float F386 = <float>B386 / 2.0;
const decimal D386 = 1.5d * 3;
const string S386 = "prefix" + "x";
const boolean FLAG386 = B386 > 10;
const int[] LIST386 = [A386, B386, C386];
const map<int> MAP386 = {a: A386, b: B386};
const map<map<int>> NESTED386 = {x: MAP386, y: {c: C386}};
const int PICK386 = FLAG386 ? A386 : B386;
const int NEG386 = -A386;
const int? MAYBE386 = ();
const int DEF386 = MAYBE386 ?: 0;
const string TEMPLATE386 = string `${A386}-${S386}`;
const int SHIFTED386 = A386 << 2;
const int BITS386 = SHIFTED386 | (B386 & 7) ^ 1;

function run386() returns int {
    string s = string `${F386}${D386}${S386}${LIST386.length()}${MAP386.length()}${TEMPLATE386}${NESTED386.length()}`;
    return s.length() + PICK386 + NEG386 + DEF386 + BITS386;
}

const int A387 = 3;
const int B387 = A387 * 7 + 2;
const int C387 = (B387 - A387) % 5;
const float F387 = <float>B387 / 2.0;
const decimal D387 = 1.5d * 3;
const string S387 = "prefix" + "x";
const boolean FLAG387 = B387 > 10;
const int[] LIST387 = [A387, B387, C387];
const map<int> MAP387 = {a: A387, b: B387};
const map<map<int>> NESTED387 = {x: MAP387, y: {c: C387}};
const int PICK387 = FLAG387 ? A387 : B387;
const int NEG387 = -A387;
const int? MAYBE387 = ();
const int DEF387 = MAYBE387 ?: 0;
const string TEMPLATE387 = string `${A387}-${S387}`;
const int SHIFTED387 = A387 << 2;
const int BITS387 = SHIFTED387 | (B387 & 7) ^ 1;

function run387() returns int {
    string s = string `${F387}${D387}${S387}${LIST387.length()}${MAP387.length()}${TEMPLATE387}${NESTED387.length()}`;
    return s.length() + PICK387 + NEG387 + DEF387 + BITS387;
}

const int A388 = 3;
const int B388 = A388 * 7 + 2;
const int C388 = (B388 - A388) % 5;
const float F388 = <float>B388 / 2.0;
const decimal D388 = 1.5d * 3;
const string S388 = "prefix" + "x";
const boolean FLAG388 = B388 > 10;
const int[] LIST388 = [A388, B388, C388];
const map<int> MAP388 = {a: A388, b: B388};
const map<map<int>> NESTED388 = {x: MAP388, y: {c: C388}};
const int PICK388 = FLAG388 ? A388 : B388;
const int NEG388 = -A388;
const int? MAYBE388 = ();
const int DEF388 = MAYBE388 ?: 0;
const string TEMPLATE388 = string `${A388}-${S388}`;
const int SHIFTED388 = A388 << 2;
const int BITS388 = SHIFTED388 | (B388 & 7) ^ 1;

function run388() returns int {
    string s = string `${F388}${D388}${S388}${LIST388.length()}${MAP388.length()}${TEMPLATE388}${NESTED388.length()}`;
    return s.length() + PICK388 + NEG388 + DEF388 + BITS388;
}

const int A389 = 3;
const int B389 = A389 * 7 + 2;
const int C389 = (B389 - A389) % 5;
const float F389 = <float>B389 / 2.0;
const decimal D389 = 1.5d * 3;
const string S389 = "prefix" + "x";
const boolean FLAG389 = B389 > 10;
const int[] LIST389 = [A389, B389, C389];
const map<int> MAP389 = {a: A389, b: B389};
const map<map<int>> NESTED389 = {x: MAP389, y: {c: C389}};
const int PICK389 = FLAG389 ? A389 : B389;
const int NEG389 = -A389;
const int? MAYBE389 = ();
const int DEF389 = MAYBE389 ?: 0;
const string TEMPLATE389 = string `${A389}-${S389}`;
const int SHIFTED389 = A389 << 2;
const int BITS389 = SHIFTED389 | (B389 & 7) ^ 1;

function run389() returns int {
    string s = string `${F389}${D389}${S389}${LIST389.length()}${MAP389.length()}${TEMPLATE389}${NESTED389.length()}`;
    return s.length() + PICK389 + NEG389 + DEF389 + BITS389;
}

const int A390 = 3;
const int B390 = A390 * 7 + 2;
const int C390 = (B390 - A390) % 5;
const float F390 = <float>B390 / 2.0;
const decimal D390 = 1.5d * 3;
const string S390 = "prefix" + "x";
const boolean FLAG390 = B390 > 10;
const int[] LIST390 = [A390, B390, C390];
const map<int> MAP390 = {a: A390, b: B390};
const map<map<int>> NESTED390 = {x: MAP390, y: {c: C390}};
const int PICK390 = FLAG390 ? A390 : B390;
const int NEG390 = -A390;
const int? MAYBE390 = ();
const int DEF390 = MAYBE390 ?: 0;
const string TEMPLATE390 = string `${A390}-${S390}`;
const int SHIFTED390 = A390 << 2;
const int BITS390 = SHIFTED390 | (B390 & 7) ^ 1;

function run390() returns int {
    string s = string `${F390}${D390}${S390}${LIST390.length()}${MAP390.length()}${TEMPLATE390}${NESTED390.length()}`;
    return s.length() + PICK390 + NEG390 + DEF390 + BITS390;
}

const int A391 = 3;
const int B391 = A391 * 7 + 2;
const int C391 = (B391 - A391) % 5;
const float F391 = <float>B391 / 2.0;
const decimal D391 = 1.5d * 3;
const string S391 = "prefix" + "x";
const boolean FLAG391 = B391 > 10;
const int[] LIST391 = [A391, B391, C391];
const map<int> MAP391 = {a: A391, b: B391};
const map<map<int>> NESTED391 = {x: MAP391, y: {c: C391}};
const int PICK391 = FLAG391 ? A391 : B391;
const int NEG391 = -A391;
const int? MAYBE391 = ();
const int DEF391 = MAYBE391 ?: 0;
const string TEMPLATE391 = string `${A391}-${S391}`;
const int SHIFTED391 = A391 << 2;
const int BITS391 = SHIFTED391 | (B391 & 7) ^ 1;

function run391() returns int {
    string s = string `${F391}${D391}${S391}${LIST391.length()}${MAP391.length()}${TEMPLATE391}${NESTED391.length()}`;
    return s.length() + PICK391 + NEG391 + DEF391 + BITS391;
}

const int A392 = 3;
const int B392 = A392 * 7 + 2;
const int C392 = (B392 - A392) % 5;
const float F392 = <float>B392 / 2.0;
const decimal D392 = 1.5d * 3;
const string S392 = "prefix" + "x";
const boolean FLAG392 = B392 > 10;
const int[] LIST392 = [A392, B392, C392];
const map<int> MAP392 = {a: A392, b: B392};
const map<map<int>> NESTED392 = {x: MAP392, y: {c: C392}};
const int PICK392 = FLAG392 ? A392 : B392;
const int NEG392 = -A392;
const int? MAYBE392 = ();
const int DEF392 = MAYBE392 ?: 0;
const string TEMPLATE392 = string `${A392}-${S392}`;
const int SHIFTED392 = A392 << 2;
const int BITS392 = SHIFTED392 | (B392 & 7) ^ 1;

function run392() returns int {
    string s = string `${F392}${D392}${S392}${LIST392.length()}${MAP392.length()}${TEMPLATE392}${NESTED392.length()}`;
    return s.length() + PICK392 + NEG392 + DEF392 + BITS392;
}

const int A393 = 3;
const int B393 = A393 * 7 + 2;
const int C393 = (B393 - A393) % 5;
const float F393 = <float>B393 / 2.0;
const decimal D393 = 1.5d * 3;
const string S393 = "prefix" + "x";
const boolean FLAG393 = B393 > 10;
const int[] LIST393 = [A393, B393, C393];
const map<int> MAP393 = {a: A393, b: B393};
const map<map<int>> NESTED393 = {x: MAP393, y: {c: C393}};
const int PICK393 = FLAG393 ? A393 : B393;
const int NEG393 = -A393;
const int? MAYBE393 = ();
const int DEF393 = MAYBE393 ?: 0;
const string TEMPLATE393 = string `${A393}-${S393}`;
const int SHIFTED393 = A393 << 2;
const int BITS393 = SHIFTED393 | (B393 & 7) ^ 1;

function run393() returns int {
    string s = string `${F393}${D393}${S393}${LIST393.length()}${MAP393.length()}${TEMPLATE393}${NESTED393.length()}`;
    return s.length() + PICK393 + NEG393 + DEF393 + BITS393;
}

const int A394 = 3;
const int B394 = A394 * 7 + 2;
const int C394 = (B394 - A394) % 5;
const float F394 = <float>B394 / 2.0;
const decimal D394 = 1.5d * 3;
const string S394 = "prefix" + "x";
const boolean FLAG394 = B394 > 10;
const int[] LIST394 = [A394, B394, C394];
const map<int> MAP394 = {a: A394, b: B394};
const map<map<int>> NESTED394 = {x: MAP394, y: {c: C394}};
const int PICK394 = FLAG394 ? A394 : B394;
const int NEG394 = -A394;
const int? MAYBE394 = ();
const int DEF394 = MAYBE394 ?: 0;
const string TEMPLATE394 = string `${A394}-${S394}`;
const int SHIFTED394 = A394 << 2;
const int BITS394 = SHIFTED394 | (B394 & 7) ^ 1;

function run394() returns int {
    string s = string `${F394}${D394}${S394}${LIST394.length()}${MAP394.length()}${TEMPLATE394}${NESTED394.length()}`;
    return s.length() + PICK394 + NEG394 + DEF394 + BITS394;
}

const int A395 = 3;
const int B395 = A395 * 7 + 2;
const int C395 = (B395 - A395) % 5;
const float F395 = <float>B395 / 2.0;
const decimal D395 = 1.5d * 3;
const string S395 = "prefix" + "x";
const boolean FLAG395 = B395 > 10;
const int[] LIST395 = [A395, B395, C395];
const map<int> MAP395 = {a: A395, b: B395};
const map<map<int>> NESTED395 = {x: MAP395, y: {c: C395}};
const int PICK395 = FLAG395 ? A395 : B395;
const int NEG395 = -A395;
const int? MAYBE395 = ();
const int DEF395 = MAYBE395 ?: 0;
const string TEMPLATE395 = string `${A395}-${S395}`;
const int SHIFTED395 = A395 << 2;
const int BITS395 = SHIFTED395 | (B395 & 7) ^ 1;

function run395() returns int {
    string s = string `${F395}${D395}${S395}${LIST395.length()}${MAP395.length()}${TEMPLATE395}${NESTED395.length()}`;
    return s.length() + PICK395 + NEG395 + DEF395 + BITS395;
}

const int A396 = 3;
const int B396 = A396 * 7 + 2;
const int C396 = (B396 - A396) % 5;
const float F396 = <float>B396 / 2.0;
const decimal D396 = 1.5d * 3;
const string S396 = "prefix" + "x";
const boolean FLAG396 = B396 > 10;
const int[] LIST396 = [A396, B396, C396];
const map<int> MAP396 = {a: A396, b: B396};
const map<map<int>> NESTED396 = {x: MAP396, y: {c: C396}};
const int PICK396 = FLAG396 ? A396 : B396;
const int NEG396 = -A396;
const int? MAYBE396 = ();
const int DEF396 = MAYBE396 ?: 0;
const string TEMPLATE396 = string `${A396}-${S396}`;
const int SHIFTED396 = A396 << 2;
const int BITS396 = SHIFTED396 | (B396 & 7) ^ 1;

function run396() returns int {
    string s = string `${F396}${D396}${S396}${LIST396.length()}${MAP396.length()}${TEMPLATE396}${NESTED396.length()}`;
    return s.length() + PICK396 + NEG396 + DEF396 + BITS396;
}

const int A397 = 3;
const int B397 = A397 * 7 + 2;
const int C397 = (B397 - A397) % 5;
const float F397 = <float>B397 / 2.0;
const decimal D397 = 1.5d * 3;
const string S397 = "prefix" + "x";
const boolean FLAG397 = B397 > 10;
const int[] LIST397 = [A397, B397, C397];
const map<int> MAP397 = {a: A397, b: B397};
const map<map<int>> NESTED397 = {x: MAP397, y: {c: C397}};
const int PICK397 = FLAG397 ? A397 : B397;
const int NEG397 = -A397;
const int? MAYBE397 = ();
const int DEF397 = MAYBE397 ?: 0;
const string TEMPLATE397 = string `${A397}-${S397}`;
const int SHIFTED397 = A397 << 2;
const int BITS397 = SHIFTED397 | (B397 & 7) ^ 1;

function run397() returns int {
    string s = string `${F397}${D397}${S397}${LIST397.length()}${MAP397.length()}${TEMPLATE397}${NESTED397.length()}`;
    return s.length() + PICK397 + NEG397 + DEF397 + BITS397;
}

const int A398 = 3;
const int B398 = A398 * 7 + 2;
const int C398 = (B398 - A398) % 5;
const float F398 = <float>B398 / 2.0;
const decimal D398 = 1.5d * 3;
const string S398 = "prefix" + "x";
const boolean FLAG398 = B398 > 10;
const int[] LIST398 = [A398, B398, C398];
const map<int> MAP398 = {a: A398, b: B398};
const map<map<int>> NESTED398 = {x: MAP398, y: {c: C398}};
const int PICK398 = FLAG398 ? A398 : B398;
const int NEG398 = -A398;
const int? MAYBE398 = ();
const int DEF398 = MAYBE398 ?: 0;
const string TEMPLATE398 = string `${A398}-${S398}`;
const int SHIFTED398 = A398 << 2;
const int BITS398 = SHIFTED398 | (B398 & 7) ^ 1;

function run398() returns int {
    string s = string `${F398}${D398}${S398}${LIST398.length()}${MAP398.length()}${TEMPLATE398}${NESTED398.length()}`;
    return s.length() + PICK398 + NEG398 + DEF398 + BITS398;
}

const int A399 = 3;
const int B399 = A399 * 7 + 2;
const int C399 = (B399 - A399) % 5;
const float F399 = <float>B399 / 2.0;
const decimal D399 = 1.5d * 3;
const string S399 = "prefix" + "x";
const boolean FLAG399 = B399 > 10;
const int[] LIST399 = [A399, B399, C399];
const map<int> MAP399 = {a: A399, b: B399};
const map<map<int>> NESTED399 = {x: MAP399, y: {c: C399}};
const int PICK399 = FLAG399 ? A399 : B399;
const int NEG399 = -A399;
const int? MAYBE399 = ();
const int DEF399 = MAYBE399 ?: 0;
const string TEMPLATE399 = string `${A399}-${S399}`;
const int SHIFTED399 = A399 << 2;
const int BITS399 = SHIFTED399 | (B399 & 7) ^ 1;

function run399() returns int {
    string s = string `${F399}${D399}${S399}${LIST399.length()}${MAP399.length()}${TEMPLATE399}${NESTED399.length()}`;
    return s.length() + PICK399 + NEG399 + DEF399 + BITS399;
}

const int A400 = 3;
const int B400 = A400 * 7 + 2;
const int C400 = (B400 - A400) % 5;
const float F400 = <float>B400 / 2.0;
const decimal D400 = 1.5d * 3;
const string S400 = "prefix" + "x";
const boolean FLAG400 = B400 > 10;
const int[] LIST400 = [A400, B400, C400];
const map<int> MAP400 = {a: A400, b: B400};
const map<map<int>> NESTED400 = {x: MAP400, y: {c: C400}};
const int PICK400 = FLAG400 ? A400 : B400;
const int NEG400 = -A400;
const int? MAYBE400 = ();
const int DEF400 = MAYBE400 ?: 0;
const string TEMPLATE400 = string `${A400}-${S400}`;
const int SHIFTED400 = A400 << 2;
const int BITS400 = SHIFTED400 | (B400 & 7) ^ 1;

function run400() returns int {
    string s = string `${F400}${D400}${S400}${LIST400.length()}${MAP400.length()}${TEMPLATE400}${NESTED400.length()}`;
    return s.length() + PICK400 + NEG400 + DEF400 + BITS400;
}

const int A401 = 3;
const int B401 = A401 * 7 + 2;
const int C401 = (B401 - A401) % 5;
const float F401 = <float>B401 / 2.0;
const decimal D401 = 1.5d * 3;
const string S401 = "prefix" + "x";
const boolean FLAG401 = B401 > 10;
const int[] LIST401 = [A401, B401, C401];
const map<int> MAP401 = {a: A401, b: B401};
const map<map<int>> NESTED401 = {x: MAP401, y: {c: C401}};
const int PICK401 = FLAG401 ? A401 : B401;
const int NEG401 = -A401;
const int? MAYBE401 = ();
const int DEF401 = MAYBE401 ?: 0;
const string TEMPLATE401 = string `${A401}-${S401}`;
const int SHIFTED401 = A401 << 2;
const int BITS401 = SHIFTED401 | (B401 & 7) ^ 1;

function run401() returns int {
    string s = string `${F401}${D401}${S401}${LIST401.length()}${MAP401.length()}${TEMPLATE401}${NESTED401.length()}`;
    return s.length() + PICK401 + NEG401 + DEF401 + BITS401;
}

const int A402 = 3;
const int B402 = A402 * 7 + 2;
const int C402 = (B402 - A402) % 5;
const float F402 = <float>B402 / 2.0;
const decimal D402 = 1.5d * 3;
const string S402 = "prefix" + "x";
const boolean FLAG402 = B402 > 10;
const int[] LIST402 = [A402, B402, C402];
const map<int> MAP402 = {a: A402, b: B402};
const map<map<int>> NESTED402 = {x: MAP402, y: {c: C402}};
const int PICK402 = FLAG402 ? A402 : B402;
const int NEG402 = -A402;
const int? MAYBE402 = ();
const int DEF402 = MAYBE402 ?: 0;
const string TEMPLATE402 = string `${A402}-${S402}`;
const int SHIFTED402 = A402 << 2;
const int BITS402 = SHIFTED402 | (B402 & 7) ^ 1;

function run402() returns int {
    string s = string `${F402}${D402}${S402}${LIST402.length()}${MAP402.length()}${TEMPLATE402}${NESTED402.length()}`;
    return s.length() + PICK402 + NEG402 + DEF402 + BITS402;
}

const int A403 = 3;
const int B403 = A403 * 7 + 2;
const int C403 = (B403 - A403) % 5;
const float F403 = <float>B403 / 2.0;
const decimal D403 = 1.5d * 3;
const string S403 = "prefix" + "x";
const boolean FLAG403 = B403 > 10;
const int[] LIST403 = [A403, B403, C403];
const map<int> MAP403 = {a: A403, b: B403};
const map<map<int>> NESTED403 = {x: MAP403, y: {c: C403}};
const int PICK403 = FLAG403 ? A403 : B403;
const int NEG403 = -A403;
const int? MAYBE403 = ();
const int DEF403 = MAYBE403 ?: 0;
const string TEMPLATE403 = string `${A403}-${S403}`;
const int SHIFTED403 = A403 << 2;
const int BITS403 = SHIFTED403 | (B403 & 7) ^ 1;

function run403() returns int {
    string s = string `${F403}${D403}${S403}${LIST403.length()}${MAP403.length()}${TEMPLATE403}${NESTED403.length()}`;
    return s.length() + PICK403 + NEG403 + DEF403 + BITS403;
}

const int A404 = 3;
const int B404 = A404 * 7 + 2;
const int C404 = (B404 - A404) % 5;
const float F404 = <float>B404 / 2.0;
const decimal D404 = 1.5d * 3;
const string S404 = "prefix" + "x";
const boolean FLAG404 = B404 > 10;
const int[] LIST404 = [A404, B404, C404];
const map<int> MAP404 = {a: A404, b: B404};
const map<map<int>> NESTED404 = {x: MAP404, y: {c: C404}};
const int PICK404 = FLAG404 ? A404 : B404;
const int NEG404 = -A404;
const int? MAYBE404 = ();
const int DEF404 = MAYBE404 ?: 0;
const string TEMPLATE404 = string `${A404}-${S404}`;
const int SHIFTED404 = A404 << 2;
const int BITS404 = SHIFTED404 | (B404 & 7) ^ 1;

function run404() returns int {
    string s = string `${F404}${D404}${S404}${LIST404.length()}${MAP404.length()}${TEMPLATE404}${NESTED404.length()}`;
    return s.length() + PICK404 + NEG404 + DEF404 + BITS404;
}

const int A405 = 3;
const int B405 = A405 * 7 + 2;
const int C405 = (B405 - A405) % 5;
const float F405 = <float>B405 / 2.0;
const decimal D405 = 1.5d * 3;
const string S405 = "prefix" + "x";
const boolean FLAG405 = B405 > 10;
const int[] LIST405 = [A405, B405, C405];
const map<int> MAP405 = {a: A405, b: B405};
const map<map<int>> NESTED405 = {x: MAP405, y: {c: C405}};
const int PICK405 = FLAG405 ? A405 : B405;
const int NEG405 = -A405;
const int? MAYBE405 = ();
const int DEF405 = MAYBE405 ?: 0;
const string TEMPLATE405 = string `${A405}-${S405}`;
const int SHIFTED405 = A405 << 2;
const int BITS405 = SHIFTED405 | (B405 & 7) ^ 1;

function run405() returns int {
    string s = string `${F405}${D405}${S405}${LIST405.length()}${MAP405.length()}${TEMPLATE405}${NESTED405.length()}`;
    return s.length() + PICK405 + NEG405 + DEF405 + BITS405;
}

const int A406 = 3;
const int B406 = A406 * 7 + 2;
const int C406 = (B406 - A406) % 5;
const float F406 = <float>B406 / 2.0;
const decimal D406 = 1.5d * 3;
const string S406 = "prefix" + "x";
const boolean FLAG406 = B406 > 10;
const int[] LIST406 = [A406, B406, C406];
const map<int> MAP406 = {a: A406, b: B406};
const map<map<int>> NESTED406 = {x: MAP406, y: {c: C406}};
const int PICK406 = FLAG406 ? A406 : B406;
const int NEG406 = -A406;
const int? MAYBE406 = ();
const int DEF406 = MAYBE406 ?: 0;
const string TEMPLATE406 = string `${A406}-${S406}`;
const int SHIFTED406 = A406 << 2;
const int BITS406 = SHIFTED406 | (B406 & 7) ^ 1;

function run406() returns int {
    string s = string `${F406}${D406}${S406}${LIST406.length()}${MAP406.length()}${TEMPLATE406}${NESTED406.length()}`;
    return s.length() + PICK406 + NEG406 + DEF406 + BITS406;
}

const int A407 = 3;
const int B407 = A407 * 7 + 2;
const int C407 = (B407 - A407) % 5;
const float F407 = <float>B407 / 2.0;
const decimal D407 = 1.5d * 3;
const string S407 = "prefix" + "x";
const boolean FLAG407 = B407 > 10;
const int[] LIST407 = [A407, B407, C407];
const map<int> MAP407 = {a: A407, b: B407};
const map<map<int>> NESTED407 = {x: MAP407, y: {c: C407}};
const int PICK407 = FLAG407 ? A407 : B407;
const int NEG407 = -A407;
const int? MAYBE407 = ();
const int DEF407 = MAYBE407 ?: 0;
const string TEMPLATE407 = string `${A407}-${S407}`;
const int SHIFTED407 = A407 << 2;
const int BITS407 = SHIFTED407 | (B407 & 7) ^ 1;

function run407() returns int {
    string s = string `${F407}${D407}${S407}${LIST407.length()}${MAP407.length()}${TEMPLATE407}${NESTED407.length()}`;
    return s.length() + PICK407 + NEG407 + DEF407 + BITS407;
}

const int A408 = 3;
const int B408 = A408 * 7 + 2;
const int C408 = (B408 - A408) % 5;
const float F408 = <float>B408 / 2.0;
const decimal D408 = 1.5d * 3;
const string S408 = "prefix" + "x";
const boolean FLAG408 = B408 > 10;
const int[] LIST408 = [A408, B408, C408];
const map<int> MAP408 = {a: A408, b: B408};
const map<map<int>> NESTED408 = {x: MAP408, y: {c: C408}};
const int PICK408 = FLAG408 ? A408 : B408;
const int NEG408 = -A408;
const int? MAYBE408 = ();
const int DEF408 = MAYBE408 ?: 0;
const string TEMPLATE408 = string `${A408}-${S408}`;
const int SHIFTED408 = A408 << 2;
const int BITS408 = SHIFTED408 | (B408 & 7) ^ 1;

function run408() returns int {
    string s = string `${F408}${D408}${S408}${LIST408.length()}${MAP408.length()}${TEMPLATE408}${NESTED408.length()}`;
    return s.length() + PICK408 + NEG408 + DEF408 + BITS408;
}

const int A409 = 3;
const int B409 = A409 * 7 + 2;
const int C409 = (B409 - A409) % 5;
const float F409 = <float>B409 / 2.0;
const decimal D409 = 1.5d * 3;
const string S409 = "prefix" + "x";
const boolean FLAG409 = B409 > 10;
const int[] LIST409 = [A409, B409, C409];
const map<int> MAP409 = {a: A409, b: B409};
const map<map<int>> NESTED409 = {x: MAP409, y: {c: C409}};
const int PICK409 = FLAG409 ? A409 : B409;
const int NEG409 = -A409;
const int? MAYBE409 = ();
const int DEF409 = MAYBE409 ?: 0;
const string TEMPLATE409 = string `${A409}-${S409}`;
const int SHIFTED409 = A409 << 2;
const int BITS409 = SHIFTED409 | (B409 & 7) ^ 1;

function run409() returns int {
    string s = string `${F409}${D409}${S409}${LIST409.length()}${MAP409.length()}${TEMPLATE409}${NESTED409.length()}`;
    return s.length() + PICK409 + NEG409 + DEF409 + BITS409;
}

const int A410 = 3;
const int B410 = A410 * 7 + 2;
const int C410 = (B410 - A410) % 5;
const float F410 = <float>B410 / 2.0;
const decimal D410 = 1.5d * 3;
const string S410 = "prefix" + "x";
const boolean FLAG410 = B410 > 10;
const int[] LIST410 = [A410, B410, C410];
const map<int> MAP410 = {a: A410, b: B410};
const map<map<int>> NESTED410 = {x: MAP410, y: {c: C410}};
const int PICK410 = FLAG410 ? A410 : B410;
const int NEG410 = -A410;
const int? MAYBE410 = ();
const int DEF410 = MAYBE410 ?: 0;
const string TEMPLATE410 = string `${A410}-${S410}`;
const int SHIFTED410 = A410 << 2;
const int BITS410 = SHIFTED410 | (B410 & 7) ^ 1;

function run410() returns int {
    string s = string `${F410}${D410}${S410}${LIST410.length()}${MAP410.length()}${TEMPLATE410}${NESTED410.length()}`;
    return s.length() + PICK410 + NEG410 + DEF410 + BITS410;
}

const int A411 = 3;
const int B411 = A411 * 7 + 2;
const int C411 = (B411 - A411) % 5;
const float F411 = <float>B411 / 2.0;
const decimal D411 = 1.5d * 3;
const string S411 = "prefix" + "x";
const boolean FLAG411 = B411 > 10;
const int[] LIST411 = [A411, B411, C411];
const map<int> MAP411 = {a: A411, b: B411};
const map<map<int>> NESTED411 = {x: MAP411, y: {c: C411}};
const int PICK411 = FLAG411 ? A411 : B411;
const int NEG411 = -A411;
const int? MAYBE411 = ();
const int DEF411 = MAYBE411 ?: 0;
const string TEMPLATE411 = string `${A411}-${S411}`;
const int SHIFTED411 = A411 << 2;
const int BITS411 = SHIFTED411 | (B411 & 7) ^ 1;

function run411() returns int {
    string s = string `${F411}${D411}${S411}${LIST411.length()}${MAP411.length()}${TEMPLATE411}${NESTED411.length()}`;
    return s.length() + PICK411 + NEG411 + DEF411 + BITS411;
}

const int A412 = 3;
const int B412 = A412 * 7 + 2;
const int C412 = (B412 - A412) % 5;
const float F412 = <float>B412 / 2.0;
const decimal D412 = 1.5d * 3;
const string S412 = "prefix" + "x";
const boolean FLAG412 = B412 > 10;
const int[] LIST412 = [A412, B412, C412];
const map<int> MAP412 = {a: A412, b: B412};
const map<map<int>> NESTED412 = {x: MAP412, y: {c: C412}};
const int PICK412 = FLAG412 ? A412 : B412;
const int NEG412 = -A412;
const int? MAYBE412 = ();
const int DEF412 = MAYBE412 ?: 0;
const string TEMPLATE412 = string `${A412}-${S412}`;
const int SHIFTED412 = A412 << 2;
const int BITS412 = SHIFTED412 | (B412 & 7) ^ 1;

function run412() returns int {
    string s = string `${F412}${D412}${S412}${LIST412.length()}${MAP412.length()}${TEMPLATE412}${NESTED412.length()}`;
    return s.length() + PICK412 + NEG412 + DEF412 + BITS412;
}

const int A413 = 3;
const int B413 = A413 * 7 + 2;
const int C413 = (B413 - A413) % 5;
const float F413 = <float>B413 / 2.0;
const decimal D413 = 1.5d * 3;
const string S413 = "prefix" + "x";
const boolean FLAG413 = B413 > 10;
const int[] LIST413 = [A413, B413, C413];
const map<int> MAP413 = {a: A413, b: B413};
const map<map<int>> NESTED413 = {x: MAP413, y: {c: C413}};
const int PICK413 = FLAG413 ? A413 : B413;
const int NEG413 = -A413;
const int? MAYBE413 = ();
const int DEF413 = MAYBE413 ?: 0;
const string TEMPLATE413 = string `${A413}-${S413}`;
const int SHIFTED413 = A413 << 2;
const int BITS413 = SHIFTED413 | (B413 & 7) ^ 1;

function run413() returns int {
    string s = string `${F413}${D413}${S413}${LIST413.length()}${MAP413.length()}${TEMPLATE413}${NESTED413.length()}`;
    return s.length() + PICK413 + NEG413 + DEF413 + BITS413;
}

const int A414 = 3;
const int B414 = A414 * 7 + 2;
const int C414 = (B414 - A414) % 5;
const float F414 = <float>B414 / 2.0;
const decimal D414 = 1.5d * 3;
const string S414 = "prefix" + "x";
const boolean FLAG414 = B414 > 10;
const int[] LIST414 = [A414, B414, C414];
const map<int> MAP414 = {a: A414, b: B414};
const map<map<int>> NESTED414 = {x: MAP414, y: {c: C414}};
const int PICK414 = FLAG414 ? A414 : B414;
const int NEG414 = -A414;
const int? MAYBE414 = ();
const int DEF414 = MAYBE414 ?: 0;
const string TEMPLATE414 = string `${A414}-${S414}`;
const int SHIFTED414 = A414 << 2;
const int BITS414 = SHIFTED414 | (B414 & 7) ^ 1;

function run414() returns int {
    string s = string `${F414}${D414}${S414}${LIST414.length()}${MAP414.length()}${TEMPLATE414}${NESTED414.length()}`;
    return s.length() + PICK414 + NEG414 + DEF414 + BITS414;
}

const int A415 = 3;
const int B415 = A415 * 7 + 2;
const int C415 = (B415 - A415) % 5;
const float F415 = <float>B415 / 2.0;
const decimal D415 = 1.5d * 3;
const string S415 = "prefix" + "x";
const boolean FLAG415 = B415 > 10;
const int[] LIST415 = [A415, B415, C415];
const map<int> MAP415 = {a: A415, b: B415};
const map<map<int>> NESTED415 = {x: MAP415, y: {c: C415}};
const int PICK415 = FLAG415 ? A415 : B415;
const int NEG415 = -A415;
const int? MAYBE415 = ();
const int DEF415 = MAYBE415 ?: 0;
const string TEMPLATE415 = string `${A415}-${S415}`;
const int SHIFTED415 = A415 << 2;
const int BITS415 = SHIFTED415 | (B415 & 7) ^ 1;

function run415() returns int {
    string s = string `${F415}${D415}${S415}${LIST415.length()}${MAP415.length()}${TEMPLATE415}${NESTED415.length()}`;
    return s.length() + PICK415 + NEG415 + DEF415 + BITS415;
}

const int A416 = 3;
const int B416 = A416 * 7 + 2;
const int C416 = (B416 - A416) % 5;
const float F416 = <float>B416 / 2.0;
const decimal D416 = 1.5d * 3;
const string S416 = "prefix" + "x";
const boolean FLAG416 = B416 > 10;
const int[] LIST416 = [A416, B416, C416];
const map<int> MAP416 = {a: A416, b: B416};
const map<map<int>> NESTED416 = {x: MAP416, y: {c: C416}};
const int PICK416 = FLAG416 ? A416 : B416;
const int NEG416 = -A416;
const int? MAYBE416 = ();
const int DEF416 = MAYBE416 ?: 0;
const string TEMPLATE416 = string `${A416}-${S416}`;
const int SHIFTED416 = A416 << 2;
const int BITS416 = SHIFTED416 | (B416 & 7) ^ 1;

function run416() returns int {
    string s = string `${F416}${D416}${S416}${LIST416.length()}${MAP416.length()}${TEMPLATE416}${NESTED416.length()}`;
    return s.length() + PICK416 + NEG416 + DEF416 + BITS416;
}

const int A417 = 3;
const int B417 = A417 * 7 + 2;
const int C417 = (B417 - A417) % 5;
const float F417 = <float>B417 / 2.0;
const decimal D417 = 1.5d * 3;
const string S417 = "prefix" + "x";
const boolean FLAG417 = B417 > 10;
const int[] LIST417 = [A417, B417, C417];
const map<int> MAP417 = {a: A417, b: B417};
const map<map<int>> NESTED417 = {x: MAP417, y: {c: C417}};
const int PICK417 = FLAG417 ? A417 : B417;
const int NEG417 = -A417;
const int? MAYBE417 = ();
const int DEF417 = MAYBE417 ?: 0;
const string TEMPLATE417 = string `${A417}-${S417}`;
const int SHIFTED417 = A417 << 2;
const int BITS417 = SHIFTED417 | (B417 & 7) ^ 1;

function run417() returns int {
    string s = string `${F417}${D417}${S417}${LIST417.length()}${MAP417.length()}${TEMPLATE417}${NESTED417.length()}`;
    return s.length() + PICK417 + NEG417 + DEF417 + BITS417;
}

const int A418 = 3;
const int B418 = A418 * 7 + 2;
const int C418 = (B418 - A418) % 5;
const float F418 = <float>B418 / 2.0;
const decimal D418 = 1.5d * 3;
const string S418 = "prefix" + "x";
const boolean FLAG418 = B418 > 10;
const int[] LIST418 = [A418, B418, C418];
const map<int> MAP418 = {a: A418, b: B418};
const map<map<int>> NESTED418 = {x: MAP418, y: {c: C418}};
const int PICK418 = FLAG418 ? A418 : B418;
const int NEG418 = -A418;
const int? MAYBE418 = ();
const int DEF418 = MAYBE418 ?: 0;
const string TEMPLATE418 = string `${A418}-${S418}`;
const int SHIFTED418 = A418 << 2;
const int BITS418 = SHIFTED418 | (B418 & 7) ^ 1;

function run418() returns int {
    string s = string `${F418}${D418}${S418}${LIST418.length()}${MAP418.length()}${TEMPLATE418}${NESTED418.length()}`;
    return s.length() + PICK418 + NEG418 + DEF418 + BITS418;
}

const int A419 = 3;
const int B419 = A419 * 7 + 2;
const int C419 = (B419 - A419) % 5;
const float F419 = <float>B419 / 2.0;
const decimal D419 = 1.5d * 3;
const string S419 = "prefix" + "x";
const boolean FLAG419 = B419 > 10;
const int[] LIST419 = [A419, B419, C419];
const map<int> MAP419 = {a: A419, b: B419};
const map<map<int>> NESTED419 = {x: MAP419, y: {c: C419}};
const int PICK419 = FLAG419 ? A419 : B419;
const int NEG419 = -A419;
const int? MAYBE419 = ();
const int DEF419 = MAYBE419 ?: 0;
const string TEMPLATE419 = string `${A419}-${S419}`;
const int SHIFTED419 = A419 << 2;
const int BITS419 = SHIFTED419 | (B419 & 7) ^ 1;

function run419() returns int {
    string s = string `${F419}${D419}${S419}${LIST419.length()}${MAP419.length()}${TEMPLATE419}${NESTED419.length()}`;
    return s.length() + PICK419 + NEG419 + DEF419 + BITS419;
}

const int A420 = 3;
const int B420 = A420 * 7 + 2;
const int C420 = (B420 - A420) % 5;
const float F420 = <float>B420 / 2.0;
const decimal D420 = 1.5d * 3;
const string S420 = "prefix" + "x";
const boolean FLAG420 = B420 > 10;
const int[] LIST420 = [A420, B420, C420];
const map<int> MAP420 = {a: A420, b: B420};
const map<map<int>> NESTED420 = {x: MAP420, y: {c: C420}};
const int PICK420 = FLAG420 ? A420 : B420;
const int NEG420 = -A420;
const int? MAYBE420 = ();
const int DEF420 = MAYBE420 ?: 0;
const string TEMPLATE420 = string `${A420}-${S420}`;
const int SHIFTED420 = A420 << 2;
const int BITS420 = SHIFTED420 | (B420 & 7) ^ 1;

function run420() returns int {
    string s = string `${F420}${D420}${S420}${LIST420.length()}${MAP420.length()}${TEMPLATE420}${NESTED420.length()}`;
    return s.length() + PICK420 + NEG420 + DEF420 + BITS420;
}

const int A421 = 3;
const int B421 = A421 * 7 + 2;
const int C421 = (B421 - A421) % 5;
const float F421 = <float>B421 / 2.0;
const decimal D421 = 1.5d * 3;
const string S421 = "prefix" + "x";
const boolean FLAG421 = B421 > 10;
const int[] LIST421 = [A421, B421, C421];
const map<int> MAP421 = {a: A421, b: B421};
const map<map<int>> NESTED421 = {x: MAP421, y: {c: C421}};
const int PICK421 = FLAG421 ? A421 : B421;
const int NEG421 = -A421;
const int? MAYBE421 = ();
const int DEF421 = MAYBE421 ?: 0;
const string TEMPLATE421 = string `${A421}-${S421}`;
const int SHIFTED421 = A421 << 2;
const int BITS421 = SHIFTED421 | (B421 & 7) ^ 1;

function run421() returns int {
    string s = string `${F421}${D421}${S421}${LIST421.length()}${MAP421.length()}${TEMPLATE421}${NESTED421.length()}`;
    return s.length() + PICK421 + NEG421 + DEF421 + BITS421;
}

const int A422 = 3;
const int B422 = A422 * 7 + 2;
const int C422 = (B422 - A422) % 5;
const float F422 = <float>B422 / 2.0;
const decimal D422 = 1.5d * 3;
const string S422 = "prefix" + "x";
const boolean FLAG422 = B422 > 10;
const int[] LIST422 = [A422, B422, C422];
const map<int> MAP422 = {a: A422, b: B422};
const map<map<int>> NESTED422 = {x: MAP422, y: {c: C422}};
const int PICK422 = FLAG422 ? A422 : B422;
const int NEG422 = -A422;
const int? MAYBE422 = ();
const int DEF422 = MAYBE422 ?: 0;
const string TEMPLATE422 = string `${A422}-${S422}`;
const int SHIFTED422 = A422 << 2;
const int BITS422 = SHIFTED422 | (B422 & 7) ^ 1;

function run422() returns int {
    string s = string `${F422}${D422}${S422}${LIST422.length()}${MAP422.length()}${TEMPLATE422}${NESTED422.length()}`;
    return s.length() + PICK422 + NEG422 + DEF422 + BITS422;
}

const int A423 = 3;
const int B423 = A423 * 7 + 2;
const int C423 = (B423 - A423) % 5;
const float F423 = <float>B423 / 2.0;
const decimal D423 = 1.5d * 3;
const string S423 = "prefix" + "x";
const boolean FLAG423 = B423 > 10;
const int[] LIST423 = [A423, B423, C423];
const map<int> MAP423 = {a: A423, b: B423};
const map<map<int>> NESTED423 = {x: MAP423, y: {c: C423}};
const int PICK423 = FLAG423 ? A423 : B423;
const int NEG423 = -A423;
const int? MAYBE423 = ();
const int DEF423 = MAYBE423 ?: 0;
const string TEMPLATE423 = string `${A423}-${S423}`;
const int SHIFTED423 = A423 << 2;
const int BITS423 = SHIFTED423 | (B423 & 7) ^ 1;

function run423() returns int {
    string s = string `${F423}${D423}${S423}${LIST423.length()}${MAP423.length()}${TEMPLATE423}${NESTED423.length()}`;
    return s.length() + PICK423 + NEG423 + DEF423 + BITS423;
}

const int A424 = 3;
const int B424 = A424 * 7 + 2;
const int C424 = (B424 - A424) % 5;
const float F424 = <float>B424 / 2.0;
const decimal D424 = 1.5d * 3;
const string S424 = "prefix" + "x";
const boolean FLAG424 = B424 > 10;
const int[] LIST424 = [A424, B424, C424];
const map<int> MAP424 = {a: A424, b: B424};
const map<map<int>> NESTED424 = {x: MAP424, y: {c: C424}};
const int PICK424 = FLAG424 ? A424 : B424;
const int NEG424 = -A424;
const int? MAYBE424 = ();
const int DEF424 = MAYBE424 ?: 0;
const string TEMPLATE424 = string `${A424}-${S424}`;
const int SHIFTED424 = A424 << 2;
const int BITS424 = SHIFTED424 | (B424 & 7) ^ 1;

function run424() returns int {
    string s = string `${F424}${D424}${S424}${LIST424.length()}${MAP424.length()}${TEMPLATE424}${NESTED424.length()}`;
    return s.length() + PICK424 + NEG424 + DEF424 + BITS424;
}

const int A425 = 3;
const int B425 = A425 * 7 + 2;
const int C425 = (B425 - A425) % 5;
const float F425 = <float>B425 / 2.0;
const decimal D425 = 1.5d * 3;
const string S425 = "prefix" + "x";
const boolean FLAG425 = B425 > 10;
const int[] LIST425 = [A425, B425, C425];
const map<int> MAP425 = {a: A425, b: B425};
const map<map<int>> NESTED425 = {x: MAP425, y: {c: C425}};
const int PICK425 = FLAG425 ? A425 : B425;
const int NEG425 = -A425;
const int? MAYBE425 = ();
const int DEF425 = MAYBE425 ?: 0;
const string TEMPLATE425 = string `${A425}-${S425}`;
const int SHIFTED425 = A425 << 2;
const int BITS425 = SHIFTED425 | (B425 & 7) ^ 1;

function run425() returns int {
    string s = string `${F425}${D425}${S425}${LIST425.length()}${MAP425.length()}${TEMPLATE425}${NESTED425.length()}`;
    return s.length() + PICK425 + NEG425 + DEF425 + BITS425;
}

const int A426 = 3;
const int B426 = A426 * 7 + 2;
const int C426 = (B426 - A426) % 5;
const float F426 = <float>B426 / 2.0;
const decimal D426 = 1.5d * 3;
const string S426 = "prefix" + "x";
const boolean FLAG426 = B426 > 10;
const int[] LIST426 = [A426, B426, C426];
const map<int> MAP426 = {a: A426, b: B426};
const map<map<int>> NESTED426 = {x: MAP426, y: {c: C426}};
const int PICK426 = FLAG426 ? A426 : B426;
const int NEG426 = -A426;
const int? MAYBE426 = ();
const int DEF426 = MAYBE426 ?: 0;
const string TEMPLATE426 = string `${A426}-${S426}`;
const int SHIFTED426 = A426 << 2;
const int BITS426 = SHIFTED426 | (B426 & 7) ^ 1;

function run426() returns int {
    string s = string `${F426}${D426}${S426}${LIST426.length()}${MAP426.length()}${TEMPLATE426}${NESTED426.length()}`;
    return s.length() + PICK426 + NEG426 + DEF426 + BITS426;
}

const int A427 = 3;
const int B427 = A427 * 7 + 2;
const int C427 = (B427 - A427) % 5;
const float F427 = <float>B427 / 2.0;
const decimal D427 = 1.5d * 3;
const string S427 = "prefix" + "x";
const boolean FLAG427 = B427 > 10;
const int[] LIST427 = [A427, B427, C427];
const map<int> MAP427 = {a: A427, b: B427};
const map<map<int>> NESTED427 = {x: MAP427, y: {c: C427}};
const int PICK427 = FLAG427 ? A427 : B427;
const int NEG427 = -A427;
const int? MAYBE427 = ();
const int DEF427 = MAYBE427 ?: 0;
const string TEMPLATE427 = string `${A427}-${S427}`;
const int SHIFTED427 = A427 << 2;
const int BITS427 = SHIFTED427 | (B427 & 7) ^ 1;

function run427() returns int {
    string s = string `${F427}${D427}${S427}${LIST427.length()}${MAP427.length()}${TEMPLATE427}${NESTED427.length()}`;
    return s.length() + PICK427 + NEG427 + DEF427 + BITS427;
}

const int A428 = 3;
const int B428 = A428 * 7 + 2;
const int C428 = (B428 - A428) % 5;
const float F428 = <float>B428 / 2.0;
const decimal D428 = 1.5d * 3;
const string S428 = "prefix" + "x";
const boolean FLAG428 = B428 > 10;
const int[] LIST428 = [A428, B428, C428];
const map<int> MAP428 = {a: A428, b: B428};
const map<map<int>> NESTED428 = {x: MAP428, y: {c: C428}};
const int PICK428 = FLAG428 ? A428 : B428;
const int NEG428 = -A428;
const int? MAYBE428 = ();
const int DEF428 = MAYBE428 ?: 0;
const string TEMPLATE428 = string `${A428}-${S428}`;
const int SHIFTED428 = A428 << 2;
const int BITS428 = SHIFTED428 | (B428 & 7) ^ 1;

function run428() returns int {
    string s = string `${F428}${D428}${S428}${LIST428.length()}${MAP428.length()}${TEMPLATE428}${NESTED428.length()}`;
    return s.length() + PICK428 + NEG428 + DEF428 + BITS428;
}

const int A429 = 3;
const int B429 = A429 * 7 + 2;
const int C429 = (B429 - A429) % 5;
const float F429 = <float>B429 / 2.0;
const decimal D429 = 1.5d * 3;
const string S429 = "prefix" + "x";
const boolean FLAG429 = B429 > 10;
const int[] LIST429 = [A429, B429, C429];
const map<int> MAP429 = {a: A429, b: B429};
const map<map<int>> NESTED429 = {x: MAP429, y: {c: C429}};
const int PICK429 = FLAG429 ? A429 : B429;
const int NEG429 = -A429;
const int? MAYBE429 = ();
const int DEF429 = MAYBE429 ?: 0;
const string TEMPLATE429 = string `${A429}-${S429}`;
const int SHIFTED429 = A429 << 2;
const int BITS429 = SHIFTED429 | (B429 & 7) ^ 1;

function run429() returns int {
    string s = string `${F429}${D429}${S429}${LIST429.length()}${MAP429.length()}${TEMPLATE429}${NESTED429.length()}`;
    return s.length() + PICK429 + NEG429 + DEF429 + BITS429;
}

const int A430 = 3;
const int B430 = A430 * 7 + 2;
const int C430 = (B430 - A430) % 5;
const float F430 = <float>B430 / 2.0;
const decimal D430 = 1.5d * 3;
const string S430 = "prefix" + "x";
const boolean FLAG430 = B430 > 10;
const int[] LIST430 = [A430, B430, C430];
const map<int> MAP430 = {a: A430, b: B430};
const map<map<int>> NESTED430 = {x: MAP430, y: {c: C430}};
const int PICK430 = FLAG430 ? A430 : B430;
const int NEG430 = -A430;
const int? MAYBE430 = ();
const int DEF430 = MAYBE430 ?: 0;
const string TEMPLATE430 = string `${A430}-${S430}`;
const int SHIFTED430 = A430 << 2;
const int BITS430 = SHIFTED430 | (B430 & 7) ^ 1;

function run430() returns int {
    string s = string `${F430}${D430}${S430}${LIST430.length()}${MAP430.length()}${TEMPLATE430}${NESTED430.length()}`;
    return s.length() + PICK430 + NEG430 + DEF430 + BITS430;
}

const int A431 = 3;
const int B431 = A431 * 7 + 2;
const int C431 = (B431 - A431) % 5;
const float F431 = <float>B431 / 2.0;
const decimal D431 = 1.5d * 3;
const string S431 = "prefix" + "x";
const boolean FLAG431 = B431 > 10;
const int[] LIST431 = [A431, B431, C431];
const map<int> MAP431 = {a: A431, b: B431};
const map<map<int>> NESTED431 = {x: MAP431, y: {c: C431}};
const int PICK431 = FLAG431 ? A431 : B431;
const int NEG431 = -A431;
const int? MAYBE431 = ();
const int DEF431 = MAYBE431 ?: 0;
const string TEMPLATE431 = string `${A431}-${S431}`;
const int SHIFTED431 = A431 << 2;
const int BITS431 = SHIFTED431 | (B431 & 7) ^ 1;

function run431() returns int {
    string s = string `${F431}${D431}${S431}${LIST431.length()}${MAP431.length()}${TEMPLATE431}${NESTED431.length()}`;
    return s.length() + PICK431 + NEG431 + DEF431 + BITS431;
}

const int A432 = 3;
const int B432 = A432 * 7 + 2;
const int C432 = (B432 - A432) % 5;
const float F432 = <float>B432 / 2.0;
const decimal D432 = 1.5d * 3;
const string S432 = "prefix" + "x";
const boolean FLAG432 = B432 > 10;
const int[] LIST432 = [A432, B432, C432];
const map<int> MAP432 = {a: A432, b: B432};
const map<map<int>> NESTED432 = {x: MAP432, y: {c: C432}};
const int PICK432 = FLAG432 ? A432 : B432;
const int NEG432 = -A432;
const int? MAYBE432 = ();
const int DEF432 = MAYBE432 ?: 0;
const string TEMPLATE432 = string `${A432}-${S432}`;
const int SHIFTED432 = A432 << 2;
const int BITS432 = SHIFTED432 | (B432 & 7) ^ 1;

function run432() returns int {
    string s = string `${F432}${D432}${S432}${LIST432.length()}${MAP432.length()}${TEMPLATE432}${NESTED432.length()}`;
    return s.length() + PICK432 + NEG432 + DEF432 + BITS432;
}

const int A433 = 3;
const int B433 = A433 * 7 + 2;
const int C433 = (B433 - A433) % 5;
const float F433 = <float>B433 / 2.0;
const decimal D433 = 1.5d * 3;
const string S433 = "prefix" + "x";
const boolean FLAG433 = B433 > 10;
const int[] LIST433 = [A433, B433, C433];
const map<int> MAP433 = {a: A433, b: B433};
const map<map<int>> NESTED433 = {x: MAP433, y: {c: C433}};
const int PICK433 = FLAG433 ? A433 : B433;
const int NEG433 = -A433;
const int? MAYBE433 = ();
const int DEF433 = MAYBE433 ?: 0;
const string TEMPLATE433 = string `${A433}-${S433}`;
const int SHIFTED433 = A433 << 2;
const int BITS433 = SHIFTED433 | (B433 & 7) ^ 1;

function run433() returns int {
    string s = string `${F433}${D433}${S433}${LIST433.length()}${MAP433.length()}${TEMPLATE433}${NESTED433.length()}`;
    return s.length() + PICK433 + NEG433 + DEF433 + BITS433;
}

const int A434 = 3;
const int B434 = A434 * 7 + 2;
const int C434 = (B434 - A434) % 5;
const float F434 = <float>B434 / 2.0;
const decimal D434 = 1.5d * 3;
const string S434 = "prefix" + "x";
const boolean FLAG434 = B434 > 10;
const int[] LIST434 = [A434, B434, C434];
const map<int> MAP434 = {a: A434, b: B434};
const map<map<int>> NESTED434 = {x: MAP434, y: {c: C434}};
const int PICK434 = FLAG434 ? A434 : B434;
const int NEG434 = -A434;
const int? MAYBE434 = ();
const int DEF434 = MAYBE434 ?: 0;
const string TEMPLATE434 = string `${A434}-${S434}`;
const int SHIFTED434 = A434 << 2;
const int BITS434 = SHIFTED434 | (B434 & 7) ^ 1;

function run434() returns int {
    string s = string `${F434}${D434}${S434}${LIST434.length()}${MAP434.length()}${TEMPLATE434}${NESTED434.length()}`;
    return s.length() + PICK434 + NEG434 + DEF434 + BITS434;
}

const int A435 = 3;
const int B435 = A435 * 7 + 2;
const int C435 = (B435 - A435) % 5;
const float F435 = <float>B435 / 2.0;
const decimal D435 = 1.5d * 3;
const string S435 = "prefix" + "x";
const boolean FLAG435 = B435 > 10;
const int[] LIST435 = [A435, B435, C435];
const map<int> MAP435 = {a: A435, b: B435};
const map<map<int>> NESTED435 = {x: MAP435, y: {c: C435}};
const int PICK435 = FLAG435 ? A435 : B435;
const int NEG435 = -A435;
const int? MAYBE435 = ();
const int DEF435 = MAYBE435 ?: 0;
const string TEMPLATE435 = string `${A435}-${S435}`;
const int SHIFTED435 = A435 << 2;
const int BITS435 = SHIFTED435 | (B435 & 7) ^ 1;

function run435() returns int {
    string s = string `${F435}${D435}${S435}${LIST435.length()}${MAP435.length()}${TEMPLATE435}${NESTED435.length()}`;
    return s.length() + PICK435 + NEG435 + DEF435 + BITS435;
}

const int A436 = 3;
const int B436 = A436 * 7 + 2;
const int C436 = (B436 - A436) % 5;
const float F436 = <float>B436 / 2.0;
const decimal D436 = 1.5d * 3;
const string S436 = "prefix" + "x";
const boolean FLAG436 = B436 > 10;
const int[] LIST436 = [A436, B436, C436];
const map<int> MAP436 = {a: A436, b: B436};
const map<map<int>> NESTED436 = {x: MAP436, y: {c: C436}};
const int PICK436 = FLAG436 ? A436 : B436;
const int NEG436 = -A436;
const int? MAYBE436 = ();
const int DEF436 = MAYBE436 ?: 0;
const string TEMPLATE436 = string `${A436}-${S436}`;
const int SHIFTED436 = A436 << 2;
const int BITS436 = SHIFTED436 | (B436 & 7) ^ 1;

function run436() returns int {
    string s = string `${F436}${D436}${S436}${LIST436.length()}${MAP436.length()}${TEMPLATE436}${NESTED436.length()}`;
    return s.length() + PICK436 + NEG436 + DEF436 + BITS436;
}

const int A437 = 3;
const int B437 = A437 * 7 + 2;
const int C437 = (B437 - A437) % 5;
const float F437 = <float>B437 / 2.0;
const decimal D437 = 1.5d * 3;
const string S437 = "prefix" + "x";
const boolean FLAG437 = B437 > 10;
const int[] LIST437 = [A437, B437, C437];
const map<int> MAP437 = {a: A437, b: B437};
const map<map<int>> NESTED437 = {x: MAP437, y: {c: C437}};
const int PICK437 = FLAG437 ? A437 : B437;
const int NEG437 = -A437;
const int? MAYBE437 = ();
const int DEF437 = MAYBE437 ?: 0;
const string TEMPLATE437 = string `${A437}-${S437}`;
const int SHIFTED437 = A437 << 2;
const int BITS437 = SHIFTED437 | (B437 & 7) ^ 1;

function run437() returns int {
    string s = string `${F437}${D437}${S437}${LIST437.length()}${MAP437.length()}${TEMPLATE437}${NESTED437.length()}`;
    return s.length() + PICK437 + NEG437 + DEF437 + BITS437;
}

const int A438 = 3;
const int B438 = A438 * 7 + 2;
const int C438 = (B438 - A438) % 5;
const float F438 = <float>B438 / 2.0;
const decimal D438 = 1.5d * 3;
const string S438 = "prefix" + "x";
const boolean FLAG438 = B438 > 10;
const int[] LIST438 = [A438, B438, C438];
const map<int> MAP438 = {a: A438, b: B438};
const map<map<int>> NESTED438 = {x: MAP438, y: {c: C438}};
const int PICK438 = FLAG438 ? A438 : B438;
const int NEG438 = -A438;
const int? MAYBE438 = ();
const int DEF438 = MAYBE438 ?: 0;
const string TEMPLATE438 = string `${A438}-${S438}`;
const int SHIFTED438 = A438 << 2;
const int BITS438 = SHIFTED438 | (B438 & 7) ^ 1;

function run438() returns int {
    string s = string `${F438}${D438}${S438}${LIST438.length()}${MAP438.length()}${TEMPLATE438}${NESTED438.length()}`;
    return s.length() + PICK438 + NEG438 + DEF438 + BITS438;
}

const int A439 = 3;
const int B439 = A439 * 7 + 2;
const int C439 = (B439 - A439) % 5;
const float F439 = <float>B439 / 2.0;
const decimal D439 = 1.5d * 3;
const string S439 = "prefix" + "x";
const boolean FLAG439 = B439 > 10;
const int[] LIST439 = [A439, B439, C439];
const map<int> MAP439 = {a: A439, b: B439};
const map<map<int>> NESTED439 = {x: MAP439, y: {c: C439}};
const int PICK439 = FLAG439 ? A439 : B439;
const int NEG439 = -A439;
const int? MAYBE439 = ();
const int DEF439 = MAYBE439 ?: 0;
const string TEMPLATE439 = string `${A439}-${S439}`;
const int SHIFTED439 = A439 << 2;
const int BITS439 = SHIFTED439 | (B439 & 7) ^ 1;

function run439() returns int {
    string s = string `${F439}${D439}${S439}${LIST439.length()}${MAP439.length()}${TEMPLATE439}${NESTED439.length()}`;
    return s.length() + PICK439 + NEG439 + DEF439 + BITS439;
}

const int A440 = 3;
const int B440 = A440 * 7 + 2;
const int C440 = (B440 - A440) % 5;
const float F440 = <float>B440 / 2.0;
const decimal D440 = 1.5d * 3;
const string S440 = "prefix" + "x";
const boolean FLAG440 = B440 > 10;
const int[] LIST440 = [A440, B440, C440];
const map<int> MAP440 = {a: A440, b: B440};
const map<map<int>> NESTED440 = {x: MAP440, y: {c: C440}};
const int PICK440 = FLAG440 ? A440 : B440;
const int NEG440 = -A440;
const int? MAYBE440 = ();
const int DEF440 = MAYBE440 ?: 0;
const string TEMPLATE440 = string `${A440}-${S440}`;
const int SHIFTED440 = A440 << 2;
const int BITS440 = SHIFTED440 | (B440 & 7) ^ 1;

function run440() returns int {
    string s = string `${F440}${D440}${S440}${LIST440.length()}${MAP440.length()}${TEMPLATE440}${NESTED440.length()}`;
    return s.length() + PICK440 + NEG440 + DEF440 + BITS440;
}

const int A441 = 3;
const int B441 = A441 * 7 + 2;
const int C441 = (B441 - A441) % 5;
const float F441 = <float>B441 / 2.0;
const decimal D441 = 1.5d * 3;
const string S441 = "prefix" + "x";
const boolean FLAG441 = B441 > 10;
const int[] LIST441 = [A441, B441, C441];
const map<int> MAP441 = {a: A441, b: B441};
const map<map<int>> NESTED441 = {x: MAP441, y: {c: C441}};
const int PICK441 = FLAG441 ? A441 : B441;
const int NEG441 = -A441;
const int? MAYBE441 = ();
const int DEF441 = MAYBE441 ?: 0;
const string TEMPLATE441 = string `${A441}-${S441}`;
const int SHIFTED441 = A441 << 2;
const int BITS441 = SHIFTED441 | (B441 & 7) ^ 1;

function run441() returns int {
    string s = string `${F441}${D441}${S441}${LIST441.length()}${MAP441.length()}${TEMPLATE441}${NESTED441.length()}`;
    return s.length() + PICK441 + NEG441 + DEF441 + BITS441;
}

const int A442 = 3;
const int B442 = A442 * 7 + 2;
const int C442 = (B442 - A442) % 5;
const float F442 = <float>B442 / 2.0;
const decimal D442 = 1.5d * 3;
const string S442 = "prefix" + "x";
const boolean FLAG442 = B442 > 10;
const int[] LIST442 = [A442, B442, C442];
const map<int> MAP442 = {a: A442, b: B442};
const map<map<int>> NESTED442 = {x: MAP442, y: {c: C442}};
const int PICK442 = FLAG442 ? A442 : B442;
const int NEG442 = -A442;
const int? MAYBE442 = ();
const int DEF442 = MAYBE442 ?: 0;
const string TEMPLATE442 = string `${A442}-${S442}`;
const int SHIFTED442 = A442 << 2;
const int BITS442 = SHIFTED442 | (B442 & 7) ^ 1;

function run442() returns int {
    string s = string `${F442}${D442}${S442}${LIST442.length()}${MAP442.length()}${TEMPLATE442}${NESTED442.length()}`;
    return s.length() + PICK442 + NEG442 + DEF442 + BITS442;
}

const int A443 = 3;
const int B443 = A443 * 7 + 2;
const int C443 = (B443 - A443) % 5;
const float F443 = <float>B443 / 2.0;
const decimal D443 = 1.5d * 3;
const string S443 = "prefix" + "x";
const boolean FLAG443 = B443 > 10;
const int[] LIST443 = [A443, B443, C443];
const map<int> MAP443 = {a: A443, b: B443};
const map<map<int>> NESTED443 = {x: MAP443, y: {c: C443}};
const int PICK443 = FLAG443 ? A443 : B443;
const int NEG443 = -A443;
const int? MAYBE443 = ();
const int DEF443 = MAYBE443 ?: 0;
const string TEMPLATE443 = string `${A443}-${S443}`;
const int SHIFTED443 = A443 << 2;
const int BITS443 = SHIFTED443 | (B443 & 7) ^ 1;

function run443() returns int {
    string s = string `${F443}${D443}${S443}${LIST443.length()}${MAP443.length()}${TEMPLATE443}${NESTED443.length()}`;
    return s.length() + PICK443 + NEG443 + DEF443 + BITS443;
}

const int A444 = 3;
const int B444 = A444 * 7 + 2;
const int C444 = (B444 - A444) % 5;
const float F444 = <float>B444 / 2.0;
const decimal D444 = 1.5d * 3;
const string S444 = "prefix" + "x";
const boolean FLAG444 = B444 > 10;
const int[] LIST444 = [A444, B444, C444];
const map<int> MAP444 = {a: A444, b: B444};
const map<map<int>> NESTED444 = {x: MAP444, y: {c: C444}};
const int PICK444 = FLAG444 ? A444 : B444;
const int NEG444 = -A444;
const int? MAYBE444 = ();
const int DEF444 = MAYBE444 ?: 0;
const string TEMPLATE444 = string `${A444}-${S444}`;
const int SHIFTED444 = A444 << 2;
const int BITS444 = SHIFTED444 | (B444 & 7) ^ 1;

function run444() returns int {
    string s = string `${F444}${D444}${S444}${LIST444.length()}${MAP444.length()}${TEMPLATE444}${NESTED444.length()}`;
    return s.length() + PICK444 + NEG444 + DEF444 + BITS444;
}

const int A445 = 3;
const int B445 = A445 * 7 + 2;
const int C445 = (B445 - A445) % 5;
const float F445 = <float>B445 / 2.0;
const decimal D445 = 1.5d * 3;
const string S445 = "prefix" + "x";
const boolean FLAG445 = B445 > 10;
const int[] LIST445 = [A445, B445, C445];
const map<int> MAP445 = {a: A445, b: B445};
const map<map<int>> NESTED445 = {x: MAP445, y: {c: C445}};
const int PICK445 = FLAG445 ? A445 : B445;
const int NEG445 = -A445;
const int? MAYBE445 = ();
const int DEF445 = MAYBE445 ?: 0;
const string TEMPLATE445 = string `${A445}-${S445}`;
const int SHIFTED445 = A445 << 2;
const int BITS445 = SHIFTED445 | (B445 & 7) ^ 1;

function run445() returns int {
    string s = string `${F445}${D445}${S445}${LIST445.length()}${MAP445.length()}${TEMPLATE445}${NESTED445.length()}`;
    return s.length() + PICK445 + NEG445 + DEF445 + BITS445;
}

const int A446 = 3;
const int B446 = A446 * 7 + 2;
const int C446 = (B446 - A446) % 5;
const float F446 = <float>B446 / 2.0;
const decimal D446 = 1.5d * 3;
const string S446 = "prefix" + "x";
const boolean FLAG446 = B446 > 10;
const int[] LIST446 = [A446, B446, C446];
const map<int> MAP446 = {a: A446, b: B446};
const map<map<int>> NESTED446 = {x: MAP446, y: {c: C446}};
const int PICK446 = FLAG446 ? A446 : B446;
const int NEG446 = -A446;
const int? MAYBE446 = ();
const int DEF446 = MAYBE446 ?: 0;
const string TEMPLATE446 = string `${A446}-${S446}`;
const int SHIFTED446 = A446 << 2;
const int BITS446 = SHIFTED446 | (B446 & 7) ^ 1;

function run446() returns int {
    string s = string `${F446}${D446}${S446}${LIST446.length()}${MAP446.length()}${TEMPLATE446}${NESTED446.length()}`;
    return s.length() + PICK446 + NEG446 + DEF446 + BITS446;
}

const int A447 = 3;
const int B447 = A447 * 7 + 2;
const int C447 = (B447 - A447) % 5;
const float F447 = <float>B447 / 2.0;
const decimal D447 = 1.5d * 3;
const string S447 = "prefix" + "x";
const boolean FLAG447 = B447 > 10;
const int[] LIST447 = [A447, B447, C447];
const map<int> MAP447 = {a: A447, b: B447};
const map<map<int>> NESTED447 = {x: MAP447, y: {c: C447}};
const int PICK447 = FLAG447 ? A447 : B447;
const int NEG447 = -A447;
const int? MAYBE447 = ();
const int DEF447 = MAYBE447 ?: 0;
const string TEMPLATE447 = string `${A447}-${S447}`;
const int SHIFTED447 = A447 << 2;
const int BITS447 = SHIFTED447 | (B447 & 7) ^ 1;

function run447() returns int {
    string s = string `${F447}${D447}${S447}${LIST447.length()}${MAP447.length()}${TEMPLATE447}${NESTED447.length()}`;
    return s.length() + PICK447 + NEG447 + DEF447 + BITS447;
}

const int A448 = 3;
const int B448 = A448 * 7 + 2;
const int C448 = (B448 - A448) % 5;
const float F448 = <float>B448 / 2.0;
const decimal D448 = 1.5d * 3;
const string S448 = "prefix" + "x";
const boolean FLAG448 = B448 > 10;
const int[] LIST448 = [A448, B448, C448];
const map<int> MAP448 = {a: A448, b: B448};
const map<map<int>> NESTED448 = {x: MAP448, y: {c: C448}};
const int PICK448 = FLAG448 ? A448 : B448;
const int NEG448 = -A448;
const int? MAYBE448 = ();
const int DEF448 = MAYBE448 ?: 0;
const string TEMPLATE448 = string `${A448}-${S448}`;
const int SHIFTED448 = A448 << 2;
const int BITS448 = SHIFTED448 | (B448 & 7) ^ 1;

function run448() returns int {
    string s = string `${F448}${D448}${S448}${LIST448.length()}${MAP448.length()}${TEMPLATE448}${NESTED448.length()}`;
    return s.length() + PICK448 + NEG448 + DEF448 + BITS448;
}

const int A449 = 3;
const int B449 = A449 * 7 + 2;
const int C449 = (B449 - A449) % 5;
const float F449 = <float>B449 / 2.0;
const decimal D449 = 1.5d * 3;
const string S449 = "prefix" + "x";
const boolean FLAG449 = B449 > 10;
const int[] LIST449 = [A449, B449, C449];
const map<int> MAP449 = {a: A449, b: B449};
const map<map<int>> NESTED449 = {x: MAP449, y: {c: C449}};
const int PICK449 = FLAG449 ? A449 : B449;
const int NEG449 = -A449;
const int? MAYBE449 = ();
const int DEF449 = MAYBE449 ?: 0;
const string TEMPLATE449 = string `${A449}-${S449}`;
const int SHIFTED449 = A449 << 2;
const int BITS449 = SHIFTED449 | (B449 & 7) ^ 1;

function run449() returns int {
    string s = string `${F449}${D449}${S449}${LIST449.length()}${MAP449.length()}${TEMPLATE449}${NESTED449.length()}`;
    return s.length() + PICK449 + NEG449 + DEF449 + BITS449;
}

const int A450 = 3;
const int B450 = A450 * 7 + 2;
const int C450 = (B450 - A450) % 5;
const float F450 = <float>B450 / 2.0;
const decimal D450 = 1.5d * 3;
const string S450 = "prefix" + "x";
const boolean FLAG450 = B450 > 10;
const int[] LIST450 = [A450, B450, C450];
const map<int> MAP450 = {a: A450, b: B450};
const map<map<int>> NESTED450 = {x: MAP450, y: {c: C450}};
const int PICK450 = FLAG450 ? A450 : B450;
const int NEG450 = -A450;
const int? MAYBE450 = ();
const int DEF450 = MAYBE450 ?: 0;
const string TEMPLATE450 = string `${A450}-${S450}`;
const int SHIFTED450 = A450 << 2;
const int BITS450 = SHIFTED450 | (B450 & 7) ^ 1;

function run450() returns int {
    string s = string `${F450}${D450}${S450}${LIST450.length()}${MAP450.length()}${TEMPLATE450}${NESTED450.length()}`;
    return s.length() + PICK450 + NEG450 + DEF450 + BITS450;
}

const int A451 = 3;
const int B451 = A451 * 7 + 2;
const int C451 = (B451 - A451) % 5;
const float F451 = <float>B451 / 2.0;
const decimal D451 = 1.5d * 3;
const string S451 = "prefix" + "x";
const boolean FLAG451 = B451 > 10;
const int[] LIST451 = [A451, B451, C451];
const map<int> MAP451 = {a: A451, b: B451};
const map<map<int>> NESTED451 = {x: MAP451, y: {c: C451}};
const int PICK451 = FLAG451 ? A451 : B451;
const int NEG451 = -A451;
const int? MAYBE451 = ();
const int DEF451 = MAYBE451 ?: 0;
const string TEMPLATE451 = string `${A451}-${S451}`;
const int SHIFTED451 = A451 << 2;
const int BITS451 = SHIFTED451 | (B451 & 7) ^ 1;

function run451() returns int {
    string s = string `${F451}${D451}${S451}${LIST451.length()}${MAP451.length()}${TEMPLATE451}${NESTED451.length()}`;
    return s.length() + PICK451 + NEG451 + DEF451 + BITS451;
}

const int A452 = 3;
const int B452 = A452 * 7 + 2;
const int C452 = (B452 - A452) % 5;
const float F452 = <float>B452 / 2.0;
const decimal D452 = 1.5d * 3;
const string S452 = "prefix" + "x";
const boolean FLAG452 = B452 > 10;
const int[] LIST452 = [A452, B452, C452];
const map<int> MAP452 = {a: A452, b: B452};
const map<map<int>> NESTED452 = {x: MAP452, y: {c: C452}};
const int PICK452 = FLAG452 ? A452 : B452;
const int NEG452 = -A452;
const int? MAYBE452 = ();
const int DEF452 = MAYBE452 ?: 0;
const string TEMPLATE452 = string `${A452}-${S452}`;
const int SHIFTED452 = A452 << 2;
const int BITS452 = SHIFTED452 | (B452 & 7) ^ 1;

function run452() returns int {
    string s = string `${F452}${D452}${S452}${LIST452.length()}${MAP452.length()}${TEMPLATE452}${NESTED452.length()}`;
    return s.length() + PICK452 + NEG452 + DEF452 + BITS452;
}

const int A453 = 3;
const int B453 = A453 * 7 + 2;
const int C453 = (B453 - A453) % 5;
const float F453 = <float>B453 / 2.0;
const decimal D453 = 1.5d * 3;
const string S453 = "prefix" + "x";
const boolean FLAG453 = B453 > 10;
const int[] LIST453 = [A453, B453, C453];
const map<int> MAP453 = {a: A453, b: B453};
const map<map<int>> NESTED453 = {x: MAP453, y: {c: C453}};
const int PICK453 = FLAG453 ? A453 : B453;
const int NEG453 = -A453;
const int? MAYBE453 = ();
const int DEF453 = MAYBE453 ?: 0;
const string TEMPLATE453 = string `${A453}-${S453}`;
const int SHIFTED453 = A453 << 2;
const int BITS453 = SHIFTED453 | (B453 & 7) ^ 1;

function run453() returns int {
    string s = string `${F453}${D453}${S453}${LIST453.length()}${MAP453.length()}${TEMPLATE453}${NESTED453.length()}`;
    return s.length() + PICK453 + NEG453 + DEF453 + BITS453;
}

const int A454 = 3;
const int B454 = A454 * 7 + 2;
const int C454 = (B454 - A454) % 5;
const float F454 = <float>B454 / 2.0;
const decimal D454 = 1.5d * 3;
const string S454 = "prefix" + "x";
const boolean FLAG454 = B454 > 10;
const int[] LIST454 = [A454, B454, C454];
const map<int> MAP454 = {a: A454, b: B454};
const map<map<int>> NESTED454 = {x: MAP454, y: {c: C454}};
const int PICK454 = FLAG454 ? A454 : B454;
const int NEG454 = -A454;
const int? MAYBE454 = ();
const int DEF454 = MAYBE454 ?: 0;
const string TEMPLATE454 = string `${A454}-${S454}`;
const int SHIFTED454 = A454 << 2;
const int BITS454 = SHIFTED454 | (B454 & 7) ^ 1;

function run454() returns int {
    string s = string `${F454}${D454}${S454}${LIST454.length()}${MAP454.length()}${TEMPLATE454}${NESTED454.length()}`;
    return s.length() + PICK454 + NEG454 + DEF454 + BITS454;
}

const int A455 = 3;
const int B455 = A455 * 7 + 2;
const int C455 = (B455 - A455) % 5;
const float F455 = <float>B455 / 2.0;
const decimal D455 = 1.5d * 3;
const string S455 = "prefix" + "x";
const boolean FLAG455 = B455 > 10;
const int[] LIST455 = [A455, B455, C455];
const map<int> MAP455 = {a: A455, b: B455};
const map<map<int>> NESTED455 = {x: MAP455, y: {c: C455}};
const int PICK455 = FLAG455 ? A455 : B455;
const int NEG455 = -A455;
const int? MAYBE455 = ();
const int DEF455 = MAYBE455 ?: 0;
const string TEMPLATE455 = string `${A455}-${S455}`;
const int SHIFTED455 = A455 << 2;
const int BITS455 = SHIFTED455 | (B455 & 7) ^ 1;

function run455() returns int {
    string s = string `${F455}${D455}${S455}${LIST455.length()}${MAP455.length()}${TEMPLATE455}${NESTED455.length()}`;
    return s.length() + PICK455 + NEG455 + DEF455 + BITS455;
}

const int A456 = 3;
const int B456 = A456 * 7 + 2;
const int C456 = (B456 - A456) % 5;
const float F456 = <float>B456 / 2.0;
const decimal D456 = 1.5d * 3;
const string S456 = "prefix" + "x";
const boolean FLAG456 = B456 > 10;
const int[] LIST456 = [A456, B456, C456];
const map<int> MAP456 = {a: A456, b: B456};
const map<map<int>> NESTED456 = {x: MAP456, y: {c: C456}};
const int PICK456 = FLAG456 ? A456 : B456;
const int NEG456 = -A456;
const int? MAYBE456 = ();
const int DEF456 = MAYBE456 ?: 0;
const string TEMPLATE456 = string `${A456}-${S456}`;
const int SHIFTED456 = A456 << 2;
const int BITS456 = SHIFTED456 | (B456 & 7) ^ 1;

function run456() returns int {
    string s = string `${F456}${D456}${S456}${LIST456.length()}${MAP456.length()}${TEMPLATE456}${NESTED456.length()}`;
    return s.length() + PICK456 + NEG456 + DEF456 + BITS456;
}

const int A457 = 3;
const int B457 = A457 * 7 + 2;
const int C457 = (B457 - A457) % 5;
const float F457 = <float>B457 / 2.0;
const decimal D457 = 1.5d * 3;
const string S457 = "prefix" + "x";
const boolean FLAG457 = B457 > 10;
const int[] LIST457 = [A457, B457, C457];
const map<int> MAP457 = {a: A457, b: B457};
const map<map<int>> NESTED457 = {x: MAP457, y: {c: C457}};
const int PICK457 = FLAG457 ? A457 : B457;
const int NEG457 = -A457;
const int? MAYBE457 = ();
const int DEF457 = MAYBE457 ?: 0;
const string TEMPLATE457 = string `${A457}-${S457}`;
const int SHIFTED457 = A457 << 2;
const int BITS457 = SHIFTED457 | (B457 & 7) ^ 1;

function run457() returns int {
    string s = string `${F457}${D457}${S457}${LIST457.length()}${MAP457.length()}${TEMPLATE457}${NESTED457.length()}`;
    return s.length() + PICK457 + NEG457 + DEF457 + BITS457;
}

const int A458 = 3;
const int B458 = A458 * 7 + 2;
const int C458 = (B458 - A458) % 5;
const float F458 = <float>B458 / 2.0;
const decimal D458 = 1.5d * 3;
const string S458 = "prefix" + "x";
const boolean FLAG458 = B458 > 10;
const int[] LIST458 = [A458, B458, C458];
const map<int> MAP458 = {a: A458, b: B458};
const map<map<int>> NESTED458 = {x: MAP458, y: {c: C458}};
const int PICK458 = FLAG458 ? A458 : B458;
const int NEG458 = -A458;
const int? MAYBE458 = ();
const int DEF458 = MAYBE458 ?: 0;
const string TEMPLATE458 = string `${A458}-${S458}`;
const int SHIFTED458 = A458 << 2;
const int BITS458 = SHIFTED458 | (B458 & 7) ^ 1;

function run458() returns int {
    string s = string `${F458}${D458}${S458}${LIST458.length()}${MAP458.length()}${TEMPLATE458}${NESTED458.length()}`;
    return s.length() + PICK458 + NEG458 + DEF458 + BITS458;
}

const int A459 = 3;
const int B459 = A459 * 7 + 2;
const int C459 = (B459 - A459) % 5;
const float F459 = <float>B459 / 2.0;
const decimal D459 = 1.5d * 3;
const string S459 = "prefix" + "x";
const boolean FLAG459 = B459 > 10;
const int[] LIST459 = [A459, B459, C459];
const map<int> MAP459 = {a: A459, b: B459};
const map<map<int>> NESTED459 = {x: MAP459, y: {c: C459}};
const int PICK459 = FLAG459 ? A459 : B459;
const int NEG459 = -A459;
const int? MAYBE459 = ();
const int DEF459 = MAYBE459 ?: 0;
const string TEMPLATE459 = string `${A459}-${S459}`;
const int SHIFTED459 = A459 << 2;
const int BITS459 = SHIFTED459 | (B459 & 7) ^ 1;

function run459() returns int {
    string s = string `${F459}${D459}${S459}${LIST459.length()}${MAP459.length()}${TEMPLATE459}${NESTED459.length()}`;
    return s.length() + PICK459 + NEG459 + DEF459 + BITS459;
}

const int A460 = 3;
const int B460 = A460 * 7 + 2;
const int C460 = (B460 - A460) % 5;
const float F460 = <float>B460 / 2.0;
const decimal D460 = 1.5d * 3;
const string S460 = "prefix" + "x";
const boolean FLAG460 = B460 > 10;
const int[] LIST460 = [A460, B460, C460];
const map<int> MAP460 = {a: A460, b: B460};
const map<map<int>> NESTED460 = {x: MAP460, y: {c: C460}};
const int PICK460 = FLAG460 ? A460 : B460;
const int NEG460 = -A460;
const int? MAYBE460 = ();
const int DEF460 = MAYBE460 ?: 0;
const string TEMPLATE460 = string `${A460}-${S460}`;
const int SHIFTED460 = A460 << 2;
const int BITS460 = SHIFTED460 | (B460 & 7) ^ 1;

function run460() returns int {
    string s = string `${F460}${D460}${S460}${LIST460.length()}${MAP460.length()}${TEMPLATE460}${NESTED460.length()}`;
    return s.length() + PICK460 + NEG460 + DEF460 + BITS460;
}

const int A461 = 3;
const int B461 = A461 * 7 + 2;
const int C461 = (B461 - A461) % 5;
const float F461 = <float>B461 / 2.0;
const decimal D461 = 1.5d * 3;
const string S461 = "prefix" + "x";
const boolean FLAG461 = B461 > 10;
const int[] LIST461 = [A461, B461, C461];
const map<int> MAP461 = {a: A461, b: B461};
const map<map<int>> NESTED461 = {x: MAP461, y: {c: C461}};
const int PICK461 = FLAG461 ? A461 : B461;
const int NEG461 = -A461;
const int? MAYBE461 = ();
const int DEF461 = MAYBE461 ?: 0;
const string TEMPLATE461 = string `${A461}-${S461}`;
const int SHIFTED461 = A461 << 2;
const int BITS461 = SHIFTED461 | (B461 & 7) ^ 1;

function run461() returns int {
    string s = string `${F461}${D461}${S461}${LIST461.length()}${MAP461.length()}${TEMPLATE461}${NESTED461.length()}`;
    return s.length() + PICK461 + NEG461 + DEF461 + BITS461;
}

const int A462 = 3;
const int B462 = A462 * 7 + 2;
const int C462 = (B462 - A462) % 5;
const float F462 = <float>B462 / 2.0;
const decimal D462 = 1.5d * 3;
const string S462 = "prefix" + "x";
const boolean FLAG462 = B462 > 10;
const int[] LIST462 = [A462, B462, C462];
const map<int> MAP462 = {a: A462, b: B462};
const map<map<int>> NESTED462 = {x: MAP462, y: {c: C462}};
const int PICK462 = FLAG462 ? A462 : B462;
const int NEG462 = -A462;
const int? MAYBE462 = ();
const int DEF462 = MAYBE462 ?: 0;
const string TEMPLATE462 = string `${A462}-${S462}`;
const int SHIFTED462 = A462 << 2;
const int BITS462 = SHIFTED462 | (B462 & 7) ^ 1;

function run462() returns int {
    string s = string `${F462}${D462}${S462}${LIST462.length()}${MAP462.length()}${TEMPLATE462}${NESTED462.length()}`;
    return s.length() + PICK462 + NEG462 + DEF462 + BITS462;
}

const int A463 = 3;
const int B463 = A463 * 7 + 2;
const int C463 = (B463 - A463) % 5;
const float F463 = <float>B463 / 2.0;
const decimal D463 = 1.5d * 3;
const string S463 = "prefix" + "x";
const boolean FLAG463 = B463 > 10;
const int[] LIST463 = [A463, B463, C463];
const map<int> MAP463 = {a: A463, b: B463};
const map<map<int>> NESTED463 = {x: MAP463, y: {c: C463}};
const int PICK463 = FLAG463 ? A463 : B463;
const int NEG463 = -A463;
const int? MAYBE463 = ();
const int DEF463 = MAYBE463 ?: 0;
const string TEMPLATE463 = string `${A463}-${S463}`;
const int SHIFTED463 = A463 << 2;
const int BITS463 = SHIFTED463 | (B463 & 7) ^ 1;

function run463() returns int {
    string s = string `${F463}${D463}${S463}${LIST463.length()}${MAP463.length()}${TEMPLATE463}${NESTED463.length()}`;
    return s.length() + PICK463 + NEG463 + DEF463 + BITS463;
}

const int A464 = 3;
const int B464 = A464 * 7 + 2;
const int C464 = (B464 - A464) % 5;
const float F464 = <float>B464 / 2.0;
const decimal D464 = 1.5d * 3;
const string S464 = "prefix" + "x";
const boolean FLAG464 = B464 > 10;
const int[] LIST464 = [A464, B464, C464];
const map<int> MAP464 = {a: A464, b: B464};
const map<map<int>> NESTED464 = {x: MAP464, y: {c: C464}};
const int PICK464 = FLAG464 ? A464 : B464;
const int NEG464 = -A464;
const int? MAYBE464 = ();
const int DEF464 = MAYBE464 ?: 0;
const string TEMPLATE464 = string `${A464}-${S464}`;
const int SHIFTED464 = A464 << 2;
const int BITS464 = SHIFTED464 | (B464 & 7) ^ 1;

function run464() returns int {
    string s = string `${F464}${D464}${S464}${LIST464.length()}${MAP464.length()}${TEMPLATE464}${NESTED464.length()}`;
    return s.length() + PICK464 + NEG464 + DEF464 + BITS464;
}

const int A465 = 3;
const int B465 = A465 * 7 + 2;
const int C465 = (B465 - A465) % 5;
const float F465 = <float>B465 / 2.0;
const decimal D465 = 1.5d * 3;
const string S465 = "prefix" + "x";
const boolean FLAG465 = B465 > 10;
const int[] LIST465 = [A465, B465, C465];
const map<int> MAP465 = {a: A465, b: B465};
const map<map<int>> NESTED465 = {x: MAP465, y: {c: C465}};
const int PICK465 = FLAG465 ? A465 : B465;
const int NEG465 = -A465;
const int? MAYBE465 = ();
const int DEF465 = MAYBE465 ?: 0;
const string TEMPLATE465 = string `${A465}-${S465}`;
const int SHIFTED465 = A465 << 2;
const int BITS465 = SHIFTED465 | (B465 & 7) ^ 1;

function run465() returns int {
    string s = string `${F465}${D465}${S465}${LIST465.length()}${MAP465.length()}${TEMPLATE465}${NESTED465.length()}`;
    return s.length() + PICK465 + NEG465 + DEF465 + BITS465;
}

const int A466 = 3;
const int B466 = A466 * 7 + 2;
const int C466 = (B466 - A466) % 5;
const float F466 = <float>B466 / 2.0;
const decimal D466 = 1.5d * 3;
const string S466 = "prefix" + "x";
const boolean FLAG466 = B466 > 10;
const int[] LIST466 = [A466, B466, C466];
const map<int> MAP466 = {a: A466, b: B466};
const map<map<int>> NESTED466 = {x: MAP466, y: {c: C466}};
const int PICK466 = FLAG466 ? A466 : B466;
const int NEG466 = -A466;
const int? MAYBE466 = ();
const int DEF466 = MAYBE466 ?: 0;
const string TEMPLATE466 = string `${A466}-${S466}`;
const int SHIFTED466 = A466 << 2;
const int BITS466 = SHIFTED466 | (B466 & 7) ^ 1;

function run466() returns int {
    string s = string `${F466}${D466}${S466}${LIST466.length()}${MAP466.length()}${TEMPLATE466}${NESTED466.length()}`;
    return s.length() + PICK466 + NEG466 + DEF466 + BITS466;
}

const int A467 = 3;
const int B467 = A467 * 7 + 2;
const int C467 = (B467 - A467) % 5;
const float F467 = <float>B467 / 2.0;
const decimal D467 = 1.5d * 3;
const string S467 = "prefix" + "x";
const boolean FLAG467 = B467 > 10;
const int[] LIST467 = [A467, B467, C467];
const map<int> MAP467 = {a: A467, b: B467};
const map<map<int>> NESTED467 = {x: MAP467, y: {c: C467}};
const int PICK467 = FLAG467 ? A467 : B467;
const int NEG467 = -A467;
const int? MAYBE467 = ();
const int DEF467 = MAYBE467 ?: 0;
const string TEMPLATE467 = string `${A467}-${S467}`;
const int SHIFTED467 = A467 << 2;
const int BITS467 = SHIFTED467 | (B467 & 7) ^ 1;

function run467() returns int {
    string s = string `${F467}${D467}${S467}${LIST467.length()}${MAP467.length()}${TEMPLATE467}${NESTED467.length()}`;
    return s.length() + PICK467 + NEG467 + DEF467 + BITS467;
}

const int A468 = 3;
const int B468 = A468 * 7 + 2;
const int C468 = (B468 - A468) % 5;
const float F468 = <float>B468 / 2.0;
const decimal D468 = 1.5d * 3;
const string S468 = "prefix" + "x";
const boolean FLAG468 = B468 > 10;
const int[] LIST468 = [A468, B468, C468];
const map<int> MAP468 = {a: A468, b: B468};
const map<map<int>> NESTED468 = {x: MAP468, y: {c: C468}};
const int PICK468 = FLAG468 ? A468 : B468;
const int NEG468 = -A468;
const int? MAYBE468 = ();
const int DEF468 = MAYBE468 ?: 0;
const string TEMPLATE468 = string `${A468}-${S468}`;
const int SHIFTED468 = A468 << 2;
const int BITS468 = SHIFTED468 | (B468 & 7) ^ 1;

function run468() returns int {
    string s = string `${F468}${D468}${S468}${LIST468.length()}${MAP468.length()}${TEMPLATE468}${NESTED468.length()}`;
    return s.length() + PICK468 + NEG468 + DEF468 + BITS468;
}

const int A469 = 3;
const int B469 = A469 * 7 + 2;
const int C469 = (B469 - A469) % 5;
const float F469 = <float>B469 / 2.0;
const decimal D469 = 1.5d * 3;
const string S469 = "prefix" + "x";
const boolean FLAG469 = B469 > 10;
const int[] LIST469 = [A469, B469, C469];
const map<int> MAP469 = {a: A469, b: B469};
const map<map<int>> NESTED469 = {x: MAP469, y: {c: C469}};
const int PICK469 = FLAG469 ? A469 : B469;
const int NEG469 = -A469;
const int? MAYBE469 = ();
const int DEF469 = MAYBE469 ?: 0;
const string TEMPLATE469 = string `${A469}-${S469}`;
const int SHIFTED469 = A469 << 2;
const int BITS469 = SHIFTED469 | (B469 & 7) ^ 1;

function run469() returns int {
    string s = string `${F469}${D469}${S469}${LIST469.length()}${MAP469.length()}${TEMPLATE469}${NESTED469.length()}`;
    return s.length() + PICK469 + NEG469 + DEF469 + BITS469;
}

const int A470 = 3;
const int B470 = A470 * 7 + 2;
const int C470 = (B470 - A470) % 5;
const float F470 = <float>B470 / 2.0;
const decimal D470 = 1.5d * 3;
const string S470 = "prefix" + "x";
const boolean FLAG470 = B470 > 10;
const int[] LIST470 = [A470, B470, C470];
const map<int> MAP470 = {a: A470, b: B470};
const map<map<int>> NESTED470 = {x: MAP470, y: {c: C470}};
const int PICK470 = FLAG470 ? A470 : B470;
const int NEG470 = -A470;
const int? MAYBE470 = ();
const int DEF470 = MAYBE470 ?: 0;
const string TEMPLATE470 = string `${A470}-${S470}`;
const int SHIFTED470 = A470 << 2;
const int BITS470 = SHIFTED470 | (B470 & 7) ^ 1;

function run470() returns int {
    string s = string `${F470}${D470}${S470}${LIST470.length()}${MAP470.length()}${TEMPLATE470}${NESTED470.length()}`;
    return s.length() + PICK470 + NEG470 + DEF470 + BITS470;
}

const int A471 = 3;
const int B471 = A471 * 7 + 2;
const int C471 = (B471 - A471) % 5;
const float F471 = <float>B471 / 2.0;
const decimal D471 = 1.5d * 3;
const string S471 = "prefix" + "x";
const boolean FLAG471 = B471 > 10;
const int[] LIST471 = [A471, B471, C471];
const map<int> MAP471 = {a: A471, b: B471};
const map<map<int>> NESTED471 = {x: MAP471, y: {c: C471}};
const int PICK471 = FLAG471 ? A471 : B471;
const int NEG471 = -A471;
const int? MAYBE471 = ();
const int DEF471 = MAYBE471 ?: 0;
const string TEMPLATE471 = string `${A471}-${S471}`;
const int SHIFTED471 = A471 << 2;
const int BITS471 = SHIFTED471 | (B471 & 7) ^ 1;

function run471() returns int {
    string s = string `${F471}${D471}${S471}${LIST471.length()}${MAP471.length()}${TEMPLATE471}${NESTED471.length()}`;
    return s.length() + PICK471 + NEG471 + DEF471 + BITS471;
}

const int A472 = 3;
const int B472 = A472 * 7 + 2;
const int C472 = (B472 - A472) % 5;
const float F472 = <float>B472 / 2.0;
const decimal D472 = 1.5d * 3;
const string S472 = "prefix" + "x";
const boolean FLAG472 = B472 > 10;
const int[] LIST472 = [A472, B472, C472];
const map<int> MAP472 = {a: A472, b: B472};
const map<map<int>> NESTED472 = {x: MAP472, y: {c: C472}};
const int PICK472 = FLAG472 ? A472 : B472;
const int NEG472 = -A472;
const int? MAYBE472 = ();
const int DEF472 = MAYBE472 ?: 0;
const string TEMPLATE472 = string `${A472}-${S472}`;
const int SHIFTED472 = A472 << 2;
const int BITS472 = SHIFTED472 | (B472 & 7) ^ 1;

function run472() returns int {
    string s = string `${F472}${D472}${S472}${LIST472.length()}${MAP472.length()}${TEMPLATE472}${NESTED472.length()}`;
    return s.length() + PICK472 + NEG472 + DEF472 + BITS472;
}

const int A473 = 3;
const int B473 = A473 * 7 + 2;
const int C473 = (B473 - A473) % 5;
const float F473 = <float>B473 / 2.0;
const decimal D473 = 1.5d * 3;
const string S473 = "prefix" + "x";
const boolean FLAG473 = B473 > 10;
const int[] LIST473 = [A473, B473, C473];
const map<int> MAP473 = {a: A473, b: B473};
const map<map<int>> NESTED473 = {x: MAP473, y: {c: C473}};
const int PICK473 = FLAG473 ? A473 : B473;
const int NEG473 = -A473;
const int? MAYBE473 = ();
const int DEF473 = MAYBE473 ?: 0;
const string TEMPLATE473 = string `${A473}-${S473}`;
const int SHIFTED473 = A473 << 2;
const int BITS473 = SHIFTED473 | (B473 & 7) ^ 1;

function run473() returns int {
    string s = string `${F473}${D473}${S473}${LIST473.length()}${MAP473.length()}${TEMPLATE473}${NESTED473.length()}`;
    return s.length() + PICK473 + NEG473 + DEF473 + BITS473;
}

const int A474 = 3;
const int B474 = A474 * 7 + 2;
const int C474 = (B474 - A474) % 5;
const float F474 = <float>B474 / 2.0;
const decimal D474 = 1.5d * 3;
const string S474 = "prefix" + "x";
const boolean FLAG474 = B474 > 10;
const int[] LIST474 = [A474, B474, C474];
const map<int> MAP474 = {a: A474, b: B474};
const map<map<int>> NESTED474 = {x: MAP474, y: {c: C474}};
const int PICK474 = FLAG474 ? A474 : B474;
const int NEG474 = -A474;
const int? MAYBE474 = ();
const int DEF474 = MAYBE474 ?: 0;
const string TEMPLATE474 = string `${A474}-${S474}`;
const int SHIFTED474 = A474 << 2;
const int BITS474 = SHIFTED474 | (B474 & 7) ^ 1;

function run474() returns int {
    string s = string `${F474}${D474}${S474}${LIST474.length()}${MAP474.length()}${TEMPLATE474}${NESTED474.length()}`;
    return s.length() + PICK474 + NEG474 + DEF474 + BITS474;
}

const int A475 = 3;
const int B475 = A475 * 7 + 2;
const int C475 = (B475 - A475) % 5;
const float F475 = <float>B475 / 2.0;
const decimal D475 = 1.5d * 3;
const string S475 = "prefix" + "x";
const boolean FLAG475 = B475 > 10;
const int[] LIST475 = [A475, B475, C475];
const map<int> MAP475 = {a: A475, b: B475};
const map<map<int>> NESTED475 = {x: MAP475, y: {c: C475}};
const int PICK475 = FLAG475 ? A475 : B475;
const int NEG475 = -A475;
const int? MAYBE475 = ();
const int DEF475 = MAYBE475 ?: 0;
const string TEMPLATE475 = string `${A475}-${S475}`;
const int SHIFTED475 = A475 << 2;
const int BITS475 = SHIFTED475 | (B475 & 7) ^ 1;

function run475() returns int {
    string s = string `${F475}${D475}${S475}${LIST475.length()}${MAP475.length()}${TEMPLATE475}${NESTED475.length()}`;
    return s.length() + PICK475 + NEG475 + DEF475 + BITS475;
}

const int A476 = 3;
const int B476 = A476 * 7 + 2;
const int C476 = (B476 - A476) % 5;
const float F476 = <float>B476 / 2.0;
const decimal D476 = 1.5d * 3;
const string S476 = "prefix" + "x";
const boolean FLAG476 = B476 > 10;
const int[] LIST476 = [A476, B476, C476];
const map<int> MAP476 = {a: A476, b: B476};
const map<map<int>> NESTED476 = {x: MAP476, y: {c: C476}};
const int PICK476 = FLAG476 ? A476 : B476;
const int NEG476 = -A476;
const int? MAYBE476 = ();
const int DEF476 = MAYBE476 ?: 0;
const string TEMPLATE476 = string `${A476}-${S476}`;
const int SHIFTED476 = A476 << 2;
const int BITS476 = SHIFTED476 | (B476 & 7) ^ 1;

function run476() returns int {
    string s = string `${F476}${D476}${S476}${LIST476.length()}${MAP476.length()}${TEMPLATE476}${NESTED476.length()}`;
    return s.length() + PICK476 + NEG476 + DEF476 + BITS476;
}

const int A477 = 3;
const int B477 = A477 * 7 + 2;
const int C477 = (B477 - A477) % 5;
const float F477 = <float>B477 / 2.0;
const decimal D477 = 1.5d * 3;
const string S477 = "prefix" + "x";
const boolean FLAG477 = B477 > 10;
const int[] LIST477 = [A477, B477, C477];
const map<int> MAP477 = {a: A477, b: B477};
const map<map<int>> NESTED477 = {x: MAP477, y: {c: C477}};
const int PICK477 = FLAG477 ? A477 : B477;
const int NEG477 = -A477;
const int? MAYBE477 = ();
const int DEF477 = MAYBE477 ?: 0;
const string TEMPLATE477 = string `${A477}-${S477}`;
const int SHIFTED477 = A477 << 2;
const int BITS477 = SHIFTED477 | (B477 & 7) ^ 1;

function run477() returns int {
    string s = string `${F477}${D477}${S477}${LIST477.length()}${MAP477.length()}${TEMPLATE477}${NESTED477.length()}`;
    return s.length() + PICK477 + NEG477 + DEF477 + BITS477;
}

const int A478 = 3;
const int B478 = A478 * 7 + 2;
const int C478 = (B478 - A478) % 5;
const float F478 = <float>B478 / 2.0;
const decimal D478 = 1.5d * 3;
const string S478 = "prefix" + "x";
const boolean FLAG478 = B478 > 10;
const int[] LIST478 = [A478, B478, C478];
const map<int> MAP478 = {a: A478, b: B478};
const map<map<int>> NESTED478 = {x: MAP478, y: {c: C478}};
const int PICK478 = FLAG478 ? A478 : B478;
const int NEG478 = -A478;
const int? MAYBE478 = ();
const int DEF478 = MAYBE478 ?: 0;
const string TEMPLATE478 = string `${A478}-${S478}`;
const int SHIFTED478 = A478 << 2;
const int BITS478 = SHIFTED478 | (B478 & 7) ^ 1;

function run478() returns int {
    string s = string `${F478}${D478}${S478}${LIST478.length()}${MAP478.length()}${TEMPLATE478}${NESTED478.length()}`;
    return s.length() + PICK478 + NEG478 + DEF478 + BITS478;
}

const int A479 = 3;
const int B479 = A479 * 7 + 2;
const int C479 = (B479 - A479) % 5;
const float F479 = <float>B479 / 2.0;
const decimal D479 = 1.5d * 3;
const string S479 = "prefix" + "x";
const boolean FLAG479 = B479 > 10;
const int[] LIST479 = [A479, B479, C479];
const map<int> MAP479 = {a: A479, b: B479};
const map<map<int>> NESTED479 = {x: MAP479, y: {c: C479}};
const int PICK479 = FLAG479 ? A479 : B479;
const int NEG479 = -A479;
const int? MAYBE479 = ();
const int DEF479 = MAYBE479 ?: 0;
const string TEMPLATE479 = string `${A479}-${S479}`;
const int SHIFTED479 = A479 << 2;
const int BITS479 = SHIFTED479 | (B479 & 7) ^ 1;

function run479() returns int {
    string s = string `${F479}${D479}${S479}${LIST479.length()}${MAP479.length()}${TEMPLATE479}${NESTED479.length()}`;
    return s.length() + PICK479 + NEG479 + DEF479 + BITS479;
}

const int A480 = 3;
const int B480 = A480 * 7 + 2;
const int C480 = (B480 - A480) % 5;
const float F480 = <float>B480 / 2.0;
const decimal D480 = 1.5d * 3;
const string S480 = "prefix" + "x";
const boolean FLAG480 = B480 > 10;
const int[] LIST480 = [A480, B480, C480];
const map<int> MAP480 = {a: A480, b: B480};
const map<map<int>> NESTED480 = {x: MAP480, y: {c: C480}};
const int PICK480 = FLAG480 ? A480 : B480;
const int NEG480 = -A480;
const int? MAYBE480 = ();
const int DEF480 = MAYBE480 ?: 0;
const string TEMPLATE480 = string `${A480}-${S480}`;
const int SHIFTED480 = A480 << 2;
const int BITS480 = SHIFTED480 | (B480 & 7) ^ 1;

function run480() returns int {
    string s = string `${F480}${D480}${S480}${LIST480.length()}${MAP480.length()}${TEMPLATE480}${NESTED480.length()}`;
    return s.length() + PICK480 + NEG480 + DEF480 + BITS480;
}

const int A481 = 3;
const int B481 = A481 * 7 + 2;
const int C481 = (B481 - A481) % 5;
const float F481 = <float>B481 / 2.0;
const decimal D481 = 1.5d * 3;
const string S481 = "prefix" + "x";
const boolean FLAG481 = B481 > 10;
const int[] LIST481 = [A481, B481, C481];
const map<int> MAP481 = {a: A481, b: B481};
const map<map<int>> NESTED481 = {x: MAP481, y: {c: C481}};
const int PICK481 = FLAG481 ? A481 : B481;
const int NEG481 = -A481;
const int? MAYBE481 = ();
const int DEF481 = MAYBE481 ?: 0;
const string TEMPLATE481 = string `${A481}-${S481}`;
const int SHIFTED481 = A481 << 2;
const int BITS481 = SHIFTED481 | (B481 & 7) ^ 1;

function run481() returns int {
    string s = string `${F481}${D481}${S481}${LIST481.length()}${MAP481.length()}${TEMPLATE481}${NESTED481.length()}`;
    return s.length() + PICK481 + NEG481 + DEF481 + BITS481;
}

const int A482 = 3;
const int B482 = A482 * 7 + 2;
const int C482 = (B482 - A482) % 5;
const float F482 = <float>B482 / 2.0;
const decimal D482 = 1.5d * 3;
const string S482 = "prefix" + "x";
const boolean FLAG482 = B482 > 10;
const int[] LIST482 = [A482, B482, C482];
const map<int> MAP482 = {a: A482, b: B482};
const map<map<int>> NESTED482 = {x: MAP482, y: {c: C482}};
const int PICK482 = FLAG482 ? A482 : B482;
const int NEG482 = -A482;
const int? MAYBE482 = ();
const int DEF482 = MAYBE482 ?: 0;
const string TEMPLATE482 = string `${A482}-${S482}`;
const int SHIFTED482 = A482 << 2;
const int BITS482 = SHIFTED482 | (B482 & 7) ^ 1;

function run482() returns int {
    string s = string `${F482}${D482}${S482}${LIST482.length()}${MAP482.length()}${TEMPLATE482}${NESTED482.length()}`;
    return s.length() + PICK482 + NEG482 + DEF482 + BITS482;
}

const int A483 = 3;
const int B483 = A483 * 7 + 2;
const int C483 = (B483 - A483) % 5;
const float F483 = <float>B483 / 2.0;
const decimal D483 = 1.5d * 3;
const string S483 = "prefix" + "x";
const boolean FLAG483 = B483 > 10;
const int[] LIST483 = [A483, B483, C483];
const map<int> MAP483 = {a: A483, b: B483};
const map<map<int>> NESTED483 = {x: MAP483, y: {c: C483}};
const int PICK483 = FLAG483 ? A483 : B483;
const int NEG483 = -A483;
const int? MAYBE483 = ();
const int DEF483 = MAYBE483 ?: 0;
const string TEMPLATE483 = string `${A483}-${S483}`;
const int SHIFTED483 = A483 << 2;
const int BITS483 = SHIFTED483 | (B483 & 7) ^ 1;

function run483() returns int {
    string s = string `${F483}${D483}${S483}${LIST483.length()}${MAP483.length()}${TEMPLATE483}${NESTED483.length()}`;
    return s.length() + PICK483 + NEG483 + DEF483 + BITS483;
}

const int A484 = 3;
const int B484 = A484 * 7 + 2;
const int C484 = (B484 - A484) % 5;
const float F484 = <float>B484 / 2.0;
const decimal D484 = 1.5d * 3;
const string S484 = "prefix" + "x";
const boolean FLAG484 = B484 > 10;
const int[] LIST484 = [A484, B484, C484];
const map<int> MAP484 = {a: A484, b: B484};
const map<map<int>> NESTED484 = {x: MAP484, y: {c: C484}};
const int PICK484 = FLAG484 ? A484 : B484;
const int NEG484 = -A484;
const int? MAYBE484 = ();
const int DEF484 = MAYBE484 ?: 0;
const string TEMPLATE484 = string `${A484}-${S484}`;
const int SHIFTED484 = A484 << 2;
const int BITS484 = SHIFTED484 | (B484 & 7) ^ 1;

function run484() returns int {
    string s = string `${F484}${D484}${S484}${LIST484.length()}${MAP484.length()}${TEMPLATE484}${NESTED484.length()}`;
    return s.length() + PICK484 + NEG484 + DEF484 + BITS484;
}

const int A485 = 3;
const int B485 = A485 * 7 + 2;
const int C485 = (B485 - A485) % 5;
const float F485 = <float>B485 / 2.0;
const decimal D485 = 1.5d * 3;
const string S485 = "prefix" + "x";
const boolean FLAG485 = B485 > 10;
const int[] LIST485 = [A485, B485, C485];
const map<int> MAP485 = {a: A485, b: B485};
const map<map<int>> NESTED485 = {x: MAP485, y: {c: C485}};
const int PICK485 = FLAG485 ? A485 : B485;
const int NEG485 = -A485;
const int? MAYBE485 = ();
const int DEF485 = MAYBE485 ?: 0;
const string TEMPLATE485 = string `${A485}-${S485}`;
const int SHIFTED485 = A485 << 2;
const int BITS485 = SHIFTED485 | (B485 & 7) ^ 1;

function run485() returns int {
    string s = string `${F485}${D485}${S485}${LIST485.length()}${MAP485.length()}${TEMPLATE485}${NESTED485.length()}`;
    return s.length() + PICK485 + NEG485 + DEF485 + BITS485;
}

const int A486 = 3;
const int B486 = A486 * 7 + 2;
const int C486 = (B486 - A486) % 5;
const float F486 = <float>B486 / 2.0;
const decimal D486 = 1.5d * 3;
const string S486 = "prefix" + "x";
const boolean FLAG486 = B486 > 10;
const int[] LIST486 = [A486, B486, C486];
const map<int> MAP486 = {a: A486, b: B486};
const map<map<int>> NESTED486 = {x: MAP486, y: {c: C486}};
const int PICK486 = FLAG486 ? A486 : B486;
const int NEG486 = -A486;
const int? MAYBE486 = ();
const int DEF486 = MAYBE486 ?: 0;
const string TEMPLATE486 = string `${A486}-${S486}`;
const int SHIFTED486 = A486 << 2;
const int BITS486 = SHIFTED486 | (B486 & 7) ^ 1;

function run486() returns int {
    string s = string `${F486}${D486}${S486}${LIST486.length()}${MAP486.length()}${TEMPLATE486}${NESTED486.length()}`;
    return s.length() + PICK486 + NEG486 + DEF486 + BITS486;
}

const int A487 = 3;
const int B487 = A487 * 7 + 2;
const int C487 = (B487 - A487) % 5;
const float F487 = <float>B487 / 2.0;
const decimal D487 = 1.5d * 3;
const string S487 = "prefix" + "x";
const boolean FLAG487 = B487 > 10;
const int[] LIST487 = [A487, B487, C487];
const map<int> MAP487 = {a: A487, b: B487};
const map<map<int>> NESTED487 = {x: MAP487, y: {c: C487}};
const int PICK487 = FLAG487 ? A487 : B487;
const int NEG487 = -A487;
const int? MAYBE487 = ();
const int DEF487 = MAYBE487 ?: 0;
const string TEMPLATE487 = string `${A487}-${S487}`;
const int SHIFTED487 = A487 << 2;
const int BITS487 = SHIFTED487 | (B487 & 7) ^ 1;

function run487() returns int {
    string s = string `${F487}${D487}${S487}${LIST487.length()}${MAP487.length()}${TEMPLATE487}${NESTED487.length()}`;
    return s.length() + PICK487 + NEG487 + DEF487 + BITS487;
}

const int A488 = 3;
const int B488 = A488 * 7 + 2;
const int C488 = (B488 - A488) % 5;
const float F488 = <float>B488 / 2.0;
const decimal D488 = 1.5d * 3;
const string S488 = "prefix" + "x";
const boolean FLAG488 = B488 > 10;
const int[] LIST488 = [A488, B488, C488];
const map<int> MAP488 = {a: A488, b: B488};
const map<map<int>> NESTED488 = {x: MAP488, y: {c: C488}};
const int PICK488 = FLAG488 ? A488 : B488;
const int NEG488 = -A488;
const int? MAYBE488 = ();
const int DEF488 = MAYBE488 ?: 0;
const string TEMPLATE488 = string `${A488}-${S488}`;
const int SHIFTED488 = A488 << 2;
const int BITS488 = SHIFTED488 | (B488 & 7) ^ 1;

function run488() returns int {
    string s = string `${F488}${D488}${S488}${LIST488.length()}${MAP488.length()}${TEMPLATE488}${NESTED488.length()}`;
    return s.length() + PICK488 + NEG488 + DEF488 + BITS488;
}

const int A489 = 3;
const int B489 = A489 * 7 + 2;
const int C489 = (B489 - A489) % 5;
const float F489 = <float>B489 / 2.0;
const decimal D489 = 1.5d * 3;
const string S489 = "prefix" + "x";
const boolean FLAG489 = B489 > 10;
const int[] LIST489 = [A489, B489, C489];
const map<int> MAP489 = {a: A489, b: B489};
const map<map<int>> NESTED489 = {x: MAP489, y: {c: C489}};
const int PICK489 = FLAG489 ? A489 : B489;
const int NEG489 = -A489;
const int? MAYBE489 = ();
const int DEF489 = MAYBE489 ?: 0;
const string TEMPLATE489 = string `${A489}-${S489}`;
const int SHIFTED489 = A489 << 2;
const int BITS489 = SHIFTED489 | (B489 & 7) ^ 1;

function run489() returns int {
    string s = string `${F489}${D489}${S489}${LIST489.length()}${MAP489.length()}${TEMPLATE489}${NESTED489.length()}`;
    return s.length() + PICK489 + NEG489 + DEF489 + BITS489;
}

const int A490 = 3;
const int B490 = A490 * 7 + 2;
const int C490 = (B490 - A490) % 5;
const float F490 = <float>B490 / 2.0;
const decimal D490 = 1.5d * 3;
const string S490 = "prefix" + "x";
const boolean FLAG490 = B490 > 10;
const int[] LIST490 = [A490, B490, C490];
const map<int> MAP490 = {a: A490, b: B490};
const map<map<int>> NESTED490 = {x: MAP490, y: {c: C490}};
const int PICK490 = FLAG490 ? A490 : B490;
const int NEG490 = -A490;
const int? MAYBE490 = ();
const int DEF490 = MAYBE490 ?: 0;
const string TEMPLATE490 = string `${A490}-${S490}`;
const int SHIFTED490 = A490 << 2;
const int BITS490 = SHIFTED490 | (B490 & 7) ^ 1;

function run490() returns int {
    string s = string `${F490}${D490}${S490}${LIST490.length()}${MAP490.length()}${TEMPLATE490}${NESTED490.length()}`;
    return s.length() + PICK490 + NEG490 + DEF490 + BITS490;
}

const int A491 = 3;
const int B491 = A491 * 7 + 2;
const int C491 = (B491 - A491) % 5;
const float F491 = <float>B491 / 2.0;
const decimal D491 = 1.5d * 3;
const string S491 = "prefix" + "x";
const boolean FLAG491 = B491 > 10;
const int[] LIST491 = [A491, B491, C491];
const map<int> MAP491 = {a: A491, b: B491};
const map<map<int>> NESTED491 = {x: MAP491, y: {c: C491}};
const int PICK491 = FLAG491 ? A491 : B491;
const int NEG491 = -A491;
const int? MAYBE491 = ();
const int DEF491 = MAYBE491 ?: 0;
const string TEMPLATE491 = string `${A491}-${S491}`;
const int SHIFTED491 = A491 << 2;
const int BITS491 = SHIFTED491 | (B491 & 7) ^ 1;

function run491() returns int {
    string s = string `${F491}${D491}${S491}${LIST491.length()}${MAP491.length()}${TEMPLATE491}${NESTED491.length()}`;
    return s.length() + PICK491 + NEG491 + DEF491 + BITS491;
}

const int A492 = 3;
const int B492 = A492 * 7 + 2;
const int C492 = (B492 - A492) % 5;
const float F492 = <float>B492 / 2.0;
const decimal D492 = 1.5d * 3;
const string S492 = "prefix" + "x";
const boolean FLAG492 = B492 > 10;
const int[] LIST492 = [A492, B492, C492];
const map<int> MAP492 = {a: A492, b: B492};
const map<map<int>> NESTED492 = {x: MAP492, y: {c: C492}};
const int PICK492 = FLAG492 ? A492 : B492;
const int NEG492 = -A492;
const int? MAYBE492 = ();
const int DEF492 = MAYBE492 ?: 0;
const string TEMPLATE492 = string `${A492}-${S492}`;
const int SHIFTED492 = A492 << 2;
const int BITS492 = SHIFTED492 | (B492 & 7) ^ 1;

function run492() returns int {
    string s = string `${F492}${D492}${S492}${LIST492.length()}${MAP492.length()}${TEMPLATE492}${NESTED492.length()}`;
    return s.length() + PICK492 + NEG492 + DEF492 + BITS492;
}

const int A493 = 3;
const int B493 = A493 * 7 + 2;
const int C493 = (B493 - A493) % 5;
const float F493 = <float>B493 / 2.0;
const decimal D493 = 1.5d * 3;
const string S493 = "prefix" + "x";
const boolean FLAG493 = B493 > 10;
const int[] LIST493 = [A493, B493, C493];
const map<int> MAP493 = {a: A493, b: B493};
const map<map<int>> NESTED493 = {x: MAP493, y: {c: C493}};
const int PICK493 = FLAG493 ? A493 : B493;
const int NEG493 = -A493;
const int? MAYBE493 = ();
const int DEF493 = MAYBE493 ?: 0;
const string TEMPLATE493 = string `${A493}-${S493}`;
const int SHIFTED493 = A493 << 2;
const int BITS493 = SHIFTED493 | (B493 & 7) ^ 1;

function run493() returns int {
    string s = string `${F493}${D493}${S493}${LIST493.length()}${MAP493.length()}${TEMPLATE493}${NESTED493.length()}`;
    return s.length() + PICK493 + NEG493 + DEF493 + BITS493;
}

const int A494 = 3;
const int B494 = A494 * 7 + 2;
const int C494 = (B494 - A494) % 5;
const float F494 = <float>B494 / 2.0;
const decimal D494 = 1.5d * 3;
const string S494 = "prefix" + "x";
const boolean FLAG494 = B494 > 10;
const int[] LIST494 = [A494, B494, C494];
const map<int> MAP494 = {a: A494, b: B494};
const map<map<int>> NESTED494 = {x: MAP494, y: {c: C494}};
const int PICK494 = FLAG494 ? A494 : B494;
const int NEG494 = -A494;
const int? MAYBE494 = ();
const int DEF494 = MAYBE494 ?: 0;
const string TEMPLATE494 = string `${A494}-${S494}`;
const int SHIFTED494 = A494 << 2;
const int BITS494 = SHIFTED494 | (B494 & 7) ^ 1;

function run494() returns int {
    string s = string `${F494}${D494}${S494}${LIST494.length()}${MAP494.length()}${TEMPLATE494}${NESTED494.length()}`;
    return s.length() + PICK494 + NEG494 + DEF494 + BITS494;
}

const int A495 = 3;
const int B495 = A495 * 7 + 2;
const int C495 = (B495 - A495) % 5;
const float F495 = <float>B495 / 2.0;
const decimal D495 = 1.5d * 3;
const string S495 = "prefix" + "x";
const boolean FLAG495 = B495 > 10;
const int[] LIST495 = [A495, B495, C495];
const map<int> MAP495 = {a: A495, b: B495};
const map<map<int>> NESTED495 = {x: MAP495, y: {c: C495}};
const int PICK495 = FLAG495 ? A495 : B495;
const int NEG495 = -A495;
const int? MAYBE495 = ();
const int DEF495 = MAYBE495 ?: 0;
const string TEMPLATE495 = string `${A495}-${S495}`;
const int SHIFTED495 = A495 << 2;
const int BITS495 = SHIFTED495 | (B495 & 7) ^ 1;

function run495() returns int {
    string s = string `${F495}${D495}${S495}${LIST495.length()}${MAP495.length()}${TEMPLATE495}${NESTED495.length()}`;
    return s.length() + PICK495 + NEG495 + DEF495 + BITS495;
}

const int A496 = 3;
const int B496 = A496 * 7 + 2;
const int C496 = (B496 - A496) % 5;
const float F496 = <float>B496 / 2.0;
const decimal D496 = 1.5d * 3;
const string S496 = "prefix" + "x";
const boolean FLAG496 = B496 > 10;
const int[] LIST496 = [A496, B496, C496];
const map<int> MAP496 = {a: A496, b: B496};
const map<map<int>> NESTED496 = {x: MAP496, y: {c: C496}};
const int PICK496 = FLAG496 ? A496 : B496;
const int NEG496 = -A496;
const int? MAYBE496 = ();
const int DEF496 = MAYBE496 ?: 0;
const string TEMPLATE496 = string `${A496}-${S496}`;
const int SHIFTED496 = A496 << 2;
const int BITS496 = SHIFTED496 | (B496 & 7) ^ 1;

function run496() returns int {
    string s = string `${F496}${D496}${S496}${LIST496.length()}${MAP496.length()}${TEMPLATE496}${NESTED496.length()}`;
    return s.length() + PICK496 + NEG496 + DEF496 + BITS496;
}

const int A497 = 3;
const int B497 = A497 * 7 + 2;
const int C497 = (B497 - A497) % 5;
const float F497 = <float>B497 / 2.0;
const decimal D497 = 1.5d * 3;
const string S497 = "prefix" + "x";
const boolean FLAG497 = B497 > 10;
const int[] LIST497 = [A497, B497, C497];
const map<int> MAP497 = {a: A497, b: B497};
const map<map<int>> NESTED497 = {x: MAP497, y: {c: C497}};
const int PICK497 = FLAG497 ? A497 : B497;
const int NEG497 = -A497;
const int? MAYBE497 = ();
const int DEF497 = MAYBE497 ?: 0;
const string TEMPLATE497 = string `${A497}-${S497}`;
const int SHIFTED497 = A497 << 2;
const int BITS497 = SHIFTED497 | (B497 & 7) ^ 1;

function run497() returns int {
    string s = string `${F497}${D497}${S497}${LIST497.length()}${MAP497.length()}${TEMPLATE497}${NESTED497.length()}`;
    return s.length() + PICK497 + NEG497 + DEF497 + BITS497;
}

const int A498 = 3;
const int B498 = A498 * 7 + 2;
const int C498 = (B498 - A498) % 5;
const float F498 = <float>B498 / 2.0;
const decimal D498 = 1.5d * 3;
const string S498 = "prefix" + "x";
const boolean FLAG498 = B498 > 10;
const int[] LIST498 = [A498, B498, C498];
const map<int> MAP498 = {a: A498, b: B498};
const map<map<int>> NESTED498 = {x: MAP498, y: {c: C498}};
const int PICK498 = FLAG498 ? A498 : B498;
const int NEG498 = -A498;
const int? MAYBE498 = ();
const int DEF498 = MAYBE498 ?: 0;
const string TEMPLATE498 = string `${A498}-${S498}`;
const int SHIFTED498 = A498 << 2;
const int BITS498 = SHIFTED498 | (B498 & 7) ^ 1;

function run498() returns int {
    string s = string `${F498}${D498}${S498}${LIST498.length()}${MAP498.length()}${TEMPLATE498}${NESTED498.length()}`;
    return s.length() + PICK498 + NEG498 + DEF498 + BITS498;
}

const int A499 = 3;
const int B499 = A499 * 7 + 2;
const int C499 = (B499 - A499) % 5;
const float F499 = <float>B499 / 2.0;
const decimal D499 = 1.5d * 3;
const string S499 = "prefix" + "x";
const boolean FLAG499 = B499 > 10;
const int[] LIST499 = [A499, B499, C499];
const map<int> MAP499 = {a: A499, b: B499};
const map<map<int>> NESTED499 = {x: MAP499, y: {c: C499}};
const int PICK499 = FLAG499 ? A499 : B499;
const int NEG499 = -A499;
const int? MAYBE499 = ();
const int DEF499 = MAYBE499 ?: 0;
const string TEMPLATE499 = string `${A499}-${S499}`;
const int SHIFTED499 = A499 << 2;
const int BITS499 = SHIFTED499 | (B499 & 7) ^ 1;

function run499() returns int {
    string s = string `${F499}${D499}${S499}${LIST499.length()}${MAP499.length()}${TEMPLATE499}${NESTED499.length()}`;
    return s.length() + PICK499 + NEG499 + DEF499 + BITS499;
}

const int A500 = 3;
const int B500 = A500 * 7 + 2;
const int C500 = (B500 - A500) % 5;
const float F500 = <float>B500 / 2.0;
const decimal D500 = 1.5d * 3;
const string S500 = "prefix" + "x";
const boolean FLAG500 = B500 > 10;
const int[] LIST500 = [A500, B500, C500];
const map<int> MAP500 = {a: A500, b: B500};
const map<map<int>> NESTED500 = {x: MAP500, y: {c: C500}};
const int PICK500 = FLAG500 ? A500 : B500;
const int NEG500 = -A500;
const int? MAYBE500 = ();
const int DEF500 = MAYBE500 ?: 0;
const string TEMPLATE500 = string `${A500}-${S500}`;
const int SHIFTED500 = A500 << 2;
const int BITS500 = SHIFTED500 | (B500 & 7) ^ 1;

function run500() returns int {
    string s = string `${F500}${D500}${S500}${LIST500.length()}${MAP500.length()}${TEMPLATE500}${NESTED500.length()}`;
    return s.length() + PICK500 + NEG500 + DEF500 + BITS500;
}

const int A501 = 3;
const int B501 = A501 * 7 + 2;
const int C501 = (B501 - A501) % 5;
const float F501 = <float>B501 / 2.0;
const decimal D501 = 1.5d * 3;
const string S501 = "prefix" + "x";
const boolean FLAG501 = B501 > 10;
const int[] LIST501 = [A501, B501, C501];
const map<int> MAP501 = {a: A501, b: B501};
const map<map<int>> NESTED501 = {x: MAP501, y: {c: C501}};
const int PICK501 = FLAG501 ? A501 : B501;
const int NEG501 = -A501;
const int? MAYBE501 = ();
const int DEF501 = MAYBE501 ?: 0;
const string TEMPLATE501 = string `${A501}-${S501}`;
const int SHIFTED501 = A501 << 2;
const int BITS501 = SHIFTED501 | (B501 & 7) ^ 1;

function run501() returns int {
    string s = string `${F501}${D501}${S501}${LIST501.length()}${MAP501.length()}${TEMPLATE501}${NESTED501.length()}`;
    return s.length() + PICK501 + NEG501 + DEF501 + BITS501;
}

const int A502 = 3;
const int B502 = A502 * 7 + 2;
const int C502 = (B502 - A502) % 5;
const float F502 = <float>B502 / 2.0;
const decimal D502 = 1.5d * 3;
const string S502 = "prefix" + "x";
const boolean FLAG502 = B502 > 10;
const int[] LIST502 = [A502, B502, C502];
const map<int> MAP502 = {a: A502, b: B502};
const map<map<int>> NESTED502 = {x: MAP502, y: {c: C502}};
const int PICK502 = FLAG502 ? A502 : B502;
const int NEG502 = -A502;
const int? MAYBE502 = ();
const int DEF502 = MAYBE502 ?: 0;
const string TEMPLATE502 = string `${A502}-${S502}`;
const int SHIFTED502 = A502 << 2;
const int BITS502 = SHIFTED502 | (B502 & 7) ^ 1;

function run502() returns int {
    string s = string `${F502}${D502}${S502}${LIST502.length()}${MAP502.length()}${TEMPLATE502}${NESTED502.length()}`;
    return s.length() + PICK502 + NEG502 + DEF502 + BITS502;
}

const int A503 = 3;
const int B503 = A503 * 7 + 2;
const int C503 = (B503 - A503) % 5;
const float F503 = <float>B503 / 2.0;
const decimal D503 = 1.5d * 3;
const string S503 = "prefix" + "x";
const boolean FLAG503 = B503 > 10;
const int[] LIST503 = [A503, B503, C503];
const map<int> MAP503 = {a: A503, b: B503};
const map<map<int>> NESTED503 = {x: MAP503, y: {c: C503}};
const int PICK503 = FLAG503 ? A503 : B503;
const int NEG503 = -A503;
const int? MAYBE503 = ();
const int DEF503 = MAYBE503 ?: 0;
const string TEMPLATE503 = string `${A503}-${S503}`;
const int SHIFTED503 = A503 << 2;
const int BITS503 = SHIFTED503 | (B503 & 7) ^ 1;

function run503() returns int {
    string s = string `${F503}${D503}${S503}${LIST503.length()}${MAP503.length()}${TEMPLATE503}${NESTED503.length()}`;
    return s.length() + PICK503 + NEG503 + DEF503 + BITS503;
}

const int A504 = 3;
const int B504 = A504 * 7 + 2;
const int C504 = (B504 - A504) % 5;
const float F504 = <float>B504 / 2.0;
const decimal D504 = 1.5d * 3;
const string S504 = "prefix" + "x";
const boolean FLAG504 = B504 > 10;
const int[] LIST504 = [A504, B504, C504];
const map<int> MAP504 = {a: A504, b: B504};
const map<map<int>> NESTED504 = {x: MAP504, y: {c: C504}};
const int PICK504 = FLAG504 ? A504 : B504;
const int NEG504 = -A504;
const int? MAYBE504 = ();
const int DEF504 = MAYBE504 ?: 0;
const string TEMPLATE504 = string `${A504}-${S504}`;
const int SHIFTED504 = A504 << 2;
const int BITS504 = SHIFTED504 | (B504 & 7) ^ 1;

function run504() returns int {
    string s = string `${F504}${D504}${S504}${LIST504.length()}${MAP504.length()}${TEMPLATE504}${NESTED504.length()}`;
    return s.length() + PICK504 + NEG504 + DEF504 + BITS504;
}

const int A505 = 3;
const int B505 = A505 * 7 + 2;
const int C505 = (B505 - A505) % 5;
const float F505 = <float>B505 / 2.0;
const decimal D505 = 1.5d * 3;
const string S505 = "prefix" + "x";
const boolean FLAG505 = B505 > 10;
const int[] LIST505 = [A505, B505, C505];
const map<int> MAP505 = {a: A505, b: B505};
const map<map<int>> NESTED505 = {x: MAP505, y: {c: C505}};
const int PICK505 = FLAG505 ? A505 : B505;
const int NEG505 = -A505;
const int? MAYBE505 = ();
const int DEF505 = MAYBE505 ?: 0;
const string TEMPLATE505 = string `${A505}-${S505}`;
const int SHIFTED505 = A505 << 2;
const int BITS505 = SHIFTED505 | (B505 & 7) ^ 1;

function run505() returns int {
    string s = string `${F505}${D505}${S505}${LIST505.length()}${MAP505.length()}${TEMPLATE505}${NESTED505.length()}`;
    return s.length() + PICK505 + NEG505 + DEF505 + BITS505;
}

const int A506 = 3;
const int B506 = A506 * 7 + 2;
const int C506 = (B506 - A506) % 5;
const float F506 = <float>B506 / 2.0;
const decimal D506 = 1.5d * 3;
const string S506 = "prefix" + "x";
const boolean FLAG506 = B506 > 10;
const int[] LIST506 = [A506, B506, C506];
const map<int> MAP506 = {a: A506, b: B506};
const map<map<int>> NESTED506 = {x: MAP506, y: {c: C506}};
const int PICK506 = FLAG506 ? A506 : B506;
const int NEG506 = -A506;
const int? MAYBE506 = ();
const int DEF506 = MAYBE506 ?: 0;
const string TEMPLATE506 = string `${A506}-${S506}`;
const int SHIFTED506 = A506 << 2;
const int BITS506 = SHIFTED506 | (B506 & 7) ^ 1;

function run506() returns int {
    string s = string `${F506}${D506}${S506}${LIST506.length()}${MAP506.length()}${TEMPLATE506}${NESTED506.length()}`;
    return s.length() + PICK506 + NEG506 + DEF506 + BITS506;
}

const int A507 = 3;
const int B507 = A507 * 7 + 2;
const int C507 = (B507 - A507) % 5;
const float F507 = <float>B507 / 2.0;
const decimal D507 = 1.5d * 3;
const string S507 = "prefix" + "x";
const boolean FLAG507 = B507 > 10;
const int[] LIST507 = [A507, B507, C507];
const map<int> MAP507 = {a: A507, b: B507};
const map<map<int>> NESTED507 = {x: MAP507, y: {c: C507}};
const int PICK507 = FLAG507 ? A507 : B507;
const int NEG507 = -A507;
const int? MAYBE507 = ();
const int DEF507 = MAYBE507 ?: 0;
const string TEMPLATE507 = string `${A507}-${S507}`;
const int SHIFTED507 = A507 << 2;
const int BITS507 = SHIFTED507 | (B507 & 7) ^ 1;

function run507() returns int {
    string s = string `${F507}${D507}${S507}${LIST507.length()}${MAP507.length()}${TEMPLATE507}${NESTED507.length()}`;
    return s.length() + PICK507 + NEG507 + DEF507 + BITS507;
}

const int A508 = 3;
const int B508 = A508 * 7 + 2;
const int C508 = (B508 - A508) % 5;
const float F508 = <float>B508 / 2.0;
const decimal D508 = 1.5d * 3;
const string S508 = "prefix" + "x";
const boolean FLAG508 = B508 > 10;
const int[] LIST508 = [A508, B508, C508];
const map<int> MAP508 = {a: A508, b: B508};
const map<map<int>> NESTED508 = {x: MAP508, y: {c: C508}};
const int PICK508 = FLAG508 ? A508 : B508;
const int NEG508 = -A508;
const int? MAYBE508 = ();
const int DEF508 = MAYBE508 ?: 0;
const string TEMPLATE508 = string `${A508}-${S508}`;
const int SHIFTED508 = A508 << 2;
const int BITS508 = SHIFTED508 | (B508 & 7) ^ 1;

function run508() returns int {
    string s = string `${F508}${D508}${S508}${LIST508.length()}${MAP508.length()}${TEMPLATE508}${NESTED508.length()}`;
    return s.length() + PICK508 + NEG508 + DEF508 + BITS508;
}

const int A509 = 3;
const int B509 = A509 * 7 + 2;
const int C509 = (B509 - A509) % 5;
const float F509 = <float>B509 / 2.0;
const decimal D509 = 1.5d * 3;
const string S509 = "prefix" + "x";
const boolean FLAG509 = B509 > 10;
const int[] LIST509 = [A509, B509, C509];
const map<int> MAP509 = {a: A509, b: B509};
const map<map<int>> NESTED509 = {x: MAP509, y: {c: C509}};
const int PICK509 = FLAG509 ? A509 : B509;
const int NEG509 = -A509;
const int? MAYBE509 = ();
const int DEF509 = MAYBE509 ?: 0;
const string TEMPLATE509 = string `${A509}-${S509}`;
const int SHIFTED509 = A509 << 2;
const int BITS509 = SHIFTED509 | (B509 & 7) ^ 1;

function run509() returns int {
    string s = string `${F509}${D509}${S509}${LIST509.length()}${MAP509.length()}${TEMPLATE509}${NESTED509.length()}`;
    return s.length() + PICK509 + NEG509 + DEF509 + BITS509;
}

const int A510 = 3;
const int B510 = A510 * 7 + 2;
const int C510 = (B510 - A510) % 5;
const float F510 = <float>B510 / 2.0;
const decimal D510 = 1.5d * 3;
const string S510 = "prefix" + "x";
const boolean FLAG510 = B510 > 10;
const int[] LIST510 = [A510, B510, C510];
const map<int> MAP510 = {a: A510, b: B510};
const map<map<int>> NESTED510 = {x: MAP510, y: {c: C510}};
const int PICK510 = FLAG510 ? A510 : B510;
const int NEG510 = -A510;
const int? MAYBE510 = ();
const int DEF510 = MAYBE510 ?: 0;
const string TEMPLATE510 = string `${A510}-${S510}`;
const int SHIFTED510 = A510 << 2;
const int BITS510 = SHIFTED510 | (B510 & 7) ^ 1;

function run510() returns int {
    string s = string `${F510}${D510}${S510}${LIST510.length()}${MAP510.length()}${TEMPLATE510}${NESTED510.length()}`;
    return s.length() + PICK510 + NEG510 + DEF510 + BITS510;
}

const int A511 = 3;
const int B511 = A511 * 7 + 2;
const int C511 = (B511 - A511) % 5;
const float F511 = <float>B511 / 2.0;
const decimal D511 = 1.5d * 3;
const string S511 = "prefix" + "x";
const boolean FLAG511 = B511 > 10;
const int[] LIST511 = [A511, B511, C511];
const map<int> MAP511 = {a: A511, b: B511};
const map<map<int>> NESTED511 = {x: MAP511, y: {c: C511}};
const int PICK511 = FLAG511 ? A511 : B511;
const int NEG511 = -A511;
const int? MAYBE511 = ();
const int DEF511 = MAYBE511 ?: 0;
const string TEMPLATE511 = string `${A511}-${S511}`;
const int SHIFTED511 = A511 << 2;
const int BITS511 = SHIFTED511 | (B511 & 7) ^ 1;

function run511() returns int {
    string s = string `${F511}${D511}${S511}${LIST511.length()}${MAP511.length()}${TEMPLATE511}${NESTED511.length()}`;
    return s.length() + PICK511 + NEG511 + DEF511 + BITS511;
}

const int A512 = 3;
const int B512 = A512 * 7 + 2;
const int C512 = (B512 - A512) % 5;
const float F512 = <float>B512 / 2.0;
const decimal D512 = 1.5d * 3;
const string S512 = "prefix" + "x";
const boolean FLAG512 = B512 > 10;
const int[] LIST512 = [A512, B512, C512];
const map<int> MAP512 = {a: A512, b: B512};
const map<map<int>> NESTED512 = {x: MAP512, y: {c: C512}};
const int PICK512 = FLAG512 ? A512 : B512;
const int NEG512 = -A512;
const int? MAYBE512 = ();
const int DEF512 = MAYBE512 ?: 0;
const string TEMPLATE512 = string `${A512}-${S512}`;
const int SHIFTED512 = A512 << 2;
const int BITS512 = SHIFTED512 | (B512 & 7) ^ 1;

function run512() returns int {
    string s = string `${F512}${D512}${S512}${LIST512.length()}${MAP512.length()}${TEMPLATE512}${NESTED512.length()}`;
    return s.length() + PICK512 + NEG512 + DEF512 + BITS512;
}

const int A513 = 3;
const int B513 = A513 * 7 + 2;
const int C513 = (B513 - A513) % 5;
const float F513 = <float>B513 / 2.0;
const decimal D513 = 1.5d * 3;
const string S513 = "prefix" + "x";
const boolean FLAG513 = B513 > 10;
const int[] LIST513 = [A513, B513, C513];
const map<int> MAP513 = {a: A513, b: B513};
const map<map<int>> NESTED513 = {x: MAP513, y: {c: C513}};
const int PICK513 = FLAG513 ? A513 : B513;
const int NEG513 = -A513;
const int? MAYBE513 = ();
const int DEF513 = MAYBE513 ?: 0;
const string TEMPLATE513 = string `${A513}-${S513}`;
const int SHIFTED513 = A513 << 2;
const int BITS513 = SHIFTED513 | (B513 & 7) ^ 1;

function run513() returns int {
    string s = string `${F513}${D513}${S513}${LIST513.length()}${MAP513.length()}${TEMPLATE513}${NESTED513.length()}`;
    return s.length() + PICK513 + NEG513 + DEF513 + BITS513;
}

const int A514 = 3;
const int B514 = A514 * 7 + 2;
const int C514 = (B514 - A514) % 5;
const float F514 = <float>B514 / 2.0;
const decimal D514 = 1.5d * 3;
const string S514 = "prefix" + "x";
const boolean FLAG514 = B514 > 10;
const int[] LIST514 = [A514, B514, C514];
const map<int> MAP514 = {a: A514, b: B514};
const map<map<int>> NESTED514 = {x: MAP514, y: {c: C514}};
const int PICK514 = FLAG514 ? A514 : B514;
const int NEG514 = -A514;
const int? MAYBE514 = ();
const int DEF514 = MAYBE514 ?: 0;
const string TEMPLATE514 = string `${A514}-${S514}`;
const int SHIFTED514 = A514 << 2;
const int BITS514 = SHIFTED514 | (B514 & 7) ^ 1;

function run514() returns int {
    string s = string `${F514}${D514}${S514}${LIST514.length()}${MAP514.length()}${TEMPLATE514}${NESTED514.length()}`;
    return s.length() + PICK514 + NEG514 + DEF514 + BITS514;
}

const int A515 = 3;
const int B515 = A515 * 7 + 2;
const int C515 = (B515 - A515) % 5;
const float F515 = <float>B515 / 2.0;
const decimal D515 = 1.5d * 3;
const string S515 = "prefix" + "x";
const boolean FLAG515 = B515 > 10;
const int[] LIST515 = [A515, B515, C515];
const map<int> MAP515 = {a: A515, b: B515};
const map<map<int>> NESTED515 = {x: MAP515, y: {c: C515}};
const int PICK515 = FLAG515 ? A515 : B515;
const int NEG515 = -A515;
const int? MAYBE515 = ();
const int DEF515 = MAYBE515 ?: 0;
const string TEMPLATE515 = string `${A515}-${S515}`;
const int SHIFTED515 = A515 << 2;
const int BITS515 = SHIFTED515 | (B515 & 7) ^ 1;

function run515() returns int {
    string s = string `${F515}${D515}${S515}${LIST515.length()}${MAP515.length()}${TEMPLATE515}${NESTED515.length()}`;
    return s.length() + PICK515 + NEG515 + DEF515 + BITS515;
}

const int A516 = 3;
const int B516 = A516 * 7 + 2;
const int C516 = (B516 - A516) % 5;
const float F516 = <float>B516 / 2.0;
const decimal D516 = 1.5d * 3;
const string S516 = "prefix" + "x";
const boolean FLAG516 = B516 > 10;
const int[] LIST516 = [A516, B516, C516];
const map<int> MAP516 = {a: A516, b: B516};
const map<map<int>> NESTED516 = {x: MAP516, y: {c: C516}};
const int PICK516 = FLAG516 ? A516 : B516;
const int NEG516 = -A516;
const int? MAYBE516 = ();
const int DEF516 = MAYBE516 ?: 0;
const string TEMPLATE516 = string `${A516}-${S516}`;
const int SHIFTED516 = A516 << 2;
const int BITS516 = SHIFTED516 | (B516 & 7) ^ 1;

function run516() returns int {
    string s = string `${F516}${D516}${S516}${LIST516.length()}${MAP516.length()}${TEMPLATE516}${NESTED516.length()}`;
    return s.length() + PICK516 + NEG516 + DEF516 + BITS516;
}

const int A517 = 3;
const int B517 = A517 * 7 + 2;
const int C517 = (B517 - A517) % 5;
const float F517 = <float>B517 / 2.0;
const decimal D517 = 1.5d * 3;
const string S517 = "prefix" + "x";
const boolean FLAG517 = B517 > 10;
const int[] LIST517 = [A517, B517, C517];
const map<int> MAP517 = {a: A517, b: B517};
const map<map<int>> NESTED517 = {x: MAP517, y: {c: C517}};
const int PICK517 = FLAG517 ? A517 : B517;
const int NEG517 = -A517;
const int? MAYBE517 = ();
const int DEF517 = MAYBE517 ?: 0;
const string TEMPLATE517 = string `${A517}-${S517}`;
const int SHIFTED517 = A517 << 2;
const int BITS517 = SHIFTED517 | (B517 & 7) ^ 1;

function run517() returns int {
    string s = string `${F517}${D517}${S517}${LIST517.length()}${MAP517.length()}${TEMPLATE517}${NESTED517.length()}`;
    return s.length() + PICK517 + NEG517 + DEF517 + BITS517;
}

const int A518 = 3;
const int B518 = A518 * 7 + 2;
const int C518 = (B518 - A518) % 5;
const float F518 = <float>B518 / 2.0;
const decimal D518 = 1.5d * 3;
const string S518 = "prefix" + "x";
const boolean FLAG518 = B518 > 10;
const int[] LIST518 = [A518, B518, C518];
const map<int> MAP518 = {a: A518, b: B518};
const map<map<int>> NESTED518 = {x: MAP518, y: {c: C518}};
const int PICK518 = FLAG518 ? A518 : B518;
const int NEG518 = -A518;
const int? MAYBE518 = ();
const int DEF518 = MAYBE518 ?: 0;
const string TEMPLATE518 = string `${A518}-${S518}`;
const int SHIFTED518 = A518 << 2;
const int BITS518 = SHIFTED518 | (B518 & 7) ^ 1;

function run518() returns int {
    string s = string `${F518}${D518}${S518}${LIST518.length()}${MAP518.length()}${TEMPLATE518}${NESTED518.length()}`;
    return s.length() + PICK518 + NEG518 + DEF518 + BITS518;
}

const int A519 = 3;
const int B519 = A519 * 7 + 2;
const int C519 = (B519 - A519) % 5;
const float F519 = <float>B519 / 2.0;
const decimal D519 = 1.5d * 3;
const string S519 = "prefix" + "x";
const boolean FLAG519 = B519 > 10;
const int[] LIST519 = [A519, B519, C519];
const map<int> MAP519 = {a: A519, b: B519};
const map<map<int>> NESTED519 = {x: MAP519, y: {c: C519}};
const int PICK519 = FLAG519 ? A519 : B519;
const int NEG519 = -A519;
const int? MAYBE519 = ();
const int DEF519 = MAYBE519 ?: 0;
const string TEMPLATE519 = string `${A519}-${S519}`;
const int SHIFTED519 = A519 << 2;
const int BITS519 = SHIFTED519 | (B519 & 7) ^ 1;

function run519() returns int {
    string s = string `${F519}${D519}${S519}${LIST519.length()}${MAP519.length()}${TEMPLATE519}${NESTED519.length()}`;
    return s.length() + PICK519 + NEG519 + DEF519 + BITS519;
}

const int A520 = 3;
const int B520 = A520 * 7 + 2;
const int C520 = (B520 - A520) % 5;
const float F520 = <float>B520 / 2.0;
const decimal D520 = 1.5d * 3;
const string S520 = "prefix" + "x";
const boolean FLAG520 = B520 > 10;
const int[] LIST520 = [A520, B520, C520];
const map<int> MAP520 = {a: A520, b: B520};
const map<map<int>> NESTED520 = {x: MAP520, y: {c: C520}};
const int PICK520 = FLAG520 ? A520 : B520;
const int NEG520 = -A520;
const int? MAYBE520 = ();
const int DEF520 = MAYBE520 ?: 0;
const string TEMPLATE520 = string `${A520}-${S520}`;
const int SHIFTED520 = A520 << 2;
const int BITS520 = SHIFTED520 | (B520 & 7) ^ 1;

function run520() returns int {
    string s = string `${F520}${D520}${S520}${LIST520.length()}${MAP520.length()}${TEMPLATE520}${NESTED520.length()}`;
    return s.length() + PICK520 + NEG520 + DEF520 + BITS520;
}

const int A521 = 3;
const int B521 = A521 * 7 + 2;
const int C521 = (B521 - A521) % 5;
const float F521 = <float>B521 / 2.0;
const decimal D521 = 1.5d * 3;
const string S521 = "prefix" + "x";
const boolean FLAG521 = B521 > 10;
const int[] LIST521 = [A521, B521, C521];
const map<int> MAP521 = {a: A521, b: B521};
const map<map<int>> NESTED521 = {x: MAP521, y: {c: C521}};
const int PICK521 = FLAG521 ? A521 : B521;
const int NEG521 = -A521;
const int? MAYBE521 = ();
const int DEF521 = MAYBE521 ?: 0;
const string TEMPLATE521 = string `${A521}-${S521}`;
const int SHIFTED521 = A521 << 2;
const int BITS521 = SHIFTED521 | (B521 & 7) ^ 1;

function run521() returns int {
    string s = string `${F521}${D521}${S521}${LIST521.length()}${MAP521.length()}${TEMPLATE521}${NESTED521.length()}`;
    return s.length() + PICK521 + NEG521 + DEF521 + BITS521;
}

const int A522 = 3;
const int B522 = A522 * 7 + 2;
const int C522 = (B522 - A522) % 5;
const float F522 = <float>B522 / 2.0;
const decimal D522 = 1.5d * 3;
const string S522 = "prefix" + "x";
const boolean FLAG522 = B522 > 10;
const int[] LIST522 = [A522, B522, C522];
const map<int> MAP522 = {a: A522, b: B522};
const map<map<int>> NESTED522 = {x: MAP522, y: {c: C522}};
const int PICK522 = FLAG522 ? A522 : B522;
const int NEG522 = -A522;
const int? MAYBE522 = ();
const int DEF522 = MAYBE522 ?: 0;
const string TEMPLATE522 = string `${A522}-${S522}`;
const int SHIFTED522 = A522 << 2;
const int BITS522 = SHIFTED522 | (B522 & 7) ^ 1;

function run522() returns int {
    string s = string `${F522}${D522}${S522}${LIST522.length()}${MAP522.length()}${TEMPLATE522}${NESTED522.length()}`;
    return s.length() + PICK522 + NEG522 + DEF522 + BITS522;
}

const int A523 = 3;
const int B523 = A523 * 7 + 2;
const int C523 = (B523 - A523) % 5;
const float F523 = <float>B523 / 2.0;
const decimal D523 = 1.5d * 3;
const string S523 = "prefix" + "x";
const boolean FLAG523 = B523 > 10;
const int[] LIST523 = [A523, B523, C523];
const map<int> MAP523 = {a: A523, b: B523};
const map<map<int>> NESTED523 = {x: MAP523, y: {c: C523}};
const int PICK523 = FLAG523 ? A523 : B523;
const int NEG523 = -A523;
const int? MAYBE523 = ();
const int DEF523 = MAYBE523 ?: 0;
const string TEMPLATE523 = string `${A523}-${S523}`;
const int SHIFTED523 = A523 << 2;
const int BITS523 = SHIFTED523 | (B523 & 7) ^ 1;

function run523() returns int {
    string s = string `${F523}${D523}${S523}${LIST523.length()}${MAP523.length()}${TEMPLATE523}${NESTED523.length()}`;
    return s.length() + PICK523 + NEG523 + DEF523 + BITS523;
}

const int A524 = 3;
const int B524 = A524 * 7 + 2;
const int C524 = (B524 - A524) % 5;
const float F524 = <float>B524 / 2.0;
const decimal D524 = 1.5d * 3;
const string S524 = "prefix" + "x";
const boolean FLAG524 = B524 > 10;
const int[] LIST524 = [A524, B524, C524];
const map<int> MAP524 = {a: A524, b: B524};
const map<map<int>> NESTED524 = {x: MAP524, y: {c: C524}};
const int PICK524 = FLAG524 ? A524 : B524;
const int NEG524 = -A524;
const int? MAYBE524 = ();
const int DEF524 = MAYBE524 ?: 0;
const string TEMPLATE524 = string `${A524}-${S524}`;
const int SHIFTED524 = A524 << 2;
const int BITS524 = SHIFTED524 | (B524 & 7) ^ 1;

function run524() returns int {
    string s = string `${F524}${D524}${S524}${LIST524.length()}${MAP524.length()}${TEMPLATE524}${NESTED524.length()}`;
    return s.length() + PICK524 + NEG524 + DEF524 + BITS524;
}

const int A525 = 3;
const int B525 = A525 * 7 + 2;
const int C525 = (B525 - A525) % 5;
const float F525 = <float>B525 / 2.0;
const decimal D525 = 1.5d * 3;
const string S525 = "prefix" + "x";
const boolean FLAG525 = B525 > 10;
const int[] LIST525 = [A525, B525, C525];
const map<int> MAP525 = {a: A525, b: B525};
const map<map<int>> NESTED525 = {x: MAP525, y: {c: C525}};
const int PICK525 = FLAG525 ? A525 : B525;
const int NEG525 = -A525;
const int? MAYBE525 = ();
const int DEF525 = MAYBE525 ?: 0;
const string TEMPLATE525 = string `${A525}-${S525}`;
const int SHIFTED525 = A525 << 2;
const int BITS525 = SHIFTED525 | (B525 & 7) ^ 1;

function run525() returns int {
    string s = string `${F525}${D525}${S525}${LIST525.length()}${MAP525.length()}${TEMPLATE525}${NESTED525.length()}`;
    return s.length() + PICK525 + NEG525 + DEF525 + BITS525;
}

const int A526 = 3;
const int B526 = A526 * 7 + 2;
const int C526 = (B526 - A526) % 5;
const float F526 = <float>B526 / 2.0;
const decimal D526 = 1.5d * 3;
const string S526 = "prefix" + "x";
const boolean FLAG526 = B526 > 10;
const int[] LIST526 = [A526, B526, C526];
const map<int> MAP526 = {a: A526, b: B526};
const map<map<int>> NESTED526 = {x: MAP526, y: {c: C526}};
const int PICK526 = FLAG526 ? A526 : B526;
const int NEG526 = -A526;
const int? MAYBE526 = ();
const int DEF526 = MAYBE526 ?: 0;
const string TEMPLATE526 = string `${A526}-${S526}`;
const int SHIFTED526 = A526 << 2;
const int BITS526 = SHIFTED526 | (B526 & 7) ^ 1;

function run526() returns int {
    string s = string `${F526}${D526}${S526}${LIST526.length()}${MAP526.length()}${TEMPLATE526}${NESTED526.length()}`;
    return s.length() + PICK526 + NEG526 + DEF526 + BITS526;
}

const int A527 = 3;
const int B527 = A527 * 7 + 2;
const int C527 = (B527 - A527) % 5;
const float F527 = <float>B527 / 2.0;
const decimal D527 = 1.5d * 3;
const string S527 = "prefix" + "x";
const boolean FLAG527 = B527 > 10;
const int[] LIST527 = [A527, B527, C527];
const map<int> MAP527 = {a: A527, b: B527};
const map<map<int>> NESTED527 = {x: MAP527, y: {c: C527}};
const int PICK527 = FLAG527 ? A527 : B527;
const int NEG527 = -A527;
const int? MAYBE527 = ();
const int DEF527 = MAYBE527 ?: 0;
const string TEMPLATE527 = string `${A527}-${S527}`;
const int SHIFTED527 = A527 << 2;
const int BITS527 = SHIFTED527 | (B527 & 7) ^ 1;

function run527() returns int {
    string s = string `${F527}${D527}${S527}${LIST527.length()}${MAP527.length()}${TEMPLATE527}${NESTED527.length()}`;
    return s.length() + PICK527 + NEG527 + DEF527 + BITS527;
}

const int A528 = 3;
const int B528 = A528 * 7 + 2;
const int C528 = (B528 - A528) % 5;
const float F528 = <float>B528 / 2.0;
const decimal D528 = 1.5d * 3;
const string S528 = "prefix" + "x";
const boolean FLAG528 = B528 > 10;
const int[] LIST528 = [A528, B528, C528];
const map<int> MAP528 = {a: A528, b: B528};
const map<map<int>> NESTED528 = {x: MAP528, y: {c: C528}};
const int PICK528 = FLAG528 ? A528 : B528;
const int NEG528 = -A528;
const int? MAYBE528 = ();
const int DEF528 = MAYBE528 ?: 0;
const string TEMPLATE528 = string `${A528}-${S528}`;
const int SHIFTED528 = A528 << 2;
const int BITS528 = SHIFTED528 | (B528 & 7) ^ 1;

function run528() returns int {
    string s = string `${F528}${D528}${S528}${LIST528.length()}${MAP528.length()}${TEMPLATE528}${NESTED528.length()}`;
    return s.length() + PICK528 + NEG528 + DEF528 + BITS528;
}

const int A529 = 3;
const int B529 = A529 * 7 + 2;
const int C529 = (B529 - A529) % 5;
const float F529 = <float>B529 / 2.0;
const decimal D529 = 1.5d * 3;
const string S529 = "prefix" + "x";
const boolean FLAG529 = B529 > 10;
const int[] LIST529 = [A529, B529, C529];
const map<int> MAP529 = {a: A529, b: B529};
const map<map<int>> NESTED529 = {x: MAP529, y: {c: C529}};
const int PICK529 = FLAG529 ? A529 : B529;
const int NEG529 = -A529;
const int? MAYBE529 = ();
const int DEF529 = MAYBE529 ?: 0;
const string TEMPLATE529 = string `${A529}-${S529}`;
const int SHIFTED529 = A529 << 2;
const int BITS529 = SHIFTED529 | (B529 & 7) ^ 1;

function run529() returns int {
    string s = string `${F529}${D529}${S529}${LIST529.length()}${MAP529.length()}${TEMPLATE529}${NESTED529.length()}`;
    return s.length() + PICK529 + NEG529 + DEF529 + BITS529;
}

const int A530 = 3;
const int B530 = A530 * 7 + 2;
const int C530 = (B530 - A530) % 5;
const float F530 = <float>B530 / 2.0;
const decimal D530 = 1.5d * 3;
const string S530 = "prefix" + "x";
const boolean FLAG530 = B530 > 10;
const int[] LIST530 = [A530, B530, C530];
const map<int> MAP530 = {a: A530, b: B530};
const map<map<int>> NESTED530 = {x: MAP530, y: {c: C530}};
const int PICK530 = FLAG530 ? A530 : B530;
const int NEG530 = -A530;
const int? MAYBE530 = ();
const int DEF530 = MAYBE530 ?: 0;
const string TEMPLATE530 = string `${A530}-${S530}`;
const int SHIFTED530 = A530 << 2;
const int BITS530 = SHIFTED530 | (B530 & 7) ^ 1;

function run530() returns int {
    string s = string `${F530}${D530}${S530}${LIST530.length()}${MAP530.length()}${TEMPLATE530}${NESTED530.length()}`;
    return s.length() + PICK530 + NEG530 + DEF530 + BITS530;
}

const int A531 = 3;
const int B531 = A531 * 7 + 2;
const int C531 = (B531 - A531) % 5;
const float F531 = <float>B531 / 2.0;
const decimal D531 = 1.5d * 3;
const string S531 = "prefix" + "x";
const boolean FLAG531 = B531 > 10;
const int[] LIST531 = [A531, B531, C531];
const map<int> MAP531 = {a: A531, b: B531};
const map<map<int>> NESTED531 = {x: MAP531, y: {c: C531}};
const int PICK531 = FLAG531 ? A531 : B531;
const int NEG531 = -A531;
const int? MAYBE531 = ();
const int DEF531 = MAYBE531 ?: 0;
const string TEMPLATE531 = string `${A531}-${S531}`;
const int SHIFTED531 = A531 << 2;
const int BITS531 = SHIFTED531 | (B531 & 7) ^ 1;

function run531() returns int {
    string s = string `${F531}${D531}${S531}${LIST531.length()}${MAP531.length()}${TEMPLATE531}${NESTED531.length()}`;
    return s.length() + PICK531 + NEG531 + DEF531 + BITS531;
}

const int A532 = 3;
const int B532 = A532 * 7 + 2;
const int C532 = (B532 - A532) % 5;
const float F532 = <float>B532 / 2.0;
const decimal D532 = 1.5d * 3;
const string S532 = "prefix" + "x";
const boolean FLAG532 = B532 > 10;
const int[] LIST532 = [A532, B532, C532];
const map<int> MAP532 = {a: A532, b: B532};
const map<map<int>> NESTED532 = {x: MAP532, y: {c: C532}};
const int PICK532 = FLAG532 ? A532 : B532;
const int NEG532 = -A532;
const int? MAYBE532 = ();
const int DEF532 = MAYBE532 ?: 0;
const string TEMPLATE532 = string `${A532}-${S532}`;
const int SHIFTED532 = A532 << 2;
const int BITS532 = SHIFTED532 | (B532 & 7) ^ 1;

function run532() returns int {
    string s = string `${F532}${D532}${S532}${LIST532.length()}${MAP532.length()}${TEMPLATE532}${NESTED532.length()}`;
    return s.length() + PICK532 + NEG532 + DEF532 + BITS532;
}

const int A533 = 3;
const int B533 = A533 * 7 + 2;
const int C533 = (B533 - A533) % 5;
const float F533 = <float>B533 / 2.0;
const decimal D533 = 1.5d * 3;
const string S533 = "prefix" + "x";
const boolean FLAG533 = B533 > 10;
const int[] LIST533 = [A533, B533, C533];
const map<int> MAP533 = {a: A533, b: B533};
const map<map<int>> NESTED533 = {x: MAP533, y: {c: C533}};
const int PICK533 = FLAG533 ? A533 : B533;
const int NEG533 = -A533;
const int? MAYBE533 = ();
const int DEF533 = MAYBE533 ?: 0;
const string TEMPLATE533 = string `${A533}-${S533}`;
const int SHIFTED533 = A533 << 2;
const int BITS533 = SHIFTED533 | (B533 & 7) ^ 1;

function run533() returns int {
    string s = string `${F533}${D533}${S533}${LIST533.length()}${MAP533.length()}${TEMPLATE533}${NESTED533.length()}`;
    return s.length() + PICK533 + NEG533 + DEF533 + BITS533;
}

const int A534 = 3;
const int B534 = A534 * 7 + 2;
const int C534 = (B534 - A534) % 5;
const float F534 = <float>B534 / 2.0;
const decimal D534 = 1.5d * 3;
const string S534 = "prefix" + "x";
const boolean FLAG534 = B534 > 10;
const int[] LIST534 = [A534, B534, C534];
const map<int> MAP534 = {a: A534, b: B534};
const map<map<int>> NESTED534 = {x: MAP534, y: {c: C534}};
const int PICK534 = FLAG534 ? A534 : B534;
const int NEG534 = -A534;
const int? MAYBE534 = ();
const int DEF534 = MAYBE534 ?: 0;
const string TEMPLATE534 = string `${A534}-${S534}`;
const int SHIFTED534 = A534 << 2;
const int BITS534 = SHIFTED534 | (B534 & 7) ^ 1;

function run534() returns int {
    string s = string `${F534}${D534}${S534}${LIST534.length()}${MAP534.length()}${TEMPLATE534}${NESTED534.length()}`;
    return s.length() + PICK534 + NEG534 + DEF534 + BITS534;
}

const int A535 = 3;
const int B535 = A535 * 7 + 2;
const int C535 = (B535 - A535) % 5;
const float F535 = <float>B535 / 2.0;
const decimal D535 = 1.5d * 3;
const string S535 = "prefix" + "x";
const boolean FLAG535 = B535 > 10;
const int[] LIST535 = [A535, B535, C535];
const map<int> MAP535 = {a: A535, b: B535};
const map<map<int>> NESTED535 = {x: MAP535, y: {c: C535}};
const int PICK535 = FLAG535 ? A535 : B535;
const int NEG535 = -A535;
const int? MAYBE535 = ();
const int DEF535 = MAYBE535 ?: 0;
const string TEMPLATE535 = string `${A535}-${S535}`;
const int SHIFTED535 = A535 << 2;
const int BITS535 = SHIFTED535 | (B535 & 7) ^ 1;

function run535() returns int {
    string s = string `${F535}${D535}${S535}${LIST535.length()}${MAP535.length()}${TEMPLATE535}${NESTED535.length()}`;
    return s.length() + PICK535 + NEG535 + DEF535 + BITS535;
}

const int A536 = 3;
const int B536 = A536 * 7 + 2;
const int C536 = (B536 - A536) % 5;
const float F536 = <float>B536 / 2.0;
const decimal D536 = 1.5d * 3;
const string S536 = "prefix" + "x";
const boolean FLAG536 = B536 > 10;
const int[] LIST536 = [A536, B536, C536];
const map<int> MAP536 = {a: A536, b: B536};
const map<map<int>> NESTED536 = {x: MAP536, y: {c: C536}};
const int PICK536 = FLAG536 ? A536 : B536;
const int NEG536 = -A536;
const int? MAYBE536 = ();
const int DEF536 = MAYBE536 ?: 0;
const string TEMPLATE536 = string `${A536}-${S536}`;
const int SHIFTED536 = A536 << 2;
const int BITS536 = SHIFTED536 | (B536 & 7) ^ 1;

function run536() returns int {
    string s = string `${F536}${D536}${S536}${LIST536.length()}${MAP536.length()}${TEMPLATE536}${NESTED536.length()}`;
    return s.length() + PICK536 + NEG536 + DEF536 + BITS536;
}

const int A537 = 3;
const int B537 = A537 * 7 + 2;
const int C537 = (B537 - A537) % 5;
const float F537 = <float>B537 / 2.0;
const decimal D537 = 1.5d * 3;
const string S537 = "prefix" + "x";
const boolean FLAG537 = B537 > 10;
const int[] LIST537 = [A537, B537, C537];
const map<int> MAP537 = {a: A537, b: B537};
const map<map<int>> NESTED537 = {x: MAP537, y: {c: C537}};
const int PICK537 = FLAG537 ? A537 : B537;
const int NEG537 = -A537;
const int? MAYBE537 = ();
const int DEF537 = MAYBE537 ?: 0;
const string TEMPLATE537 = string `${A537}-${S537}`;
const int SHIFTED537 = A537 << 2;
const int BITS537 = SHIFTED537 | (B537 & 7) ^ 1;

function run537() returns int {
    string s = string `${F537}${D537}${S537}${LIST537.length()}${MAP537.length()}${TEMPLATE537}${NESTED537.length()}`;
    return s.length() + PICK537 + NEG537 + DEF537 + BITS537;
}

const int A538 = 3;
const int B538 = A538 * 7 + 2;
const int C538 = (B538 - A538) % 5;
const float F538 = <float>B538 / 2.0;
const decimal D538 = 1.5d * 3;
const string S538 = "prefix" + "x";
const boolean FLAG538 = B538 > 10;
const int[] LIST538 = [A538, B538, C538];
const map<int> MAP538 = {a: A538, b: B538};
const map<map<int>> NESTED538 = {x: MAP538, y: {c: C538}};
const int PICK538 = FLAG538 ? A538 : B538;
const int NEG538 = -A538;
const int? MAYBE538 = ();
const int DEF538 = MAYBE538 ?: 0;
const string TEMPLATE538 = string `${A538}-${S538}`;
const int SHIFTED538 = A538 << 2;
const int BITS538 = SHIFTED538 | (B538 & 7) ^ 1;

function run538() returns int {
    string s = string `${F538}${D538}${S538}${LIST538.length()}${MAP538.length()}${TEMPLATE538}${NESTED538.length()}`;
    return s.length() + PICK538 + NEG538 + DEF538 + BITS538;
}

const int A539 = 3;
const int B539 = A539 * 7 + 2;
const int C539 = (B539 - A539) % 5;
const float F539 = <float>B539 / 2.0;
const decimal D539 = 1.5d * 3;
const string S539 = "prefix" + "x";
const boolean FLAG539 = B539 > 10;
const int[] LIST539 = [A539, B539, C539];
const map<int> MAP539 = {a: A539, b: B539};
const map<map<int>> NESTED539 = {x: MAP539, y: {c: C539}};
const int PICK539 = FLAG539 ? A539 : B539;
const int NEG539 = -A539;
const int? MAYBE539 = ();
const int DEF539 = MAYBE539 ?: 0;
const string TEMPLATE539 = string `${A539}-${S539}`;
const int SHIFTED539 = A539 << 2;
const int BITS539 = SHIFTED539 | (B539 & 7) ^ 1;

function run539() returns int {
    string s = string `${F539}${D539}${S539}${LIST539.length()}${MAP539.length()}${TEMPLATE539}${NESTED539.length()}`;
    return s.length() + PICK539 + NEG539 + DEF539 + BITS539;
}

const int A540 = 3;
const int B540 = A540 * 7 + 2;
const int C540 = (B540 - A540) % 5;
const float F540 = <float>B540 / 2.0;
const decimal D540 = 1.5d * 3;
const string S540 = "prefix" + "x";
const boolean FLAG540 = B540 > 10;
const int[] LIST540 = [A540, B540, C540];
const map<int> MAP540 = {a: A540, b: B540};
const map<map<int>> NESTED540 = {x: MAP540, y: {c: C540}};
const int PICK540 = FLAG540 ? A540 : B540;
const int NEG540 = -A540;
const int? MAYBE540 = ();
const int DEF540 = MAYBE540 ?: 0;
const string TEMPLATE540 = string `${A540}-${S540}`;
const int SHIFTED540 = A540 << 2;
const int BITS540 = SHIFTED540 | (B540 & 7) ^ 1;

function run540() returns int {
    string s = string `${F540}${D540}${S540}${LIST540.length()}${MAP540.length()}${TEMPLATE540}${NESTED540.length()}`;
    return s.length() + PICK540 + NEG540 + DEF540 + BITS540;
}

const int A541 = 3;
const int B541 = A541 * 7 + 2;
const int C541 = (B541 - A541) % 5;
const float F541 = <float>B541 / 2.0;
const decimal D541 = 1.5d * 3;
const string S541 = "prefix" + "x";
const boolean FLAG541 = B541 > 10;
const int[] LIST541 = [A541, B541, C541];
const map<int> MAP541 = {a: A541, b: B541};
const map<map<int>> NESTED541 = {x: MAP541, y: {c: C541}};
const int PICK541 = FLAG541 ? A541 : B541;
const int NEG541 = -A541;
const int? MAYBE541 = ();
const int DEF541 = MAYBE541 ?: 0;
const string TEMPLATE541 = string `${A541}-${S541}`;
const int SHIFTED541 = A541 << 2;
const int BITS541 = SHIFTED541 | (B541 & 7) ^ 1;

function run541() returns int {
    string s = string `${F541}${D541}${S541}${LIST541.length()}${MAP541.length()}${TEMPLATE541}${NESTED541.length()}`;
    return s.length() + PICK541 + NEG541 + DEF541 + BITS541;
}

const int A542 = 3;
const int B542 = A542 * 7 + 2;
const int C542 = (B542 - A542) % 5;
const float F542 = <float>B542 / 2.0;
const decimal D542 = 1.5d * 3;
const string S542 = "prefix" + "x";
const boolean FLAG542 = B542 > 10;
const int[] LIST542 = [A542, B542, C542];
const map<int> MAP542 = {a: A542, b: B542};
const map<map<int>> NESTED542 = {x: MAP542, y: {c: C542}};
const int PICK542 = FLAG542 ? A542 : B542;
const int NEG542 = -A542;
const int? MAYBE542 = ();
const int DEF542 = MAYBE542 ?: 0;
const string TEMPLATE542 = string `${A542}-${S542}`;
const int SHIFTED542 = A542 << 2;
const int BITS542 = SHIFTED542 | (B542 & 7) ^ 1;

function run542() returns int {
    string s = string `${F542}${D542}${S542}${LIST542.length()}${MAP542.length()}${TEMPLATE542}${NESTED542.length()}`;
    return s.length() + PICK542 + NEG542 + DEF542 + BITS542;
}

const int A543 = 3;
const int B543 = A543 * 7 + 2;
const int C543 = (B543 - A543) % 5;
const float F543 = <float>B543 / 2.0;
const decimal D543 = 1.5d * 3;
const string S543 = "prefix" + "x";
const boolean FLAG543 = B543 > 10;
const int[] LIST543 = [A543, B543, C543];
const map<int> MAP543 = {a: A543, b: B543};
const map<map<int>> NESTED543 = {x: MAP543, y: {c: C543}};
const int PICK543 = FLAG543 ? A543 : B543;
const int NEG543 = -A543;
const int? MAYBE543 = ();
const int DEF543 = MAYBE543 ?: 0;
const string TEMPLATE543 = string `${A543}-${S543}`;
const int SHIFTED543 = A543 << 2;
const int BITS543 = SHIFTED543 | (B543 & 7) ^ 1;

function run543() returns int {
    string s = string `${F543}${D543}${S543}${LIST543.length()}${MAP543.length()}${TEMPLATE543}${NESTED543.length()}`;
    return s.length() + PICK543 + NEG543 + DEF543 + BITS543;
}

const int A544 = 3;
const int B544 = A544 * 7 + 2;
const int C544 = (B544 - A544) % 5;
const float F544 = <float>B544 / 2.0;
const decimal D544 = 1.5d * 3;
const string S544 = "prefix" + "x";
const boolean FLAG544 = B544 > 10;
const int[] LIST544 = [A544, B544, C544];
const map<int> MAP544 = {a: A544, b: B544};
const map<map<int>> NESTED544 = {x: MAP544, y: {c: C544}};
const int PICK544 = FLAG544 ? A544 : B544;
const int NEG544 = -A544;
const int? MAYBE544 = ();
const int DEF544 = MAYBE544 ?: 0;
const string TEMPLATE544 = string `${A544}-${S544}`;
const int SHIFTED544 = A544 << 2;
const int BITS544 = SHIFTED544 | (B544 & 7) ^ 1;

function run544() returns int {
    string s = string `${F544}${D544}${S544}${LIST544.length()}${MAP544.length()}${TEMPLATE544}${NESTED544.length()}`;
    return s.length() + PICK544 + NEG544 + DEF544 + BITS544;
}

const int A545 = 3;
const int B545 = A545 * 7 + 2;
const int C545 = (B545 - A545) % 5;
const float F545 = <float>B545 / 2.0;
const decimal D545 = 1.5d * 3;
const string S545 = "prefix" + "x";
const boolean FLAG545 = B545 > 10;
const int[] LIST545 = [A545, B545, C545];
const map<int> MAP545 = {a: A545, b: B545};
const map<map<int>> NESTED545 = {x: MAP545, y: {c: C545}};
const int PICK545 = FLAG545 ? A545 : B545;
const int NEG545 = -A545;
const int? MAYBE545 = ();
const int DEF545 = MAYBE545 ?: 0;
const string TEMPLATE545 = string `${A545}-${S545}`;
const int SHIFTED545 = A545 << 2;
const int BITS545 = SHIFTED545 | (B545 & 7) ^ 1;

function run545() returns int {
    string s = string `${F545}${D545}${S545}${LIST545.length()}${MAP545.length()}${TEMPLATE545}${NESTED545.length()}`;
    return s.length() + PICK545 + NEG545 + DEF545 + BITS545;
}

const int A546 = 3;
const int B546 = A546 * 7 + 2;
const int C546 = (B546 - A546) % 5;
const float F546 = <float>B546 / 2.0;
const decimal D546 = 1.5d * 3;
const string S546 = "prefix" + "x";
const boolean FLAG546 = B546 > 10;
const int[] LIST546 = [A546, B546, C546];
const map<int> MAP546 = {a: A546, b: B546};
const map<map<int>> NESTED546 = {x: MAP546, y: {c: C546}};
const int PICK546 = FLAG546 ? A546 : B546;
const int NEG546 = -A546;
const int? MAYBE546 = ();
const int DEF546 = MAYBE546 ?: 0;
const string TEMPLATE546 = string `${A546}-${S546}`;
const int SHIFTED546 = A546 << 2;
const int BITS546 = SHIFTED546 | (B546 & 7) ^ 1;

function run546() returns int {
    string s = string `${F546}${D546}${S546}${LIST546.length()}${MAP546.length()}${TEMPLATE546}${NESTED546.length()}`;
    return s.length() + PICK546 + NEG546 + DEF546 + BITS546;
}

const int A547 = 3;
const int B547 = A547 * 7 + 2;
const int C547 = (B547 - A547) % 5;
const float F547 = <float>B547 / 2.0;
const decimal D547 = 1.5d * 3;
const string S547 = "prefix" + "x";
const boolean FLAG547 = B547 > 10;
const int[] LIST547 = [A547, B547, C547];
const map<int> MAP547 = {a: A547, b: B547};
const map<map<int>> NESTED547 = {x: MAP547, y: {c: C547}};
const int PICK547 = FLAG547 ? A547 : B547;
const int NEG547 = -A547;
const int? MAYBE547 = ();
const int DEF547 = MAYBE547 ?: 0;
const string TEMPLATE547 = string `${A547}-${S547}`;
const int SHIFTED547 = A547 << 2;
const int BITS547 = SHIFTED547 | (B547 & 7) ^ 1;

function run547() returns int {
    string s = string `${F547}${D547}${S547}${LIST547.length()}${MAP547.length()}${TEMPLATE547}${NESTED547.length()}`;
    return s.length() + PICK547 + NEG547 + DEF547 + BITS547;
}

const int A548 = 3;
const int B548 = A548 * 7 + 2;
const int C548 = (B548 - A548) % 5;
const float F548 = <float>B548 / 2.0;
const decimal D548 = 1.5d * 3;
const string S548 = "prefix" + "x";
const boolean FLAG548 = B548 > 10;
const int[] LIST548 = [A548, B548, C548];
const map<int> MAP548 = {a: A548, b: B548};
const map<map<int>> NESTED548 = {x: MAP548, y: {c: C548}};
const int PICK548 = FLAG548 ? A548 : B548;
const int NEG548 = -A548;
const int? MAYBE548 = ();
const int DEF548 = MAYBE548 ?: 0;
const string TEMPLATE548 = string `${A548}-${S548}`;
const int SHIFTED548 = A548 << 2;
const int BITS548 = SHIFTED548 | (B548 & 7) ^ 1;

function run548() returns int {
    string s = string `${F548}${D548}${S548}${LIST548.length()}${MAP548.length()}${TEMPLATE548}${NESTED548.length()}`;
    return s.length() + PICK548 + NEG548 + DEF548 + BITS548;
}

const int A549 = 3;
const int B549 = A549 * 7 + 2;
const int C549 = (B549 - A549) % 5;
const float F549 = <float>B549 / 2.0;
const decimal D549 = 1.5d * 3;
const string S549 = "prefix" + "x";
const boolean FLAG549 = B549 > 10;
const int[] LIST549 = [A549, B549, C549];
const map<int> MAP549 = {a: A549, b: B549};
const map<map<int>> NESTED549 = {x: MAP549, y: {c: C549}};
const int PICK549 = FLAG549 ? A549 : B549;
const int NEG549 = -A549;
const int? MAYBE549 = ();
const int DEF549 = MAYBE549 ?: 0;
const string TEMPLATE549 = string `${A549}-${S549}`;
const int SHIFTED549 = A549 << 2;
const int BITS549 = SHIFTED549 | (B549 & 7) ^ 1;

function run549() returns int {
    string s = string `${F549}${D549}${S549}${LIST549.length()}${MAP549.length()}${TEMPLATE549}${NESTED549.length()}`;
    return s.length() + PICK549 + NEG549 + DEF549 + BITS549;
}

const int A550 = 3;
const int B550 = A550 * 7 + 2;
const int C550 = (B550 - A550) % 5;
const float F550 = <float>B550 / 2.0;
const decimal D550 = 1.5d * 3;
const string S550 = "prefix" + "x";
const boolean FLAG550 = B550 > 10;
const int[] LIST550 = [A550, B550, C550];
const map<int> MAP550 = {a: A550, b: B550};
const map<map<int>> NESTED550 = {x: MAP550, y: {c: C550}};
const int PICK550 = FLAG550 ? A550 : B550;
const int NEG550 = -A550;
const int? MAYBE550 = ();
const int DEF550 = MAYBE550 ?: 0;
const string TEMPLATE550 = string `${A550}-${S550}`;
const int SHIFTED550 = A550 << 2;
const int BITS550 = SHIFTED550 | (B550 & 7) ^ 1;

function run550() returns int {
    string s = string `${F550}${D550}${S550}${LIST550.length()}${MAP550.length()}${TEMPLATE550}${NESTED550.length()}`;
    return s.length() + PICK550 + NEG550 + DEF550 + BITS550;
}

const int A551 = 3;
const int B551 = A551 * 7 + 2;
const int C551 = (B551 - A551) % 5;
const float F551 = <float>B551 / 2.0;
const decimal D551 = 1.5d * 3;
const string S551 = "prefix" + "x";
const boolean FLAG551 = B551 > 10;
const int[] LIST551 = [A551, B551, C551];
const map<int> MAP551 = {a: A551, b: B551};
const map<map<int>> NESTED551 = {x: MAP551, y: {c: C551}};
const int PICK551 = FLAG551 ? A551 : B551;
const int NEG551 = -A551;
const int? MAYBE551 = ();
const int DEF551 = MAYBE551 ?: 0;
const string TEMPLATE551 = string `${A551}-${S551}`;
const int SHIFTED551 = A551 << 2;
const int BITS551 = SHIFTED551 | (B551 & 7) ^ 1;

function run551() returns int {
    string s = string `${F551}${D551}${S551}${LIST551.length()}${MAP551.length()}${TEMPLATE551}${NESTED551.length()}`;
    return s.length() + PICK551 + NEG551 + DEF551 + BITS551;
}

const int A552 = 3;
const int B552 = A552 * 7 + 2;
const int C552 = (B552 - A552) % 5;
const float F552 = <float>B552 / 2.0;
const decimal D552 = 1.5d * 3;
const string S552 = "prefix" + "x";
const boolean FLAG552 = B552 > 10;
const int[] LIST552 = [A552, B552, C552];
const map<int> MAP552 = {a: A552, b: B552};
const map<map<int>> NESTED552 = {x: MAP552, y: {c: C552}};
const int PICK552 = FLAG552 ? A552 : B552;
const int NEG552 = -A552;
const int? MAYBE552 = ();
const int DEF552 = MAYBE552 ?: 0;
const string TEMPLATE552 = string `${A552}-${S552}`;
const int SHIFTED552 = A552 << 2;
const int BITS552 = SHIFTED552 | (B552 & 7) ^ 1;

function run552() returns int {
    string s = string `${F552}${D552}${S552}${LIST552.length()}${MAP552.length()}${TEMPLATE552}${NESTED552.length()}`;
    return s.length() + PICK552 + NEG552 + DEF552 + BITS552;
}

const int A553 = 3;
const int B553 = A553 * 7 + 2;
const int C553 = (B553 - A553) % 5;
const float F553 = <float>B553 / 2.0;
const decimal D553 = 1.5d * 3;
const string S553 = "prefix" + "x";
const boolean FLAG553 = B553 > 10;
const int[] LIST553 = [A553, B553, C553];
const map<int> MAP553 = {a: A553, b: B553};
const map<map<int>> NESTED553 = {x: MAP553, y: {c: C553}};
const int PICK553 = FLAG553 ? A553 : B553;
const int NEG553 = -A553;
const int? MAYBE553 = ();
const int DEF553 = MAYBE553 ?: 0;
const string TEMPLATE553 = string `${A553}-${S553}`;
const int SHIFTED553 = A553 << 2;
const int BITS553 = SHIFTED553 | (B553 & 7) ^ 1;

function run553() returns int {
    string s = string `${F553}${D553}${S553}${LIST553.length()}${MAP553.length()}${TEMPLATE553}${NESTED553.length()}`;
    return s.length() + PICK553 + NEG553 + DEF553 + BITS553;
}

const int A554 = 3;
const int B554 = A554 * 7 + 2;
const int C554 = (B554 - A554) % 5;
const float F554 = <float>B554 / 2.0;
const decimal D554 = 1.5d * 3;
const string S554 = "prefix" + "x";
const boolean FLAG554 = B554 > 10;
const int[] LIST554 = [A554, B554, C554];
const map<int> MAP554 = {a: A554, b: B554};
const map<map<int>> NESTED554 = {x: MAP554, y: {c: C554}};
const int PICK554 = FLAG554 ? A554 : B554;
const int NEG554 = -A554;
const int? MAYBE554 = ();
const int DEF554 = MAYBE554 ?: 0;
const string TEMPLATE554 = string `${A554}-${S554}`;
const int SHIFTED554 = A554 << 2;
const int BITS554 = SHIFTED554 | (B554 & 7) ^ 1;

function run554() returns int {
    string s = string `${F554}${D554}${S554}${LIST554.length()}${MAP554.length()}${TEMPLATE554}${NESTED554.length()}`;
    return s.length() + PICK554 + NEG554 + DEF554 + BITS554;
}

const int A555 = 3;
const int B555 = A555 * 7 + 2;
const int C555 = (B555 - A555) % 5;
const float F555 = <float>B555 / 2.0;
const decimal D555 = 1.5d * 3;
const string S555 = "prefix" + "x";
const boolean FLAG555 = B555 > 10;
const int[] LIST555 = [A555, B555, C555];
const map<int> MAP555 = {a: A555, b: B555};
const map<map<int>> NESTED555 = {x: MAP555, y: {c: C555}};
const int PICK555 = FLAG555 ? A555 : B555;
const int NEG555 = -A555;
const int? MAYBE555 = ();
const int DEF555 = MAYBE555 ?: 0;
const string TEMPLATE555 = string `${A555}-${S555}`;
const int SHIFTED555 = A555 << 2;
const int BITS555 = SHIFTED555 | (B555 & 7) ^ 1;

function run555() returns int {
    string s = string `${F555}${D555}${S555}${LIST555.length()}${MAP555.length()}${TEMPLATE555}${NESTED555.length()}`;
    return s.length() + PICK555 + NEG555 + DEF555 + BITS555;
}

const int A556 = 3;
const int B556 = A556 * 7 + 2;
const int C556 = (B556 - A556) % 5;
const float F556 = <float>B556 / 2.0;
const decimal D556 = 1.5d * 3;
const string S556 = "prefix" + "x";
const boolean FLAG556 = B556 > 10;
const int[] LIST556 = [A556, B556, C556];
const map<int> MAP556 = {a: A556, b: B556};
const map<map<int>> NESTED556 = {x: MAP556, y: {c: C556}};
const int PICK556 = FLAG556 ? A556 : B556;
const int NEG556 = -A556;
const int? MAYBE556 = ();
const int DEF556 = MAYBE556 ?: 0;
const string TEMPLATE556 = string `${A556}-${S556}`;
const int SHIFTED556 = A556 << 2;
const int BITS556 = SHIFTED556 | (B556 & 7) ^ 1;

function run556() returns int {
    string s = string `${F556}${D556}${S556}${LIST556.length()}${MAP556.length()}${TEMPLATE556}${NESTED556.length()}`;
    return s.length() + PICK556 + NEG556 + DEF556 + BITS556;
}

const int A557 = 3;
const int B557 = A557 * 7 + 2;
const int C557 = (B557 - A557) % 5;
const float F557 = <float>B557 / 2.0;
const decimal D557 = 1.5d * 3;
const string S557 = "prefix" + "x";
const boolean FLAG557 = B557 > 10;
const int[] LIST557 = [A557, B557, C557];
const map<int> MAP557 = {a: A557, b: B557};
const map<map<int>> NESTED557 = {x: MAP557, y: {c: C557}};
const int PICK557 = FLAG557 ? A557 : B557;
const int NEG557 = -A557;
const int? MAYBE557 = ();
const int DEF557 = MAYBE557 ?: 0;
const string TEMPLATE557 = string `${A557}-${S557}`;
const int SHIFTED557 = A557 << 2;
const int BITS557 = SHIFTED557 | (B557 & 7) ^ 1;

function run557() returns int {
    string s = string `${F557}${D557}${S557}${LIST557.length()}${MAP557.length()}${TEMPLATE557}${NESTED557.length()}`;
    return s.length() + PICK557 + NEG557 + DEF557 + BITS557;
}

const int A558 = 3;
const int B558 = A558 * 7 + 2;
const int C558 = (B558 - A558) % 5;
const float F558 = <float>B558 / 2.0;
const decimal D558 = 1.5d * 3;
const string S558 = "prefix" + "x";
const boolean FLAG558 = B558 > 10;
const int[] LIST558 = [A558, B558, C558];
const map<int> MAP558 = {a: A558, b: B558};
const map<map<int>> NESTED558 = {x: MAP558, y: {c: C558}};
const int PICK558 = FLAG558 ? A558 : B558;
const int NEG558 = -A558;
const int? MAYBE558 = ();
const int DEF558 = MAYBE558 ?: 0;
const string TEMPLATE558 = string `${A558}-${S558}`;
const int SHIFTED558 = A558 << 2;
const int BITS558 = SHIFTED558 | (B558 & 7) ^ 1;

function run558() returns int {
    string s = string `${F558}${D558}${S558}${LIST558.length()}${MAP558.length()}${TEMPLATE558}${NESTED558.length()}`;
    return s.length() + PICK558 + NEG558 + DEF558 + BITS558;
}

const int A559 = 3;
const int B559 = A559 * 7 + 2;
const int C559 = (B559 - A559) % 5;
const float F559 = <float>B559 / 2.0;
const decimal D559 = 1.5d * 3;
const string S559 = "prefix" + "x";
const boolean FLAG559 = B559 > 10;
const int[] LIST559 = [A559, B559, C559];
const map<int> MAP559 = {a: A559, b: B559};
const map<map<int>> NESTED559 = {x: MAP559, y: {c: C559}};
const int PICK559 = FLAG559 ? A559 : B559;
const int NEG559 = -A559;
const int? MAYBE559 = ();
const int DEF559 = MAYBE559 ?: 0;
const string TEMPLATE559 = string `${A559}-${S559}`;
const int SHIFTED559 = A559 << 2;
const int BITS559 = SHIFTED559 | (B559 & 7) ^ 1;

function run559() returns int {
    string s = string `${F559}${D559}${S559}${LIST559.length()}${MAP559.length()}${TEMPLATE559}${NESTED559.length()}`;
    return s.length() + PICK559 + NEG559 + DEF559 + BITS559;
}

const int A560 = 3;
const int B560 = A560 * 7 + 2;
const int C560 = (B560 - A560) % 5;
const float F560 = <float>B560 / 2.0;
const decimal D560 = 1.5d * 3;
const string S560 = "prefix" + "x";
const boolean FLAG560 = B560 > 10;
const int[] LIST560 = [A560, B560, C560];
const map<int> MAP560 = {a: A560, b: B560};
const map<map<int>> NESTED560 = {x: MAP560, y: {c: C560}};
const int PICK560 = FLAG560 ? A560 : B560;
const int NEG560 = -A560;
const int? MAYBE560 = ();
const int DEF560 = MAYBE560 ?: 0;
const string TEMPLATE560 = string `${A560}-${S560}`;
const int SHIFTED560 = A560 << 2;
const int BITS560 = SHIFTED560 | (B560 & 7) ^ 1;

function run560() returns int {
    string s = string `${F560}${D560}${S560}${LIST560.length()}${MAP560.length()}${TEMPLATE560}${NESTED560.length()}`;
    return s.length() + PICK560 + NEG560 + DEF560 + BITS560;
}

const int A561 = 3;
const int B561 = A561 * 7 + 2;
const int C561 = (B561 - A561) % 5;
const float F561 = <float>B561 / 2.0;
const decimal D561 = 1.5d * 3;
const string S561 = "prefix" + "x";
const boolean FLAG561 = B561 > 10;
const int[] LIST561 = [A561, B561, C561];
const map<int> MAP561 = {a: A561, b: B561};
const map<map<int>> NESTED561 = {x: MAP561, y: {c: C561}};
const int PICK561 = FLAG561 ? A561 : B561;
const int NEG561 = -A561;
const int? MAYBE561 = ();
const int DEF561 = MAYBE561 ?: 0;
const string TEMPLATE561 = string `${A561}-${S561}`;
const int SHIFTED561 = A561 << 2;
const int BITS561 = SHIFTED561 | (B561 & 7) ^ 1;

function run561() returns int {
    string s = string `${F561}${D561}${S561}${LIST561.length()}${MAP561.length()}${TEMPLATE561}${NESTED561.length()}`;
    return s.length() + PICK561 + NEG561 + DEF561 + BITS561;
}

const int A562 = 3;
const int B562 = A562 * 7 + 2;
const int C562 = (B562 - A562) % 5;
const float F562 = <float>B562 / 2.0;
const decimal D562 = 1.5d * 3;
const string S562 = "prefix" + "x";
const boolean FLAG562 = B562 > 10;
const int[] LIST562 = [A562, B562, C562];
const map<int> MAP562 = {a: A562, b: B562};
const map<map<int>> NESTED562 = {x: MAP562, y: {c: C562}};
const int PICK562 = FLAG562 ? A562 : B562;
const int NEG562 = -A562;
const int? MAYBE562 = ();
const int DEF562 = MAYBE562 ?: 0;
const string TEMPLATE562 = string `${A562}-${S562}`;
const int SHIFTED562 = A562 << 2;
const int BITS562 = SHIFTED562 | (B562 & 7) ^ 1;

function run562() returns int {
    string s = string `${F562}${D562}${S562}${LIST562.length()}${MAP562.length()}${TEMPLATE562}${NESTED562.length()}`;
    return s.length() + PICK562 + NEG562 + DEF562 + BITS562;
}

const int A563 = 3;
const int B563 = A563 * 7 + 2;
const int C563 = (B563 - A563) % 5;
const float F563 = <float>B563 / 2.0;
const decimal D563 = 1.5d * 3;
const string S563 = "prefix" + "x";
const boolean FLAG563 = B563 > 10;
const int[] LIST563 = [A563, B563, C563];
const map<int> MAP563 = {a: A563, b: B563};
const map<map<int>> NESTED563 = {x: MAP563, y: {c: C563}};
const int PICK563 = FLAG563 ? A563 : B563;
const int NEG563 = -A563;
const int? MAYBE563 = ();
const int DEF563 = MAYBE563 ?: 0;
const string TEMPLATE563 = string `${A563}-${S563}`;
const int SHIFTED563 = A563 << 2;
const int BITS563 = SHIFTED563 | (B563 & 7) ^ 1;

function run563() returns int {
    string s = string `${F563}${D563}${S563}${LIST563.length()}${MAP563.length()}${TEMPLATE563}${NESTED563.length()}`;
    return s.length() + PICK563 + NEG563 + DEF563 + BITS563;
}

const int A564 = 3;
const int B564 = A564 * 7 + 2;
const int C564 = (B564 - A564) % 5;
const float F564 = <float>B564 / 2.0;
const decimal D564 = 1.5d * 3;
const string S564 = "prefix" + "x";
const boolean FLAG564 = B564 > 10;
const int[] LIST564 = [A564, B564, C564];
const map<int> MAP564 = {a: A564, b: B564};
const map<map<int>> NESTED564 = {x: MAP564, y: {c: C564}};
const int PICK564 = FLAG564 ? A564 : B564;
const int NEG564 = -A564;
const int? MAYBE564 = ();
const int DEF564 = MAYBE564 ?: 0;
const string TEMPLATE564 = string `${A564}-${S564}`;
const int SHIFTED564 = A564 << 2;
const int BITS564 = SHIFTED564 | (B564 & 7) ^ 1;

function run564() returns int {
    string s = string `${F564}${D564}${S564}${LIST564.length()}${MAP564.length()}${TEMPLATE564}${NESTED564.length()}`;
    return s.length() + PICK564 + NEG564 + DEF564 + BITS564;
}

const int A565 = 3;
const int B565 = A565 * 7 + 2;
const int C565 = (B565 - A565) % 5;
const float F565 = <float>B565 / 2.0;
const decimal D565 = 1.5d * 3;
const string S565 = "prefix" + "x";
const boolean FLAG565 = B565 > 10;
const int[] LIST565 = [A565, B565, C565];
const map<int> MAP565 = {a: A565, b: B565};
const map<map<int>> NESTED565 = {x: MAP565, y: {c: C565}};
const int PICK565 = FLAG565 ? A565 : B565;
const int NEG565 = -A565;
const int? MAYBE565 = ();
const int DEF565 = MAYBE565 ?: 0;
const string TEMPLATE565 = string `${A565}-${S565}`;
const int SHIFTED565 = A565 << 2;
const int BITS565 = SHIFTED565 | (B565 & 7) ^ 1;

function run565() returns int {
    string s = string `${F565}${D565}${S565}${LIST565.length()}${MAP565.length()}${TEMPLATE565}${NESTED565.length()}`;
    return s.length() + PICK565 + NEG565 + DEF565 + BITS565;
}

const int A566 = 3;
const int B566 = A566 * 7 + 2;
const int C566 = (B566 - A566) % 5;
const float F566 = <float>B566 / 2.0;
const decimal D566 = 1.5d * 3;
const string S566 = "prefix" + "x";
const boolean FLAG566 = B566 > 10;
const int[] LIST566 = [A566, B566, C566];
const map<int> MAP566 = {a: A566, b: B566};
const map<map<int>> NESTED566 = {x: MAP566, y: {c: C566}};
const int PICK566 = FLAG566 ? A566 : B566;
const int NEG566 = -A566;
const int? MAYBE566 = ();
const int DEF566 = MAYBE566 ?: 0;
const string TEMPLATE566 = string `${A566}-${S566}`;
const int SHIFTED566 = A566 << 2;
const int BITS566 = SHIFTED566 | (B566 & 7) ^ 1;

function run566() returns int {
    string s = string `${F566}${D566}${S566}${LIST566.length()}${MAP566.length()}${TEMPLATE566}${NESTED566.length()}`;
    return s.length() + PICK566 + NEG566 + DEF566 + BITS566;
}

const int A567 = 3;
const int B567 = A567 * 7 + 2;
const int C567 = (B567 - A567) % 5;
const float F567 = <float>B567 / 2.0;
const decimal D567 = 1.5d * 3;
const string S567 = "prefix" + "x";
const boolean FLAG567 = B567 > 10;
const int[] LIST567 = [A567, B567, C567];
const map<int> MAP567 = {a: A567, b: B567};
const map<map<int>> NESTED567 = {x: MAP567, y: {c: C567}};
const int PICK567 = FLAG567 ? A567 : B567;
const int NEG567 = -A567;
const int? MAYBE567 = ();
const int DEF567 = MAYBE567 ?: 0;
const string TEMPLATE567 = string `${A567}-${S567}`;
const int SHIFTED567 = A567 << 2;
const int BITS567 = SHIFTED567 | (B567 & 7) ^ 1;

function run567() returns int {
    string s = string `${F567}${D567}${S567}${LIST567.length()}${MAP567.length()}${TEMPLATE567}${NESTED567.length()}`;
    return s.length() + PICK567 + NEG567 + DEF567 + BITS567;
}

const int A568 = 3;
const int B568 = A568 * 7 + 2;
const int C568 = (B568 - A568) % 5;
const float F568 = <float>B568 / 2.0;
const decimal D568 = 1.5d * 3;
const string S568 = "prefix" + "x";
const boolean FLAG568 = B568 > 10;
const int[] LIST568 = [A568, B568, C568];
const map<int> MAP568 = {a: A568, b: B568};
const map<map<int>> NESTED568 = {x: MAP568, y: {c: C568}};
const int PICK568 = FLAG568 ? A568 : B568;
const int NEG568 = -A568;
const int? MAYBE568 = ();
const int DEF568 = MAYBE568 ?: 0;
const string TEMPLATE568 = string `${A568}-${S568}`;
const int SHIFTED568 = A568 << 2;
const int BITS568 = SHIFTED568 | (B568 & 7) ^ 1;

function run568() returns int {
    string s = string `${F568}${D568}${S568}${LIST568.length()}${MAP568.length()}${TEMPLATE568}${NESTED568.length()}`;
    return s.length() + PICK568 + NEG568 + DEF568 + BITS568;
}

const int A569 = 3;
const int B569 = A569 * 7 + 2;
const int C569 = (B569 - A569) % 5;
const float F569 = <float>B569 / 2.0;
const decimal D569 = 1.5d * 3;
const string S569 = "prefix" + "x";
const boolean FLAG569 = B569 > 10;
const int[] LIST569 = [A569, B569, C569];
const map<int> MAP569 = {a: A569, b: B569};
const map<map<int>> NESTED569 = {x: MAP569, y: {c: C569}};
const int PICK569 = FLAG569 ? A569 : B569;
const int NEG569 = -A569;
const int? MAYBE569 = ();
const int DEF569 = MAYBE569 ?: 0;
const string TEMPLATE569 = string `${A569}-${S569}`;
const int SHIFTED569 = A569 << 2;
const int BITS569 = SHIFTED569 | (B569 & 7) ^ 1;

function run569() returns int {
    string s = string `${F569}${D569}${S569}${LIST569.length()}${MAP569.length()}${TEMPLATE569}${NESTED569.length()}`;
    return s.length() + PICK569 + NEG569 + DEF569 + BITS569;
}

const int A570 = 3;
const int B570 = A570 * 7 + 2;
const int C570 = (B570 - A570) % 5;
const float F570 = <float>B570 / 2.0;
const decimal D570 = 1.5d * 3;
const string S570 = "prefix" + "x";
const boolean FLAG570 = B570 > 10;
const int[] LIST570 = [A570, B570, C570];
const map<int> MAP570 = {a: A570, b: B570};
const map<map<int>> NESTED570 = {x: MAP570, y: {c: C570}};
const int PICK570 = FLAG570 ? A570 : B570;
const int NEG570 = -A570;
const int? MAYBE570 = ();
const int DEF570 = MAYBE570 ?: 0;
const string TEMPLATE570 = string `${A570}-${S570}`;
const int SHIFTED570 = A570 << 2;
const int BITS570 = SHIFTED570 | (B570 & 7) ^ 1;

function run570() returns int {
    string s = string `${F570}${D570}${S570}${LIST570.length()}${MAP570.length()}${TEMPLATE570}${NESTED570.length()}`;
    return s.length() + PICK570 + NEG570 + DEF570 + BITS570;
}

const int A571 = 3;
const int B571 = A571 * 7 + 2;
const int C571 = (B571 - A571) % 5;
const float F571 = <float>B571 / 2.0;
const decimal D571 = 1.5d * 3;
const string S571 = "prefix" + "x";
const boolean FLAG571 = B571 > 10;
const int[] LIST571 = [A571, B571, C571];
const map<int> MAP571 = {a: A571, b: B571};
const map<map<int>> NESTED571 = {x: MAP571, y: {c: C571}};
const int PICK571 = FLAG571 ? A571 : B571;
const int NEG571 = -A571;
const int? MAYBE571 = ();
const int DEF571 = MAYBE571 ?: 0;
const string TEMPLATE571 = string `${A571}-${S571}`;
const int SHIFTED571 = A571 << 2;
const int BITS571 = SHIFTED571 | (B571 & 7) ^ 1;

function run571() returns int {
    string s = string `${F571}${D571}${S571}${LIST571.length()}${MAP571.length()}${TEMPLATE571}${NESTED571.length()}`;
    return s.length() + PICK571 + NEG571 + DEF571 + BITS571;
}

const int A572 = 3;
const int B572 = A572 * 7 + 2;
const int C572 = (B572 - A572) % 5;
const float F572 = <float>B572 / 2.0;
const decimal D572 = 1.5d * 3;
const string S572 = "prefix" + "x";
const boolean FLAG572 = B572 > 10;
const int[] LIST572 = [A572, B572, C572];
const map<int> MAP572 = {a: A572, b: B572};
const map<map<int>> NESTED572 = {x: MAP572, y: {c: C572}};
const int PICK572 = FLAG572 ? A572 : B572;
const int NEG572 = -A572;
const int? MAYBE572 = ();
const int DEF572 = MAYBE572 ?: 0;
const string TEMPLATE572 = string `${A572}-${S572}`;
const int SHIFTED572 = A572 << 2;
const int BITS572 = SHIFTED572 | (B572 & 7) ^ 1;

function run572() returns int {
    string s = string `${F572}${D572}${S572}${LIST572.length()}${MAP572.length()}${TEMPLATE572}${NESTED572.length()}`;
    return s.length() + PICK572 + NEG572 + DEF572 + BITS572;
}

const int A573 = 3;
const int B573 = A573 * 7 + 2;
const int C573 = (B573 - A573) % 5;
const float F573 = <float>B573 / 2.0;
const decimal D573 = 1.5d * 3;
const string S573 = "prefix" + "x";
const boolean FLAG573 = B573 > 10;
const int[] LIST573 = [A573, B573, C573];
const map<int> MAP573 = {a: A573, b: B573};
const map<map<int>> NESTED573 = {x: MAP573, y: {c: C573}};
const int PICK573 = FLAG573 ? A573 : B573;
const int NEG573 = -A573;
const int? MAYBE573 = ();
const int DEF573 = MAYBE573 ?: 0;
const string TEMPLATE573 = string `${A573}-${S573}`;
const int SHIFTED573 = A573 << 2;
const int BITS573 = SHIFTED573 | (B573 & 7) ^ 1;

function run573() returns int {
    string s = string `${F573}${D573}${S573}${LIST573.length()}${MAP573.length()}${TEMPLATE573}${NESTED573.length()}`;
    return s.length() + PICK573 + NEG573 + DEF573 + BITS573;
}

const int A574 = 3;
const int B574 = A574 * 7 + 2;
const int C574 = (B574 - A574) % 5;
const float F574 = <float>B574 / 2.0;
const decimal D574 = 1.5d * 3;
const string S574 = "prefix" + "x";
const boolean FLAG574 = B574 > 10;
const int[] LIST574 = [A574, B574, C574];
const map<int> MAP574 = {a: A574, b: B574};
const map<map<int>> NESTED574 = {x: MAP574, y: {c: C574}};
const int PICK574 = FLAG574 ? A574 : B574;
const int NEG574 = -A574;
const int? MAYBE574 = ();
const int DEF574 = MAYBE574 ?: 0;
const string TEMPLATE574 = string `${A574}-${S574}`;
const int SHIFTED574 = A574 << 2;
const int BITS574 = SHIFTED574 | (B574 & 7) ^ 1;

function run574() returns int {
    string s = string `${F574}${D574}${S574}${LIST574.length()}${MAP574.length()}${TEMPLATE574}${NESTED574.length()}`;
    return s.length() + PICK574 + NEG574 + DEF574 + BITS574;
}

const int A575 = 3;
const int B575 = A575 * 7 + 2;
const int C575 = (B575 - A575) % 5;
const float F575 = <float>B575 / 2.0;
const decimal D575 = 1.5d * 3;
const string S575 = "prefix" + "x";
const boolean FLAG575 = B575 > 10;
const int[] LIST575 = [A575, B575, C575];
const map<int> MAP575 = {a: A575, b: B575};
const map<map<int>> NESTED575 = {x: MAP575, y: {c: C575}};
const int PICK575 = FLAG575 ? A575 : B575;
const int NEG575 = -A575;
const int? MAYBE575 = ();
const int DEF575 = MAYBE575 ?: 0;
const string TEMPLATE575 = string `${A575}-${S575}`;
const int SHIFTED575 = A575 << 2;
const int BITS575 = SHIFTED575 | (B575 & 7) ^ 1;

function run575() returns int {
    string s = string `${F575}${D575}${S575}${LIST575.length()}${MAP575.length()}${TEMPLATE575}${NESTED575.length()}`;
    return s.length() + PICK575 + NEG575 + DEF575 + BITS575;
}

const int A576 = 3;
const int B576 = A576 * 7 + 2;
const int C576 = (B576 - A576) % 5;
const float F576 = <float>B576 / 2.0;
const decimal D576 = 1.5d * 3;
const string S576 = "prefix" + "x";
const boolean FLAG576 = B576 > 10;
const int[] LIST576 = [A576, B576, C576];
const map<int> MAP576 = {a: A576, b: B576};
const map<map<int>> NESTED576 = {x: MAP576, y: {c: C576}};
const int PICK576 = FLAG576 ? A576 : B576;
const int NEG576 = -A576;
const int? MAYBE576 = ();
const int DEF576 = MAYBE576 ?: 0;
const string TEMPLATE576 = string `${A576}-${S576}`;
const int SHIFTED576 = A576 << 2;
const int BITS576 = SHIFTED576 | (B576 & 7) ^ 1;

function run576() returns int {
    string s = string `${F576}${D576}${S576}${LIST576.length()}${MAP576.length()}${TEMPLATE576}${NESTED576.length()}`;
    return s.length() + PICK576 + NEG576 + DEF576 + BITS576;
}

const int A577 = 3;
const int B577 = A577 * 7 + 2;
const int C577 = (B577 - A577) % 5;
const float F577 = <float>B577 / 2.0;
const decimal D577 = 1.5d * 3;
const string S577 = "prefix" + "x";
const boolean FLAG577 = B577 > 10;
const int[] LIST577 = [A577, B577, C577];
const map<int> MAP577 = {a: A577, b: B577};
const map<map<int>> NESTED577 = {x: MAP577, y: {c: C577}};
const int PICK577 = FLAG577 ? A577 : B577;
const int NEG577 = -A577;
const int? MAYBE577 = ();
const int DEF577 = MAYBE577 ?: 0;
const string TEMPLATE577 = string `${A577}-${S577}`;
const int SHIFTED577 = A577 << 2;
const int BITS577 = SHIFTED577 | (B577 & 7) ^ 1;

function run577() returns int {
    string s = string `${F577}${D577}${S577}${LIST577.length()}${MAP577.length()}${TEMPLATE577}${NESTED577.length()}`;
    return s.length() + PICK577 + NEG577 + DEF577 + BITS577;
}

const int A578 = 3;
const int B578 = A578 * 7 + 2;
const int C578 = (B578 - A578) % 5;
const float F578 = <float>B578 / 2.0;
const decimal D578 = 1.5d * 3;
const string S578 = "prefix" + "x";
const boolean FLAG578 = B578 > 10;
const int[] LIST578 = [A578, B578, C578];
const map<int> MAP578 = {a: A578, b: B578};
const map<map<int>> NESTED578 = {x: MAP578, y: {c: C578}};
const int PICK578 = FLAG578 ? A578 : B578;
const int NEG578 = -A578;
const int? MAYBE578 = ();
const int DEF578 = MAYBE578 ?: 0;
const string TEMPLATE578 = string `${A578}-${S578}`;
const int SHIFTED578 = A578 << 2;
const int BITS578 = SHIFTED578 | (B578 & 7) ^ 1;

function run578() returns int {
    string s = string `${F578}${D578}${S578}${LIST578.length()}${MAP578.length()}${TEMPLATE578}${NESTED578.length()}`;
    return s.length() + PICK578 + NEG578 + DEF578 + BITS578;
}

const int A579 = 3;
const int B579 = A579 * 7 + 2;
const int C579 = (B579 - A579) % 5;
const float F579 = <float>B579 / 2.0;
const decimal D579 = 1.5d * 3;
const string S579 = "prefix" + "x";
const boolean FLAG579 = B579 > 10;
const int[] LIST579 = [A579, B579, C579];
const map<int> MAP579 = {a: A579, b: B579};
const map<map<int>> NESTED579 = {x: MAP579, y: {c: C579}};
const int PICK579 = FLAG579 ? A579 : B579;
const int NEG579 = -A579;
const int? MAYBE579 = ();
const int DEF579 = MAYBE579 ?: 0;
const string TEMPLATE579 = string `${A579}-${S579}`;
const int SHIFTED579 = A579 << 2;
const int BITS579 = SHIFTED579 | (B579 & 7) ^ 1;

function run579() returns int {
    string s = string `${F579}${D579}${S579}${LIST579.length()}${MAP579.length()}${TEMPLATE579}${NESTED579.length()}`;
    return s.length() + PICK579 + NEG579 + DEF579 + BITS579;
}

const int A580 = 3;
const int B580 = A580 * 7 + 2;
const int C580 = (B580 - A580) % 5;
const float F580 = <float>B580 / 2.0;
const decimal D580 = 1.5d * 3;
const string S580 = "prefix" + "x";
const boolean FLAG580 = B580 > 10;
const int[] LIST580 = [A580, B580, C580];
const map<int> MAP580 = {a: A580, b: B580};
const map<map<int>> NESTED580 = {x: MAP580, y: {c: C580}};
const int PICK580 = FLAG580 ? A580 : B580;
const int NEG580 = -A580;
const int? MAYBE580 = ();
const int DEF580 = MAYBE580 ?: 0;
const string TEMPLATE580 = string `${A580}-${S580}`;
const int SHIFTED580 = A580 << 2;
const int BITS580 = SHIFTED580 | (B580 & 7) ^ 1;

function run580() returns int {
    string s = string `${F580}${D580}${S580}${LIST580.length()}${MAP580.length()}${TEMPLATE580}${NESTED580.length()}`;
    return s.length() + PICK580 + NEG580 + DEF580 + BITS580;
}

const int A581 = 3;
const int B581 = A581 * 7 + 2;
const int C581 = (B581 - A581) % 5;
const float F581 = <float>B581 / 2.0;
const decimal D581 = 1.5d * 3;
const string S581 = "prefix" + "x";
const boolean FLAG581 = B581 > 10;
const int[] LIST581 = [A581, B581, C581];
const map<int> MAP581 = {a: A581, b: B581};
const map<map<int>> NESTED581 = {x: MAP581, y: {c: C581}};
const int PICK581 = FLAG581 ? A581 : B581;
const int NEG581 = -A581;
const int? MAYBE581 = ();
const int DEF581 = MAYBE581 ?: 0;
const string TEMPLATE581 = string `${A581}-${S581}`;
const int SHIFTED581 = A581 << 2;
const int BITS581 = SHIFTED581 | (B581 & 7) ^ 1;

function run581() returns int {
    string s = string `${F581}${D581}${S581}${LIST581.length()}${MAP581.length()}${TEMPLATE581}${NESTED581.length()}`;
    return s.length() + PICK581 + NEG581 + DEF581 + BITS581;
}

const int A582 = 3;
const int B582 = A582 * 7 + 2;
const int C582 = (B582 - A582) % 5;
const float F582 = <float>B582 / 2.0;
const decimal D582 = 1.5d * 3;
const string S582 = "prefix" + "x";
const boolean FLAG582 = B582 > 10;
const int[] LIST582 = [A582, B582, C582];
const map<int> MAP582 = {a: A582, b: B582};
const map<map<int>> NESTED582 = {x: MAP582, y: {c: C582}};
const int PICK582 = FLAG582 ? A582 : B582;
const int NEG582 = -A582;
const int? MAYBE582 = ();
const int DEF582 = MAYBE582 ?: 0;
const string TEMPLATE582 = string `${A582}-${S582}`;
const int SHIFTED582 = A582 << 2;
const int BITS582 = SHIFTED582 | (B582 & 7) ^ 1;

function run582() returns int {
    string s = string `${F582}${D582}${S582}${LIST582.length()}${MAP582.length()}${TEMPLATE582}${NESTED582.length()}`;
    return s.length() + PICK582 + NEG582 + DEF582 + BITS582;
}

const int A583 = 3;
const int B583 = A583 * 7 + 2;
const int C583 = (B583 - A583) % 5;
const float F583 = <float>B583 / 2.0;
const decimal D583 = 1.5d * 3;
const string S583 = "prefix" + "x";
const boolean FLAG583 = B583 > 10;
const int[] LIST583 = [A583, B583, C583];
const map<int> MAP583 = {a: A583, b: B583};
const map<map<int>> NESTED583 = {x: MAP583, y: {c: C583}};
const int PICK583 = FLAG583 ? A583 : B583;
const int NEG583 = -A583;
const int? MAYBE583 = ();
const int DEF583 = MAYBE583 ?: 0;
const string TEMPLATE583 = string `${A583}-${S583}`;
const int SHIFTED583 = A583 << 2;
const int BITS583 = SHIFTED583 | (B583 & 7) ^ 1;

function run583() returns int {
    string s = string `${F583}${D583}${S583}${LIST583.length()}${MAP583.length()}${TEMPLATE583}${NESTED583.length()}`;
    return s.length() + PICK583 + NEG583 + DEF583 + BITS583;
}

const int A584 = 3;
const int B584 = A584 * 7 + 2;
const int C584 = (B584 - A584) % 5;
const float F584 = <float>B584 / 2.0;
const decimal D584 = 1.5d * 3;
const string S584 = "prefix" + "x";
const boolean FLAG584 = B584 > 10;
const int[] LIST584 = [A584, B584, C584];
const map<int> MAP584 = {a: A584, b: B584};
const map<map<int>> NESTED584 = {x: MAP584, y: {c: C584}};
const int PICK584 = FLAG584 ? A584 : B584;
const int NEG584 = -A584;
const int? MAYBE584 = ();
const int DEF584 = MAYBE584 ?: 0;
const string TEMPLATE584 = string `${A584}-${S584}`;
const int SHIFTED584 = A584 << 2;
const int BITS584 = SHIFTED584 | (B584 & 7) ^ 1;

function run584() returns int {
    string s = string `${F584}${D584}${S584}${LIST584.length()}${MAP584.length()}${TEMPLATE584}${NESTED584.length()}`;
    return s.length() + PICK584 + NEG584 + DEF584 + BITS584;
}

const int A585 = 3;
const int B585 = A585 * 7 + 2;
const int C585 = (B585 - A585) % 5;
const float F585 = <float>B585 / 2.0;
const decimal D585 = 1.5d * 3;
const string S585 = "prefix" + "x";
const boolean FLAG585 = B585 > 10;
const int[] LIST585 = [A585, B585, C585];
const map<int> MAP585 = {a: A585, b: B585};
const map<map<int>> NESTED585 = {x: MAP585, y: {c: C585}};
const int PICK585 = FLAG585 ? A585 : B585;
const int NEG585 = -A585;
const int? MAYBE585 = ();
const int DEF585 = MAYBE585 ?: 0;
const string TEMPLATE585 = string `${A585}-${S585}`;
const int SHIFTED585 = A585 << 2;
const int BITS585 = SHIFTED585 | (B585 & 7) ^ 1;

function run585() returns int {
    string s = string `${F585}${D585}${S585}${LIST585.length()}${MAP585.length()}${TEMPLATE585}${NESTED585.length()}`;
    return s.length() + PICK585 + NEG585 + DEF585 + BITS585;
}

const int A586 = 3;
const int B586 = A586 * 7 + 2;
const int C586 = (B586 - A586) % 5;
const float F586 = <float>B586 / 2.0;
const decimal D586 = 1.5d * 3;
const string S586 = "prefix" + "x";
const boolean FLAG586 = B586 > 10;
const int[] LIST586 = [A586, B586, C586];
const map<int> MAP586 = {a: A586, b: B586};
const map<map<int>> NESTED586 = {x: MAP586, y: {c: C586}};
const int PICK586 = FLAG586 ? A586 : B586;
const int NEG586 = -A586;
const int? MAYBE586 = ();
const int DEF586 = MAYBE586 ?: 0;
const string TEMPLATE586 = string `${A586}-${S586}`;
const int SHIFTED586 = A586 << 2;
const int BITS586 = SHIFTED586 | (B586 & 7) ^ 1;

function run586() returns int {
    string s = string `${F586}${D586}${S586}${LIST586.length()}${MAP586.length()}${TEMPLATE586}${NESTED586.length()}`;
    return s.length() + PICK586 + NEG586 + DEF586 + BITS586;
}

const int A587 = 3;
const int B587 = A587 * 7 + 2;
const int C587 = (B587 - A587) % 5;
const float F587 = <float>B587 / 2.0;
const decimal D587 = 1.5d * 3;
const string S587 = "prefix" + "x";
const boolean FLAG587 = B587 > 10;
const int[] LIST587 = [A587, B587, C587];
const map<int> MAP587 = {a: A587, b: B587};
const map<map<int>> NESTED587 = {x: MAP587, y: {c: C587}};
const int PICK587 = FLAG587 ? A587 : B587;
const int NEG587 = -A587;
const int? MAYBE587 = ();
const int DEF587 = MAYBE587 ?: 0;
const string TEMPLATE587 = string `${A587}-${S587}`;
const int SHIFTED587 = A587 << 2;
const int BITS587 = SHIFTED587 | (B587 & 7) ^ 1;

function run587() returns int {
    string s = string `${F587}${D587}${S587}${LIST587.length()}${MAP587.length()}${TEMPLATE587}${NESTED587.length()}`;
    return s.length() + PICK587 + NEG587 + DEF587 + BITS587;
}

const int A588 = 3;
const int B588 = A588 * 7 + 2;
const int C588 = (B588 - A588) % 5;
const float F588 = <float>B588 / 2.0;
const decimal D588 = 1.5d * 3;
const string S588 = "prefix" + "x";
const boolean FLAG588 = B588 > 10;
const int[] LIST588 = [A588, B588, C588];
const map<int> MAP588 = {a: A588, b: B588};
const map<map<int>> NESTED588 = {x: MAP588, y: {c: C588}};
const int PICK588 = FLAG588 ? A588 : B588;
const int NEG588 = -A588;
const int? MAYBE588 = ();
const int DEF588 = MAYBE588 ?: 0;
const string TEMPLATE588 = string `${A588}-${S588}`;
const int SHIFTED588 = A588 << 2;
const int BITS588 = SHIFTED588 | (B588 & 7) ^ 1;

function run588() returns int {
    string s = string `${F588}${D588}${S588}${LIST588.length()}${MAP588.length()}${TEMPLATE588}${NESTED588.length()}`;
    return s.length() + PICK588 + NEG588 + DEF588 + BITS588;
}

const int A589 = 3;
const int B589 = A589 * 7 + 2;
const int C589 = (B589 - A589) % 5;
const float F589 = <float>B589 / 2.0;
const decimal D589 = 1.5d * 3;
const string S589 = "prefix" + "x";
const boolean FLAG589 = B589 > 10;
const int[] LIST589 = [A589, B589, C589];
const map<int> MAP589 = {a: A589, b: B589};
const map<map<int>> NESTED589 = {x: MAP589, y: {c: C589}};
const int PICK589 = FLAG589 ? A589 : B589;
const int NEG589 = -A589;
const int? MAYBE589 = ();
const int DEF589 = MAYBE589 ?: 0;
const string TEMPLATE589 = string `${A589}-${S589}`;
const int SHIFTED589 = A589 << 2;
const int BITS589 = SHIFTED589 | (B589 & 7) ^ 1;

function run589() returns int {
    string s = string `${F589}${D589}${S589}${LIST589.length()}${MAP589.length()}${TEMPLATE589}${NESTED589.length()}`;
    return s.length() + PICK589 + NEG589 + DEF589 + BITS589;
}

const int A590 = 3;
const int B590 = A590 * 7 + 2;
const int C590 = (B590 - A590) % 5;
const float F590 = <float>B590 / 2.0;
const decimal D590 = 1.5d * 3;
const string S590 = "prefix" + "x";
const boolean FLAG590 = B590 > 10;
const int[] LIST590 = [A590, B590, C590];
const map<int> MAP590 = {a: A590, b: B590};
const map<map<int>> NESTED590 = {x: MAP590, y: {c: C590}};
const int PICK590 = FLAG590 ? A590 : B590;
const int NEG590 = -A590;
const int? MAYBE590 = ();
const int DEF590 = MAYBE590 ?: 0;
const string TEMPLATE590 = string `${A590}-${S590}`;
const int SHIFTED590 = A590 << 2;
const int BITS590 = SHIFTED590 | (B590 & 7) ^ 1;

function run590() returns int {
    string s = string `${F590}${D590}${S590}${LIST590.length()}${MAP590.length()}${TEMPLATE590}${NESTED590.length()}`;
    return s.length() + PICK590 + NEG590 + DEF590 + BITS590;
}

const int A591 = 3;
const int B591 = A591 * 7 + 2;
const int C591 = (B591 - A591) % 5;
const float F591 = <float>B591 / 2.0;
const decimal D591 = 1.5d * 3;
const string S591 = "prefix" + "x";
const boolean FLAG591 = B591 > 10;
const int[] LIST591 = [A591, B591, C591];
const map<int> MAP591 = {a: A591, b: B591};
const map<map<int>> NESTED591 = {x: MAP591, y: {c: C591}};
const int PICK591 = FLAG591 ? A591 : B591;
const int NEG591 = -A591;
const int? MAYBE591 = ();
const int DEF591 = MAYBE591 ?: 0;
const string TEMPLATE591 = string `${A591}-${S591}`;
const int SHIFTED591 = A591 << 2;
const int BITS591 = SHIFTED591 | (B591 & 7) ^ 1;

function run591() returns int {
    string s = string `${F591}${D591}${S591}${LIST591.length()}${MAP591.length()}${TEMPLATE591}${NESTED591.length()}`;
    return s.length() + PICK591 + NEG591 + DEF591 + BITS591;
}

const int A592 = 3;
const int B592 = A592 * 7 + 2;
const int C592 = (B592 - A592) % 5;
const float F592 = <float>B592 / 2.0;
const decimal D592 = 1.5d * 3;
const string S592 = "prefix" + "x";
const boolean FLAG592 = B592 > 10;
const int[] LIST592 = [A592, B592, C592];
const map<int> MAP592 = {a: A592, b: B592};
const map<map<int>> NESTED592 = {x: MAP592, y: {c: C592}};
const int PICK592 = FLAG592 ? A592 : B592;
const int NEG592 = -A592;
const int? MAYBE592 = ();
const int DEF592 = MAYBE592 ?: 0;
const string TEMPLATE592 = string `${A592}-${S592}`;
const int SHIFTED592 = A592 << 2;
const int BITS592 = SHIFTED592 | (B592 & 7) ^ 1;

function run592() returns int {
    string s = string `${F592}${D592}${S592}${LIST592.length()}${MAP592.length()}${TEMPLATE592}${NESTED592.length()}`;
    return s.length() + PICK592 + NEG592 + DEF592 + BITS592;
}

const int A593 = 3;
const int B593 = A593 * 7 + 2;
const int C593 = (B593 - A593) % 5;
const float F593 = <float>B593 / 2.0;
const decimal D593 = 1.5d * 3;
const string S593 = "prefix" + "x";
const boolean FLAG593 = B593 > 10;
const int[] LIST593 = [A593, B593, C593];
const map<int> MAP593 = {a: A593, b: B593};
const map<map<int>> NESTED593 = {x: MAP593, y: {c: C593}};
const int PICK593 = FLAG593 ? A593 : B593;
const int NEG593 = -A593;
const int? MAYBE593 = ();
const int DEF593 = MAYBE593 ?: 0;
const string TEMPLATE593 = string `${A593}-${S593}`;
const int SHIFTED593 = A593 << 2;
const int BITS593 = SHIFTED593 | (B593 & 7) ^ 1;

function run593() returns int {
    string s = string `${F593}${D593}${S593}${LIST593.length()}${MAP593.length()}${TEMPLATE593}${NESTED593.length()}`;
    return s.length() + PICK593 + NEG593 + DEF593 + BITS593;
}

const int A594 = 3;
const int B594 = A594 * 7 + 2;
const int C594 = (B594 - A594) % 5;
const float F594 = <float>B594 / 2.0;
const decimal D594 = 1.5d * 3;
const string S594 = "prefix" + "x";
const boolean FLAG594 = B594 > 10;
const int[] LIST594 = [A594, B594, C594];
const map<int> MAP594 = {a: A594, b: B594};
const map<map<int>> NESTED594 = {x: MAP594, y: {c: C594}};
const int PICK594 = FLAG594 ? A594 : B594;
const int NEG594 = -A594;
const int? MAYBE594 = ();
const int DEF594 = MAYBE594 ?: 0;
const string TEMPLATE594 = string `${A594}-${S594}`;
const int SHIFTED594 = A594 << 2;
const int BITS594 = SHIFTED594 | (B594 & 7) ^ 1;

function run594() returns int {
    string s = string `${F594}${D594}${S594}${LIST594.length()}${MAP594.length()}${TEMPLATE594}${NESTED594.length()}`;
    return s.length() + PICK594 + NEG594 + DEF594 + BITS594;
}

const int A595 = 3;
const int B595 = A595 * 7 + 2;
const int C595 = (B595 - A595) % 5;
const float F595 = <float>B595 / 2.0;
const decimal D595 = 1.5d * 3;
const string S595 = "prefix" + "x";
const boolean FLAG595 = B595 > 10;
const int[] LIST595 = [A595, B595, C595];
const map<int> MAP595 = {a: A595, b: B595};
const map<map<int>> NESTED595 = {x: MAP595, y: {c: C595}};
const int PICK595 = FLAG595 ? A595 : B595;
const int NEG595 = -A595;
const int? MAYBE595 = ();
const int DEF595 = MAYBE595 ?: 0;
const string TEMPLATE595 = string `${A595}-${S595}`;
const int SHIFTED595 = A595 << 2;
const int BITS595 = SHIFTED595 | (B595 & 7) ^ 1;

function run595() returns int {
    string s = string `${F595}${D595}${S595}${LIST595.length()}${MAP595.length()}${TEMPLATE595}${NESTED595.length()}`;
    return s.length() + PICK595 + NEG595 + DEF595 + BITS595;
}

const int A596 = 3;
const int B596 = A596 * 7 + 2;
const int C596 = (B596 - A596) % 5;
const float F596 = <float>B596 / 2.0;
const decimal D596 = 1.5d * 3;
const string S596 = "prefix" + "x";
const boolean FLAG596 = B596 > 10;
const int[] LIST596 = [A596, B596, C596];
const map<int> MAP596 = {a: A596, b: B596};
const map<map<int>> NESTED596 = {x: MAP596, y: {c: C596}};
const int PICK596 = FLAG596 ? A596 : B596;
const int NEG596 = -A596;
const int? MAYBE596 = ();
const int DEF596 = MAYBE596 ?: 0;
const string TEMPLATE596 = string `${A596}-${S596}`;
const int SHIFTED596 = A596 << 2;
const int BITS596 = SHIFTED596 | (B596 & 7) ^ 1;

function run596() returns int {
    string s = string `${F596}${D596}${S596}${LIST596.length()}${MAP596.length()}${TEMPLATE596}${NESTED596.length()}`;
    return s.length() + PICK596 + NEG596 + DEF596 + BITS596;
}

const int A597 = 3;
const int B597 = A597 * 7 + 2;
const int C597 = (B597 - A597) % 5;
const float F597 = <float>B597 / 2.0;
const decimal D597 = 1.5d * 3;
const string S597 = "prefix" + "x";
const boolean FLAG597 = B597 > 10;
const int[] LIST597 = [A597, B597, C597];
const map<int> MAP597 = {a: A597, b: B597};
const map<map<int>> NESTED597 = {x: MAP597, y: {c: C597}};
const int PICK597 = FLAG597 ? A597 : B597;
const int NEG597 = -A597;
const int? MAYBE597 = ();
const int DEF597 = MAYBE597 ?: 0;
const string TEMPLATE597 = string `${A597}-${S597}`;
const int SHIFTED597 = A597 << 2;
const int BITS597 = SHIFTED597 | (B597 & 7) ^ 1;

function run597() returns int {
    string s = string `${F597}${D597}${S597}${LIST597.length()}${MAP597.length()}${TEMPLATE597}${NESTED597.length()}`;
    return s.length() + PICK597 + NEG597 + DEF597 + BITS597;
}

const int A598 = 3;
const int B598 = A598 * 7 + 2;
const int C598 = (B598 - A598) % 5;
const float F598 = <float>B598 / 2.0;
const decimal D598 = 1.5d * 3;
const string S598 = "prefix" + "x";
const boolean FLAG598 = B598 > 10;
const int[] LIST598 = [A598, B598, C598];
const map<int> MAP598 = {a: A598, b: B598};
const map<map<int>> NESTED598 = {x: MAP598, y: {c: C598}};
const int PICK598 = FLAG598 ? A598 : B598;
const int NEG598 = -A598;
const int? MAYBE598 = ();
const int DEF598 = MAYBE598 ?: 0;
const string TEMPLATE598 = string `${A598}-${S598}`;
const int SHIFTED598 = A598 << 2;
const int BITS598 = SHIFTED598 | (B598 & 7) ^ 1;

function run598() returns int {
    string s = string `${F598}${D598}${S598}${LIST598.length()}${MAP598.length()}${TEMPLATE598}${NESTED598.length()}`;
    return s.length() + PICK598 + NEG598 + DEF598 + BITS598;
}

const int A599 = 3;
const int B599 = A599 * 7 + 2;
const int C599 = (B599 - A599) % 5;
const float F599 = <float>B599 / 2.0;
const decimal D599 = 1.5d * 3;
const string S599 = "prefix" + "x";
const boolean FLAG599 = B599 > 10;
const int[] LIST599 = [A599, B599, C599];
const map<int> MAP599 = {a: A599, b: B599};
const map<map<int>> NESTED599 = {x: MAP599, y: {c: C599}};
const int PICK599 = FLAG599 ? A599 : B599;
const int NEG599 = -A599;
const int? MAYBE599 = ();
const int DEF599 = MAYBE599 ?: 0;
const string TEMPLATE599 = string `${A599}-${S599}`;
const int SHIFTED599 = A599 << 2;
const int BITS599 = SHIFTED599 | (B599 & 7) ^ 1;

function run599() returns int {
    string s = string `${F599}${D599}${S599}${LIST599.length()}${MAP599.length()}${TEMPLATE599}${NESTED599.length()}`;
    return s.length() + PICK599 + NEG599 + DEF599 + BITS599;
}

const int A600 = 3;
const int B600 = A600 * 7 + 2;
const int C600 = (B600 - A600) % 5;
const float F600 = <float>B600 / 2.0;
const decimal D600 = 1.5d * 3;
const string S600 = "prefix" + "x";
const boolean FLAG600 = B600 > 10;
const int[] LIST600 = [A600, B600, C600];
const map<int> MAP600 = {a: A600, b: B600};
const map<map<int>> NESTED600 = {x: MAP600, y: {c: C600}};
const int PICK600 = FLAG600 ? A600 : B600;
const int NEG600 = -A600;
const int? MAYBE600 = ();
const int DEF600 = MAYBE600 ?: 0;
const string TEMPLATE600 = string `${A600}-${S600}`;
const int SHIFTED600 = A600 << 2;
const int BITS600 = SHIFTED600 | (B600 & 7) ^ 1;

function run600() returns int {
    string s = string `${F600}${D600}${S600}${LIST600.length()}${MAP600.length()}${TEMPLATE600}${NESTED600.length()}`;
    return s.length() + PICK600 + NEG600 + DEF600 + BITS600;
}

const int A601 = 3;
const int B601 = A601 * 7 + 2;
const int C601 = (B601 - A601) % 5;
const float F601 = <float>B601 / 2.0;
const decimal D601 = 1.5d * 3;
const string S601 = "prefix" + "x";
const boolean FLAG601 = B601 > 10;
const int[] LIST601 = [A601, B601, C601];
const map<int> MAP601 = {a: A601, b: B601};
const map<map<int>> NESTED601 = {x: MAP601, y: {c: C601}};
const int PICK601 = FLAG601 ? A601 : B601;
const int NEG601 = -A601;
const int? MAYBE601 = ();
const int DEF601 = MAYBE601 ?: 0;
const string TEMPLATE601 = string `${A601}-${S601}`;
const int SHIFTED601 = A601 << 2;
const int BITS601 = SHIFTED601 | (B601 & 7) ^ 1;

function run601() returns int {
    string s = string `${F601}${D601}${S601}${LIST601.length()}${MAP601.length()}${TEMPLATE601}${NESTED601.length()}`;
    return s.length() + PICK601 + NEG601 + DEF601 + BITS601;
}

const int A602 = 3;
const int B602 = A602 * 7 + 2;
const int C602 = (B602 - A602) % 5;
const float F602 = <float>B602 / 2.0;
const decimal D602 = 1.5d * 3;
const string S602 = "prefix" + "x";
const boolean FLAG602 = B602 > 10;
const int[] LIST602 = [A602, B602, C602];
const map<int> MAP602 = {a: A602, b: B602};
const map<map<int>> NESTED602 = {x: MAP602, y: {c: C602}};
const int PICK602 = FLAG602 ? A602 : B602;
const int NEG602 = -A602;
const int? MAYBE602 = ();
const int DEF602 = MAYBE602 ?: 0;
const string TEMPLATE602 = string `${A602}-${S602}`;
const int SHIFTED602 = A602 << 2;
const int BITS602 = SHIFTED602 | (B602 & 7) ^ 1;

function run602() returns int {
    string s = string `${F602}${D602}${S602}${LIST602.length()}${MAP602.length()}${TEMPLATE602}${NESTED602.length()}`;
    return s.length() + PICK602 + NEG602 + DEF602 + BITS602;
}

const int A603 = 3;
const int B603 = A603 * 7 + 2;
const int C603 = (B603 - A603) % 5;
const float F603 = <float>B603 / 2.0;
const decimal D603 = 1.5d * 3;
const string S603 = "prefix" + "x";
const boolean FLAG603 = B603 > 10;
const int[] LIST603 = [A603, B603, C603];
const map<int> MAP603 = {a: A603, b: B603};
const map<map<int>> NESTED603 = {x: MAP603, y: {c: C603}};
const int PICK603 = FLAG603 ? A603 : B603;
const int NEG603 = -A603;
const int? MAYBE603 = ();
const int DEF603 = MAYBE603 ?: 0;
const string TEMPLATE603 = string `${A603}-${S603}`;
const int SHIFTED603 = A603 << 2;
const int BITS603 = SHIFTED603 | (B603 & 7) ^ 1;

function run603() returns int {
    string s = string `${F603}${D603}${S603}${LIST603.length()}${MAP603.length()}${TEMPLATE603}${NESTED603.length()}`;
    return s.length() + PICK603 + NEG603 + DEF603 + BITS603;
}

const int A604 = 3;
const int B604 = A604 * 7 + 2;
const int C604 = (B604 - A604) % 5;
const float F604 = <float>B604 / 2.0;
const decimal D604 = 1.5d * 3;
const string S604 = "prefix" + "x";
const boolean FLAG604 = B604 > 10;
const int[] LIST604 = [A604, B604, C604];
const map<int> MAP604 = {a: A604, b: B604};
const map<map<int>> NESTED604 = {x: MAP604, y: {c: C604}};
const int PICK604 = FLAG604 ? A604 : B604;
const int NEG604 = -A604;
const int? MAYBE604 = ();
const int DEF604 = MAYBE604 ?: 0;
const string TEMPLATE604 = string `${A604}-${S604}`;
const int SHIFTED604 = A604 << 2;
const int BITS604 = SHIFTED604 | (B604 & 7) ^ 1;

function run604() returns int {
    string s = string `${F604}${D604}${S604}${LIST604.length()}${MAP604.length()}${TEMPLATE604}${NESTED604.length()}`;
    return s.length() + PICK604 + NEG604 + DEF604 + BITS604;
}

const int A605 = 3;
const int B605 = A605 * 7 + 2;
const int C605 = (B605 - A605) % 5;
const float F605 = <float>B605 / 2.0;
const decimal D605 = 1.5d * 3;
const string S605 = "prefix" + "x";
const boolean FLAG605 = B605 > 10;
const int[] LIST605 = [A605, B605, C605];
const map<int> MAP605 = {a: A605, b: B605};
const map<map<int>> NESTED605 = {x: MAP605, y: {c: C605}};
const int PICK605 = FLAG605 ? A605 : B605;
const int NEG605 = -A605;
const int? MAYBE605 = ();
const int DEF605 = MAYBE605 ?: 0;
const string TEMPLATE605 = string `${A605}-${S605}`;
const int SHIFTED605 = A605 << 2;
const int BITS605 = SHIFTED605 | (B605 & 7) ^ 1;

function run605() returns int {
    string s = string `${F605}${D605}${S605}${LIST605.length()}${MAP605.length()}${TEMPLATE605}${NESTED605.length()}`;
    return s.length() + PICK605 + NEG605 + DEF605 + BITS605;
}

const int A606 = 3;
const int B606 = A606 * 7 + 2;
const int C606 = (B606 - A606) % 5;
const float F606 = <float>B606 / 2.0;
const decimal D606 = 1.5d * 3;
const string S606 = "prefix" + "x";
const boolean FLAG606 = B606 > 10;
const int[] LIST606 = [A606, B606, C606];
const map<int> MAP606 = {a: A606, b: B606};
const map<map<int>> NESTED606 = {x: MAP606, y: {c: C606}};
const int PICK606 = FLAG606 ? A606 : B606;
const int NEG606 = -A606;
const int? MAYBE606 = ();
const int DEF606 = MAYBE606 ?: 0;
const string TEMPLATE606 = string `${A606}-${S606}`;
const int SHIFTED606 = A606 << 2;
const int BITS606 = SHIFTED606 | (B606 & 7) ^ 1;

function run606() returns int {
    string s = string `${F606}${D606}${S606}${LIST606.length()}${MAP606.length()}${TEMPLATE606}${NESTED606.length()}`;
    return s.length() + PICK606 + NEG606 + DEF606 + BITS606;
}

const int A607 = 3;
const int B607 = A607 * 7 + 2;
const int C607 = (B607 - A607) % 5;
const float F607 = <float>B607 / 2.0;
const decimal D607 = 1.5d * 3;
const string S607 = "prefix" + "x";
const boolean FLAG607 = B607 > 10;
const int[] LIST607 = [A607, B607, C607];
const map<int> MAP607 = {a: A607, b: B607};
const map<map<int>> NESTED607 = {x: MAP607, y: {c: C607}};
const int PICK607 = FLAG607 ? A607 : B607;
const int NEG607 = -A607;
const int? MAYBE607 = ();
const int DEF607 = MAYBE607 ?: 0;
const string TEMPLATE607 = string `${A607}-${S607}`;
const int SHIFTED607 = A607 << 2;
const int BITS607 = SHIFTED607 | (B607 & 7) ^ 1;

function run607() returns int {
    string s = string `${F607}${D607}${S607}${LIST607.length()}${MAP607.length()}${TEMPLATE607}${NESTED607.length()}`;
    return s.length() + PICK607 + NEG607 + DEF607 + BITS607;
}

const int A608 = 3;
const int B608 = A608 * 7 + 2;
const int C608 = (B608 - A608) % 5;
const float F608 = <float>B608 / 2.0;
const decimal D608 = 1.5d * 3;
const string S608 = "prefix" + "x";
const boolean FLAG608 = B608 > 10;
const int[] LIST608 = [A608, B608, C608];
const map<int> MAP608 = {a: A608, b: B608};
const map<map<int>> NESTED608 = {x: MAP608, y: {c: C608}};
const int PICK608 = FLAG608 ? A608 : B608;
const int NEG608 = -A608;
const int? MAYBE608 = ();
const int DEF608 = MAYBE608 ?: 0;
const string TEMPLATE608 = string `${A608}-${S608}`;
const int SHIFTED608 = A608 << 2;
const int BITS608 = SHIFTED608 | (B608 & 7) ^ 1;

function run608() returns int {
    string s = string `${F608}${D608}${S608}${LIST608.length()}${MAP608.length()}${TEMPLATE608}${NESTED608.length()}`;
    return s.length() + PICK608 + NEG608 + DEF608 + BITS608;
}

const int A609 = 3;
const int B609 = A609 * 7 + 2;
const int C609 = (B609 - A609) % 5;
const float F609 = <float>B609 / 2.0;
const decimal D609 = 1.5d * 3;
const string S609 = "prefix" + "x";
const boolean FLAG609 = B609 > 10;
const int[] LIST609 = [A609, B609, C609];
const map<int> MAP609 = {a: A609, b: B609};
const map<map<int>> NESTED609 = {x: MAP609, y: {c: C609}};
const int PICK609 = FLAG609 ? A609 : B609;
const int NEG609 = -A609;
const int? MAYBE609 = ();
const int DEF609 = MAYBE609 ?: 0;
const string TEMPLATE609 = string `${A609}-${S609}`;
const int SHIFTED609 = A609 << 2;
const int BITS609 = SHIFTED609 | (B609 & 7) ^ 1;

function run609() returns int {
    string s = string `${F609}${D609}${S609}${LIST609.length()}${MAP609.length()}${TEMPLATE609}${NESTED609.length()}`;
    return s.length() + PICK609 + NEG609 + DEF609 + BITS609;
}

const int A610 = 3;
const int B610 = A610 * 7 + 2;
const int C610 = (B610 - A610) % 5;
const float F610 = <float>B610 / 2.0;
const decimal D610 = 1.5d * 3;
const string S610 = "prefix" + "x";
const boolean FLAG610 = B610 > 10;
const int[] LIST610 = [A610, B610, C610];
const map<int> MAP610 = {a: A610, b: B610};
const map<map<int>> NESTED610 = {x: MAP610, y: {c: C610}};
const int PICK610 = FLAG610 ? A610 : B610;
const int NEG610 = -A610;
const int? MAYBE610 = ();
const int DEF610 = MAYBE610 ?: 0;
const string TEMPLATE610 = string `${A610}-${S610}`;
const int SHIFTED610 = A610 << 2;
const int BITS610 = SHIFTED610 | (B610 & 7) ^ 1;

function run610() returns int {
    string s = string `${F610}${D610}${S610}${LIST610.length()}${MAP610.length()}${TEMPLATE610}${NESTED610.length()}`;
    return s.length() + PICK610 + NEG610 + DEF610 + BITS610;
}

const int A611 = 3;
const int B611 = A611 * 7 + 2;
const int C611 = (B611 - A611) % 5;
const float F611 = <float>B611 / 2.0;
const decimal D611 = 1.5d * 3;
const string S611 = "prefix" + "x";
const boolean FLAG611 = B611 > 10;
const int[] LIST611 = [A611, B611, C611];
const map<int> MAP611 = {a: A611, b: B611};
const map<map<int>> NESTED611 = {x: MAP611, y: {c: C611}};
const int PICK611 = FLAG611 ? A611 : B611;
const int NEG611 = -A611;
const int? MAYBE611 = ();
const int DEF611 = MAYBE611 ?: 0;
const string TEMPLATE611 = string `${A611}-${S611}`;
const int SHIFTED611 = A611 << 2;
const int BITS611 = SHIFTED611 | (B611 & 7) ^ 1;

function run611() returns int {
    string s = string `${F611}${D611}${S611}${LIST611.length()}${MAP611.length()}${TEMPLATE611}${NESTED611.length()}`;
    return s.length() + PICK611 + NEG611 + DEF611 + BITS611;
}

const int A612 = 3;
const int B612 = A612 * 7 + 2;
const int C612 = (B612 - A612) % 5;
const float F612 = <float>B612 / 2.0;
const decimal D612 = 1.5d * 3;
const string S612 = "prefix" + "x";
const boolean FLAG612 = B612 > 10;
const int[] LIST612 = [A612, B612, C612];
const map<int> MAP612 = {a: A612, b: B612};
const map<map<int>> NESTED612 = {x: MAP612, y: {c: C612}};
const int PICK612 = FLAG612 ? A612 : B612;
const int NEG612 = -A612;
const int? MAYBE612 = ();
const int DEF612 = MAYBE612 ?: 0;
const string TEMPLATE612 = string `${A612}-${S612}`;
const int SHIFTED612 = A612 << 2;
const int BITS612 = SHIFTED612 | (B612 & 7) ^ 1;

function run612() returns int {
    string s = string `${F612}${D612}${S612}${LIST612.length()}${MAP612.length()}${TEMPLATE612}${NESTED612.length()}`;
    return s.length() + PICK612 + NEG612 + DEF612 + BITS612;
}

const int A613 = 3;
const int B613 = A613 * 7 + 2;
const int C613 = (B613 - A613) % 5;
const float F613 = <float>B613 / 2.0;
const decimal D613 = 1.5d * 3;
const string S613 = "prefix" + "x";
const boolean FLAG613 = B613 > 10;
const int[] LIST613 = [A613, B613, C613];
const map<int> MAP613 = {a: A613, b: B613};
const map<map<int>> NESTED613 = {x: MAP613, y: {c: C613}};
const int PICK613 = FLAG613 ? A613 : B613;
const int NEG613 = -A613;
const int? MAYBE613 = ();
const int DEF613 = MAYBE613 ?: 0;
const string TEMPLATE613 = string `${A613}-${S613}`;
const int SHIFTED613 = A613 << 2;
const int BITS613 = SHIFTED613 | (B613 & 7) ^ 1;

function run613() returns int {
    string s = string `${F613}${D613}${S613}${LIST613.length()}${MAP613.length()}${TEMPLATE613}${NESTED613.length()}`;
    return s.length() + PICK613 + NEG613 + DEF613 + BITS613;
}

const int A614 = 3;
const int B614 = A614 * 7 + 2;
const int C614 = (B614 - A614) % 5;
const float F614 = <float>B614 / 2.0;
const decimal D614 = 1.5d * 3;
const string S614 = "prefix" + "x";
const boolean FLAG614 = B614 > 10;
const int[] LIST614 = [A614, B614, C614];
const map<int> MAP614 = {a: A614, b: B614};
const map<map<int>> NESTED614 = {x: MAP614, y: {c: C614}};
const int PICK614 = FLAG614 ? A614 : B614;
const int NEG614 = -A614;
const int? MAYBE614 = ();
const int DEF614 = MAYBE614 ?: 0;
const string TEMPLATE614 = string `${A614}-${S614}`;
const int SHIFTED614 = A614 << 2;
const int BITS614 = SHIFTED614 | (B614 & 7) ^ 1;

function run614() returns int {
    string s = string `${F614}${D614}${S614}${LIST614.length()}${MAP614.length()}${TEMPLATE614}${NESTED614.length()}`;
    return s.length() + PICK614 + NEG614 + DEF614 + BITS614;
}

const int A615 = 3;
const int B615 = A615 * 7 + 2;
const int C615 = (B615 - A615) % 5;
const float F615 = <float>B615 / 2.0;
const decimal D615 = 1.5d * 3;
const string S615 = "prefix" + "x";
const boolean FLAG615 = B615 > 10;
const int[] LIST615 = [A615, B615, C615];
const map<int> MAP615 = {a: A615, b: B615};
const map<map<int>> NESTED615 = {x: MAP615, y: {c: C615}};
const int PICK615 = FLAG615 ? A615 : B615;
const int NEG615 = -A615;
const int? MAYBE615 = ();
const int DEF615 = MAYBE615 ?: 0;
const string TEMPLATE615 = string `${A615}-${S615}`;
const int SHIFTED615 = A615 << 2;
const int BITS615 = SHIFTED615 | (B615 & 7) ^ 1;

function run615() returns int {
    string s = string `${F615}${D615}${S615}${LIST615.length()}${MAP615.length()}${TEMPLATE615}${NESTED615.length()}`;
    return s.length() + PICK615 + NEG615 + DEF615 + BITS615;
}

const int A616 = 3;
const int B616 = A616 * 7 + 2;
const int C616 = (B616 - A616) % 5;
const float F616 = <float>B616 / 2.0;
const decimal D616 = 1.5d * 3;
const string S616 = "prefix" + "x";
const boolean FLAG616 = B616 > 10;
const int[] LIST616 = [A616, B616, C616];
const map<int> MAP616 = {a: A616, b: B616};
const map<map<int>> NESTED616 = {x: MAP616, y: {c: C616}};
const int PICK616 = FLAG616 ? A616 : B616;
const int NEG616 = -A616;
const int? MAYBE616 = ();
const int DEF616 = MAYBE616 ?: 0;
const string TEMPLATE616 = string `${A616}-${S616}`;
const int SHIFTED616 = A616 << 2;
const int BITS616 = SHIFTED616 | (B616 & 7) ^ 1;

function run616() returns int {
    string s = string `${F616}${D616}${S616}${LIST616.length()}${MAP616.length()}${TEMPLATE616}${NESTED616.length()}`;
    return s.length() + PICK616 + NEG616 + DEF616 + BITS616;
}

const int A617 = 3;
const int B617 = A617 * 7 + 2;
const int C617 = (B617 - A617) % 5;
const float F617 = <float>B617 / 2.0;
const decimal D617 = 1.5d * 3;
const string S617 = "prefix" + "x";
const boolean FLAG617 = B617 > 10;
const int[] LIST617 = [A617, B617, C617];
const map<int> MAP617 = {a: A617, b: B617};
const map<map<int>> NESTED617 = {x: MAP617, y: {c: C617}};
const int PICK617 = FLAG617 ? A617 : B617;
const int NEG617 = -A617;
const int? MAYBE617 = ();
const int DEF617 = MAYBE617 ?: 0;
const string TEMPLATE617 = string `${A617}-${S617}`;
const int SHIFTED617 = A617 << 2;
const int BITS617 = SHIFTED617 | (B617 & 7) ^ 1;

function run617() returns int {
    string s = string `${F617}${D617}${S617}${LIST617.length()}${MAP617.length()}${TEMPLATE617}${NESTED617.length()}`;
    return s.length() + PICK617 + NEG617 + DEF617 + BITS617;
}

const int A618 = 3;
const int B618 = A618 * 7 + 2;
const int C618 = (B618 - A618) % 5;
const float F618 = <float>B618 / 2.0;
const decimal D618 = 1.5d * 3;
const string S618 = "prefix" + "x";
const boolean FLAG618 = B618 > 10;
const int[] LIST618 = [A618, B618, C618];
const map<int> MAP618 = {a: A618, b: B618};
const map<map<int>> NESTED618 = {x: MAP618, y: {c: C618}};
const int PICK618 = FLAG618 ? A618 : B618;
const int NEG618 = -A618;
const int? MAYBE618 = ();
const int DEF618 = MAYBE618 ?: 0;
const string TEMPLATE618 = string `${A618}-${S618}`;
const int SHIFTED618 = A618 << 2;
const int BITS618 = SHIFTED618 | (B618 & 7) ^ 1;

function run618() returns int {
    string s = string `${F618}${D618}${S618}${LIST618.length()}${MAP618.length()}${TEMPLATE618}${NESTED618.length()}`;
    return s.length() + PICK618 + NEG618 + DEF618 + BITS618;
}

const int A619 = 3;
const int B619 = A619 * 7 + 2;
const int C619 = (B619 - A619) % 5;
const float F619 = <float>B619 / 2.0;
const decimal D619 = 1.5d * 3;
const string S619 = "prefix" + "x";
const boolean FLAG619 = B619 > 10;
const int[] LIST619 = [A619, B619, C619];
const map<int> MAP619 = {a: A619, b: B619};
const map<map<int>> NESTED619 = {x: MAP619, y: {c: C619}};
const int PICK619 = FLAG619 ? A619 : B619;
const int NEG619 = -A619;
const int? MAYBE619 = ();
const int DEF619 = MAYBE619 ?: 0;
const string TEMPLATE619 = string `${A619}-${S619}`;
const int SHIFTED619 = A619 << 2;
const int BITS619 = SHIFTED619 | (B619 & 7) ^ 1;

function run619() returns int {
    string s = string `${F619}${D619}${S619}${LIST619.length()}${MAP619.length()}${TEMPLATE619}${NESTED619.length()}`;
    return s.length() + PICK619 + NEG619 + DEF619 + BITS619;
}

const int A620 = 3;
const int B620 = A620 * 7 + 2;
const int C620 = (B620 - A620) % 5;
const float F620 = <float>B620 / 2.0;
const decimal D620 = 1.5d * 3;
const string S620 = "prefix" + "x";
const boolean FLAG620 = B620 > 10;
const int[] LIST620 = [A620, B620, C620];
const map<int> MAP620 = {a: A620, b: B620};
const map<map<int>> NESTED620 = {x: MAP620, y: {c: C620}};
const int PICK620 = FLAG620 ? A620 : B620;
const int NEG620 = -A620;
const int? MAYBE620 = ();
const int DEF620 = MAYBE620 ?: 0;
const string TEMPLATE620 = string `${A620}-${S620}`;
const int SHIFTED620 = A620 << 2;
const int BITS620 = SHIFTED620 | (B620 & 7) ^ 1;

function run620() returns int {
    string s = string `${F620}${D620}${S620}${LIST620.length()}${MAP620.length()}${TEMPLATE620}${NESTED620.length()}`;
    return s.length() + PICK620 + NEG620 + DEF620 + BITS620;
}

const int A621 = 3;
const int B621 = A621 * 7 + 2;
const int C621 = (B621 - A621) % 5;
const float F621 = <float>B621 / 2.0;
const decimal D621 = 1.5d * 3;
const string S621 = "prefix" + "x";
const boolean FLAG621 = B621 > 10;
const int[] LIST621 = [A621, B621, C621];
const map<int> MAP621 = {a: A621, b: B621};
const map<map<int>> NESTED621 = {x: MAP621, y: {c: C621}};
const int PICK621 = FLAG621 ? A621 : B621;
const int NEG621 = -A621;
const int? MAYBE621 = ();
const int DEF621 = MAYBE621 ?: 0;
const string TEMPLATE621 = string `${A621}-${S621}`;
const int SHIFTED621 = A621 << 2;
const int BITS621 = SHIFTED621 | (B621 & 7) ^ 1;

function run621() returns int {
    string s = string `${F621}${D621}${S621}${LIST621.length()}${MAP621.length()}${TEMPLATE621}${NESTED621.length()}`;
    return s.length() + PICK621 + NEG621 + DEF621 + BITS621;
}

const int A622 = 3;
const int B622 = A622 * 7 + 2;
const int C622 = (B622 - A622) % 5;
const float F622 = <float>B622 / 2.0;
const decimal D622 = 1.5d * 3;
const string S622 = "prefix" + "x";
const boolean FLAG622 = B622 > 10;
const int[] LIST622 = [A622, B622, C622];
const map<int> MAP622 = {a: A622, b: B622};
const map<map<int>> NESTED622 = {x: MAP622, y: {c: C622}};
const int PICK622 = FLAG622 ? A622 : B622;
const int NEG622 = -A622;
const int? MAYBE622 = ();
const int DEF622 = MAYBE622 ?: 0;
const string TEMPLATE622 = string `${A622}-${S622}`;
const int SHIFTED622 = A622 << 2;
const int BITS622 = SHIFTED622 | (B622 & 7) ^ 1;

function run622() returns int {
    string s = string `${F622}${D622}${S622}${LIST622.length()}${MAP622.length()}${TEMPLATE622}${NESTED622.length()}`;
    return s.length() + PICK622 + NEG622 + DEF622 + BITS622;
}

const int A623 = 3;
const int B623 = A623 * 7 + 2;
const int C623 = (B623 - A623) % 5;
const float F623 = <float>B623 / 2.0;
const decimal D623 = 1.5d * 3;
const string S623 = "prefix" + "x";
const boolean FLAG623 = B623 > 10;
const int[] LIST623 = [A623, B623, C623];
const map<int> MAP623 = {a: A623, b: B623};
const map<map<int>> NESTED623 = {x: MAP623, y: {c: C623}};
const int PICK623 = FLAG623 ? A623 : B623;
const int NEG623 = -A623;
const int? MAYBE623 = ();
const int DEF623 = MAYBE623 ?: 0;
const string TEMPLATE623 = string `${A623}-${S623}`;
const int SHIFTED623 = A623 << 2;
const int BITS623 = SHIFTED623 | (B623 & 7) ^ 1;

function run623() returns int {
    string s = string `${F623}${D623}${S623}${LIST623.length()}${MAP623.length()}${TEMPLATE623}${NESTED623.length()}`;
    return s.length() + PICK623 + NEG623 + DEF623 + BITS623;
}

const int A624 = 3;
const int B624 = A624 * 7 + 2;
const int C624 = (B624 - A624) % 5;
const float F624 = <float>B624 / 2.0;
const decimal D624 = 1.5d * 3;
const string S624 = "prefix" + "x";
const boolean FLAG624 = B624 > 10;
const int[] LIST624 = [A624, B624, C624];
const map<int> MAP624 = {a: A624, b: B624};
const map<map<int>> NESTED624 = {x: MAP624, y: {c: C624}};
const int PICK624 = FLAG624 ? A624 : B624;
const int NEG624 = -A624;
const int? MAYBE624 = ();
const int DEF624 = MAYBE624 ?: 0;
const string TEMPLATE624 = string `${A624}-${S624}`;
const int SHIFTED624 = A624 << 2;
const int BITS624 = SHIFTED624 | (B624 & 7) ^ 1;

function run624() returns int {
    string s = string `${F624}${D624}${S624}${LIST624.length()}${MAP624.length()}${TEMPLATE624}${NESTED624.length()}`;
    return s.length() + PICK624 + NEG624 + DEF624 + BITS624;
}

const int A625 = 3;
const int B625 = A625 * 7 + 2;
const int C625 = (B625 - A625) % 5;
const float F625 = <float>B625 / 2.0;
const decimal D625 = 1.5d * 3;
const string S625 = "prefix" + "x";
const boolean FLAG625 = B625 > 10;
const int[] LIST625 = [A625, B625, C625];
const map<int> MAP625 = {a: A625, b: B625};
const map<map<int>> NESTED625 = {x: MAP625, y: {c: C625}};
const int PICK625 = FLAG625 ? A625 : B625;
const int NEG625 = -A625;
const int? MAYBE625 = ();
const int DEF625 = MAYBE625 ?: 0;
const string TEMPLATE625 = string `${A625}-${S625}`;
const int SHIFTED625 = A625 << 2;
const int BITS625 = SHIFTED625 | (B625 & 7) ^ 1;

function run625() returns int {
    string s = string `${F625}${D625}${S625}${LIST625.length()}${MAP625.length()}${TEMPLATE625}${NESTED625.length()}`;
    return s.length() + PICK625 + NEG625 + DEF625 + BITS625;
}

const int A626 = 3;
const int B626 = A626 * 7 + 2;
const int C626 = (B626 - A626) % 5;
const float F626 = <float>B626 / 2.0;
const decimal D626 = 1.5d * 3;
const string S626 = "prefix" + "x";
const boolean FLAG626 = B626 > 10;
const int[] LIST626 = [A626, B626, C626];
const map<int> MAP626 = {a: A626, b: B626};
const map<map<int>> NESTED626 = {x: MAP626, y: {c: C626}};
const int PICK626 = FLAG626 ? A626 : B626;
const int NEG626 = -A626;
const int? MAYBE626 = ();
const int DEF626 = MAYBE626 ?: 0;
const string TEMPLATE626 = string `${A626}-${S626}`;
const int SHIFTED626 = A626 << 2;
const int BITS626 = SHIFTED626 | (B626 & 7) ^ 1;

function run626() returns int {
    string s = string `${F626}${D626}${S626}${LIST626.length()}${MAP626.length()}${TEMPLATE626}${NESTED626.length()}`;
    return s.length() + PICK626 + NEG626 + DEF626 + BITS626;
}

const int A627 = 3;
const int B627 = A627 * 7 + 2;
const int C627 = (B627 - A627) % 5;
const float F627 = <float>B627 / 2.0;
const decimal D627 = 1.5d * 3;
const string S627 = "prefix" + "x";
const boolean FLAG627 = B627 > 10;
const int[] LIST627 = [A627, B627, C627];
const map<int> MAP627 = {a: A627, b: B627};
const map<map<int>> NESTED627 = {x: MAP627, y: {c: C627}};
const int PICK627 = FLAG627 ? A627 : B627;
const int NEG627 = -A627;
const int? MAYBE627 = ();
const int DEF627 = MAYBE627 ?: 0;
const string TEMPLATE627 = string `${A627}-${S627}`;
const int SHIFTED627 = A627 << 2;
const int BITS627 = SHIFTED627 | (B627 & 7) ^ 1;

function run627() returns int {
    string s = string `${F627}${D627}${S627}${LIST627.length()}${MAP627.length()}${TEMPLATE627}${NESTED627.length()}`;
    return s.length() + PICK627 + NEG627 + DEF627 + BITS627;
}

const int A628 = 3;
const int B628 = A628 * 7 + 2;
const int C628 = (B628 - A628) % 5;
const float F628 = <float>B628 / 2.0;
const decimal D628 = 1.5d * 3;
const string S628 = "prefix" + "x";
const boolean FLAG628 = B628 > 10;
const int[] LIST628 = [A628, B628, C628];
const map<int> MAP628 = {a: A628, b: B628};
const map<map<int>> NESTED628 = {x: MAP628, y: {c: C628}};
const int PICK628 = FLAG628 ? A628 : B628;
const int NEG628 = -A628;
const int? MAYBE628 = ();
const int DEF628 = MAYBE628 ?: 0;
const string TEMPLATE628 = string `${A628}-${S628}`;
const int SHIFTED628 = A628 << 2;
const int BITS628 = SHIFTED628 | (B628 & 7) ^ 1;

function run628() returns int {
    string s = string `${F628}${D628}${S628}${LIST628.length()}${MAP628.length()}${TEMPLATE628}${NESTED628.length()}`;
    return s.length() + PICK628 + NEG628 + DEF628 + BITS628;
}

const int A629 = 3;
const int B629 = A629 * 7 + 2;
const int C629 = (B629 - A629) % 5;
const float F629 = <float>B629 / 2.0;
const decimal D629 = 1.5d * 3;
const string S629 = "prefix" + "x";
const boolean FLAG629 = B629 > 10;
const int[] LIST629 = [A629, B629, C629];
const map<int> MAP629 = {a: A629, b: B629};
const map<map<int>> NESTED629 = {x: MAP629, y: {c: C629}};
const int PICK629 = FLAG629 ? A629 : B629;
const int NEG629 = -A629;
const int? MAYBE629 = ();
const int DEF629 = MAYBE629 ?: 0;
const string TEMPLATE629 = string `${A629}-${S629}`;
const int SHIFTED629 = A629 << 2;
const int BITS629 = SHIFTED629 | (B629 & 7) ^ 1;

function run629() returns int {
    string s = string `${F629}${D629}${S629}${LIST629.length()}${MAP629.length()}${TEMPLATE629}${NESTED629.length()}`;
    return s.length() + PICK629 + NEG629 + DEF629 + BITS629;
}

const int A630 = 3;
const int B630 = A630 * 7 + 2;
const int C630 = (B630 - A630) % 5;
const float F630 = <float>B630 / 2.0;
const decimal D630 = 1.5d * 3;
const string S630 = "prefix" + "x";
const boolean FLAG630 = B630 > 10;
const int[] LIST630 = [A630, B630, C630];
const map<int> MAP630 = {a: A630, b: B630};
const map<map<int>> NESTED630 = {x: MAP630, y: {c: C630}};
const int PICK630 = FLAG630 ? A630 : B630;
const int NEG630 = -A630;
const int? MAYBE630 = ();
const int DEF630 = MAYBE630 ?: 0;
const string TEMPLATE630 = string `${A630}-${S630}`;
const int SHIFTED630 = A630 << 2;
const int BITS630 = SHIFTED630 | (B630 & 7) ^ 1;

function run630() returns int {
    string s = string `${F630}${D630}${S630}${LIST630.length()}${MAP630.length()}${TEMPLATE630}${NESTED630.length()}`;
    return s.length() + PICK630 + NEG630 + DEF630 + BITS630;
}

const int A631 = 3;
const int B631 = A631 * 7 + 2;
const int C631 = (B631 - A631) % 5;
const float F631 = <float>B631 / 2.0;
const decimal D631 = 1.5d * 3;
const string S631 = "prefix" + "x";
const boolean FLAG631 = B631 > 10;
const int[] LIST631 = [A631, B631, C631];
const map<int> MAP631 = {a: A631, b: B631};
const map<map<int>> NESTED631 = {x: MAP631, y: {c: C631}};
const int PICK631 = FLAG631 ? A631 : B631;
const int NEG631 = -A631;
const int? MAYBE631 = ();
const int DEF631 = MAYBE631 ?: 0;
const string TEMPLATE631 = string `${A631}-${S631}`;
const int SHIFTED631 = A631 << 2;
const int BITS631 = SHIFTED631 | (B631 & 7) ^ 1;

function run631() returns int {
    string s = string `${F631}${D631}${S631}${LIST631.length()}${MAP631.length()}${TEMPLATE631}${NESTED631.length()}`;
    return s.length() + PICK631 + NEG631 + DEF631 + BITS631;
}

const int A632 = 3;
const int B632 = A632 * 7 + 2;
const int C632 = (B632 - A632) % 5;
const float F632 = <float>B632 / 2.0;
const decimal D632 = 1.5d * 3;
const string S632 = "prefix" + "x";
const boolean FLAG632 = B632 > 10;
const int[] LIST632 = [A632, B632, C632];
const map<int> MAP632 = {a: A632, b: B632};
const map<map<int>> NESTED632 = {x: MAP632, y: {c: C632}};
const int PICK632 = FLAG632 ? A632 : B632;
const int NEG632 = -A632;
const int? MAYBE632 = ();
const int DEF632 = MAYBE632 ?: 0;
const string TEMPLATE632 = string `${A632}-${S632}`;
const int SHIFTED632 = A632 << 2;
const int BITS632 = SHIFTED632 | (B632 & 7) ^ 1;

function run632() returns int {
    string s = string `${F632}${D632}${S632}${LIST632.length()}${MAP632.length()}${TEMPLATE632}${NESTED632.length()}`;
    return s.length() + PICK632 + NEG632 + DEF632 + BITS632;
}

const int A633 = 3;
const int B633 = A633 * 7 + 2;
const int C633 = (B633 - A633) % 5;
const float F633 = <float>B633 / 2.0;
const decimal D633 = 1.5d * 3;
const string S633 = "prefix" + "x";
const boolean FLAG633 = B633 > 10;
const int[] LIST633 = [A633, B633, C633];
const map<int> MAP633 = {a: A633, b: B633};
const map<map<int>> NESTED633 = {x: MAP633, y: {c: C633}};
const int PICK633 = FLAG633 ? A633 : B633;
const int NEG633 = -A633;
const int? MAYBE633 = ();
const int DEF633 = MAYBE633 ?: 0;
const string TEMPLATE633 = string `${A633}-${S633}`;
const int SHIFTED633 = A633 << 2;
const int BITS633 = SHIFTED633 | (B633 & 7) ^ 1;

function run633() returns int {
    string s = string `${F633}${D633}${S633}${LIST633.length()}${MAP633.length()}${TEMPLATE633}${NESTED633.length()}`;
    return s.length() + PICK633 + NEG633 + DEF633 + BITS633;
}

const int A634 = 3;
const int B634 = A634 * 7 + 2;
const int C634 = (B634 - A634) % 5;
const float F634 = <float>B634 / 2.0;
const decimal D634 = 1.5d * 3;
const string S634 = "prefix" + "x";
const boolean FLAG634 = B634 > 10;
const int[] LIST634 = [A634, B634, C634];
const map<int> MAP634 = {a: A634, b: B634};
const map<map<int>> NESTED634 = {x: MAP634, y: {c: C634}};
const int PICK634 = FLAG634 ? A634 : B634;
const int NEG634 = -A634;
const int? MAYBE634 = ();
const int DEF634 = MAYBE634 ?: 0;
const string TEMPLATE634 = string `${A634}-${S634}`;
const int SHIFTED634 = A634 << 2;
const int BITS634 = SHIFTED634 | (B634 & 7) ^ 1;

function run634() returns int {
    string s = string `${F634}${D634}${S634}${LIST634.length()}${MAP634.length()}${TEMPLATE634}${NESTED634.length()}`;
    return s.length() + PICK634 + NEG634 + DEF634 + BITS634;
}

const int A635 = 3;
const int B635 = A635 * 7 + 2;
const int C635 = (B635 - A635) % 5;
const float F635 = <float>B635 / 2.0;
const decimal D635 = 1.5d * 3;
const string S635 = "prefix" + "x";
const boolean FLAG635 = B635 > 10;
const int[] LIST635 = [A635, B635, C635];
const map<int> MAP635 = {a: A635, b: B635};
const map<map<int>> NESTED635 = {x: MAP635, y: {c: C635}};
const int PICK635 = FLAG635 ? A635 : B635;
const int NEG635 = -A635;
const int? MAYBE635 = ();
const int DEF635 = MAYBE635 ?: 0;
const string TEMPLATE635 = string `${A635}-${S635}`;
const int SHIFTED635 = A635 << 2;
const int BITS635 = SHIFTED635 | (B635 & 7) ^ 1;

function run635() returns int {
    string s = string `${F635}${D635}${S635}${LIST635.length()}${MAP635.length()}${TEMPLATE635}${NESTED635.length()}`;
    return s.length() + PICK635 + NEG635 + DEF635 + BITS635;
}

const int A636 = 3;
const int B636 = A636 * 7 + 2;
const int C636 = (B636 - A636) % 5;
const float F636 = <float>B636 / 2.0;
const decimal D636 = 1.5d * 3;
const string S636 = "prefix" + "x";
const boolean FLAG636 = B636 > 10;
const int[] LIST636 = [A636, B636, C636];
const map<int> MAP636 = {a: A636, b: B636};
const map<map<int>> NESTED636 = {x: MAP636, y: {c: C636}};
const int PICK636 = FLAG636 ? A636 : B636;
const int NEG636 = -A636;
const int? MAYBE636 = ();
const int DEF636 = MAYBE636 ?: 0;
const string TEMPLATE636 = string `${A636}-${S636}`;
const int SHIFTED636 = A636 << 2;
const int BITS636 = SHIFTED636 | (B636 & 7) ^ 1;

function run636() returns int {
    string s = string `${F636}${D636}${S636}${LIST636.length()}${MAP636.length()}${TEMPLATE636}${NESTED636.length()}`;
    return s.length() + PICK636 + NEG636 + DEF636 + BITS636;
}

const int A637 = 3;
const int B637 = A637 * 7 + 2;
const int C637 = (B637 - A637) % 5;
const float F637 = <float>B637 / 2.0;
const decimal D637 = 1.5d * 3;
const string S637 = "prefix" + "x";
const boolean FLAG637 = B637 > 10;
const int[] LIST637 = [A637, B637, C637];
const map<int> MAP637 = {a: A637, b: B637};
const map<map<int>> NESTED637 = {x: MAP637, y: {c: C637}};
const int PICK637 = FLAG637 ? A637 : B637;
const int NEG637 = -A637;
const int? MAYBE637 = ();
const int DEF637 = MAYBE637 ?: 0;
const string TEMPLATE637 = string `${A637}-${S637}`;
const int SHIFTED637 = A637 << 2;
const int BITS637 = SHIFTED637 | (B637 & 7) ^ 1;

function run637() returns int {
    string s = string `${F637}${D637}${S637}${LIST637.length()}${MAP637.length()}${TEMPLATE637}${NESTED637.length()}`;
    return s.length() + PICK637 + NEG637 + DEF637 + BITS637;
}

const int A638 = 3;
const int B638 = A638 * 7 + 2;
const int C638 = (B638 - A638) % 5;
const float F638 = <float>B638 / 2.0;
const decimal D638 = 1.5d * 3;
const string S638 = "prefix" + "x";
const boolean FLAG638 = B638 > 10;
const int[] LIST638 = [A638, B638, C638];
const map<int> MAP638 = {a: A638, b: B638};
const map<map<int>> NESTED638 = {x: MAP638, y: {c: C638}};
const int PICK638 = FLAG638 ? A638 : B638;
const int NEG638 = -A638;
const int? MAYBE638 = ();
const int DEF638 = MAYBE638 ?: 0;
const string TEMPLATE638 = string `${A638}-${S638}`;
const int SHIFTED638 = A638 << 2;
const int BITS638 = SHIFTED638 | (B638 & 7) ^ 1;

function run638() returns int {
    string s = string `${F638}${D638}${S638}${LIST638.length()}${MAP638.length()}${TEMPLATE638}${NESTED638.length()}`;
    return s.length() + PICK638 + NEG638 + DEF638 + BITS638;
}

const int A639 = 3;
const int B639 = A639 * 7 + 2;
const int C639 = (B639 - A639) % 5;
const float F639 = <float>B639 / 2.0;
const decimal D639 = 1.5d * 3;
const string S639 = "prefix" + "x";
const boolean FLAG639 = B639 > 10;
const int[] LIST639 = [A639, B639, C639];
const map<int> MAP639 = {a: A639, b: B639};
const map<map<int>> NESTED639 = {x: MAP639, y: {c: C639}};
const int PICK639 = FLAG639 ? A639 : B639;
const int NEG639 = -A639;
const int? MAYBE639 = ();
const int DEF639 = MAYBE639 ?: 0;
const string TEMPLATE639 = string `${A639}-${S639}`;
const int SHIFTED639 = A639 << 2;
const int BITS639 = SHIFTED639 | (B639 & 7) ^ 1;

function run639() returns int {
    string s = string `${F639}${D639}${S639}${LIST639.length()}${MAP639.length()}${TEMPLATE639}${NESTED639.length()}`;
    return s.length() + PICK639 + NEG639 + DEF639 + BITS639;
}

const int A640 = 3;
const int B640 = A640 * 7 + 2;
const int C640 = (B640 - A640) % 5;
const float F640 = <float>B640 / 2.0;
const decimal D640 = 1.5d * 3;
const string S640 = "prefix" + "x";
const boolean FLAG640 = B640 > 10;
const int[] LIST640 = [A640, B640, C640];
const map<int> MAP640 = {a: A640, b: B640};
const map<map<int>> NESTED640 = {x: MAP640, y: {c: C640}};
const int PICK640 = FLAG640 ? A640 : B640;
const int NEG640 = -A640;
const int? MAYBE640 = ();
const int DEF640 = MAYBE640 ?: 0;
const string TEMPLATE640 = string `${A640}-${S640}`;
const int SHIFTED640 = A640 << 2;
const int BITS640 = SHIFTED640 | (B640 & 7) ^ 1;

function run640() returns int {
    string s = string `${F640}${D640}${S640}${LIST640.length()}${MAP640.length()}${TEMPLATE640}${NESTED640.length()}`;
    return s.length() + PICK640 + NEG640 + DEF640 + BITS640;
}

const int A641 = 3;
const int B641 = A641 * 7 + 2;
const int C641 = (B641 - A641) % 5;
const float F641 = <float>B641 / 2.0;
const decimal D641 = 1.5d * 3;
const string S641 = "prefix" + "x";
const boolean FLAG641 = B641 > 10;
const int[] LIST641 = [A641, B641, C641];
const map<int> MAP641 = {a: A641, b: B641};
const map<map<int>> NESTED641 = {x: MAP641, y: {c: C641}};
const int PICK641 = FLAG641 ? A641 : B641;
const int NEG641 = -A641;
const int? MAYBE641 = ();
const int DEF641 = MAYBE641 ?: 0;
const string TEMPLATE641 = string `${A641}-${S641}`;
const int SHIFTED641 = A641 << 2;
const int BITS641 = SHIFTED641 | (B641 & 7) ^ 1;

function run641() returns int {
    string s = string `${F641}${D641}${S641}${LIST641.length()}${MAP641.length()}${TEMPLATE641}${NESTED641.length()}`;
    return s.length() + PICK641 + NEG641 + DEF641 + BITS641;
}

const int A642 = 3;
const int B642 = A642 * 7 + 2;
const int C642 = (B642 - A642) % 5;
const float F642 = <float>B642 / 2.0;
const decimal D642 = 1.5d * 3;
const string S642 = "prefix" + "x";
const boolean FLAG642 = B642 > 10;
const int[] LIST642 = [A642, B642, C642];
const map<int> MAP642 = {a: A642, b: B642};
const map<map<int>> NESTED642 = {x: MAP642, y: {c: C642}};
const int PICK642 = FLAG642 ? A642 : B642;
const int NEG642 = -A642;
const int? MAYBE642 = ();
const int DEF642 = MAYBE642 ?: 0;
const string TEMPLATE642 = string `${A642}-${S642}`;
const int SHIFTED642 = A642 << 2;
const int BITS642 = SHIFTED642 | (B642 & 7) ^ 1;

function run642() returns int {
    string s = string `${F642}${D642}${S642}${LIST642.length()}${MAP642.length()}${TEMPLATE642}${NESTED642.length()}`;
    return s.length() + PICK642 + NEG642 + DEF642 + BITS642;
}

const int A643 = 3;
const int B643 = A643 * 7 + 2;
const int C643 = (B643 - A643) % 5;
const float F643 = <float>B643 / 2.0;
const decimal D643 = 1.5d * 3;
const string S643 = "prefix" + "x";
const boolean FLAG643 = B643 > 10;
const int[] LIST643 = [A643, B643, C643];
const map<int> MAP643 = {a: A643, b: B643};
const map<map<int>> NESTED643 = {x: MAP643, y: {c: C643}};
const int PICK643 = FLAG643 ? A643 : B643;
const int NEG643 = -A643;
const int? MAYBE643 = ();
const int DEF643 = MAYBE643 ?: 0;
const string TEMPLATE643 = string `${A643}-${S643}`;
const int SHIFTED643 = A643 << 2;
const int BITS643 = SHIFTED643 | (B643 & 7) ^ 1;

function run643() returns int {
    string s = string `${F643}${D643}${S643}${LIST643.length()}${MAP643.length()}${TEMPLATE643}${NESTED643.length()}`;
    return s.length() + PICK643 + NEG643 + DEF643 + BITS643;
}

const int A644 = 3;
const int B644 = A644 * 7 + 2;
const int C644 = (B644 - A644) % 5;
const float F644 = <float>B644 / 2.0;
const decimal D644 = 1.5d * 3;
const string S644 = "prefix" + "x";
const boolean FLAG644 = B644 > 10;
const int[] LIST644 = [A644, B644, C644];
const map<int> MAP644 = {a: A644, b: B644};
const map<map<int>> NESTED644 = {x: MAP644, y: {c: C644}};
const int PICK644 = FLAG644 ? A644 : B644;
const int NEG644 = -A644;
const int? MAYBE644 = ();
const int DEF644 = MAYBE644 ?: 0;
const string TEMPLATE644 = string `${A644}-${S644}`;
const int SHIFTED644 = A644 << 2;
const int BITS644 = SHIFTED644 | (B644 & 7) ^ 1;

function run644() returns int {
    string s = string `${F644}${D644}${S644}${LIST644.length()}${MAP644.length()}${TEMPLATE644}${NESTED644.length()}`;
    return s.length() + PICK644 + NEG644 + DEF644 + BITS644;
}

const int A645 = 3;
const int B645 = A645 * 7 + 2;
const int C645 = (B645 - A645) % 5;
const float F645 = <float>B645 / 2.0;
const decimal D645 = 1.5d * 3;
const string S645 = "prefix" + "x";
const boolean FLAG645 = B645 > 10;
const int[] LIST645 = [A645, B645, C645];
const map<int> MAP645 = {a: A645, b: B645};
const map<map<int>> NESTED645 = {x: MAP645, y: {c: C645}};
const int PICK645 = FLAG645 ? A645 : B645;
const int NEG645 = -A645;
const int? MAYBE645 = ();
const int DEF645 = MAYBE645 ?: 0;
const string TEMPLATE645 = string `${A645}-${S645}`;
const int SHIFTED645 = A645 << 2;
const int BITS645 = SHIFTED645 | (B645 & 7) ^ 1;

function run645() returns int {
    string s = string `${F645}${D645}${S645}${LIST645.length()}${MAP645.length()}${TEMPLATE645}${NESTED645.length()}`;
    return s.length() + PICK645 + NEG645 + DEF645 + BITS645;
}

const int A646 = 3;
const int B646 = A646 * 7 + 2;
const int C646 = (B646 - A646) % 5;
const float F646 = <float>B646 / 2.0;
const decimal D646 = 1.5d * 3;
const string S646 = "prefix" + "x";
const boolean FLAG646 = B646 > 10;
const int[] LIST646 = [A646, B646, C646];
const map<int> MAP646 = {a: A646, b: B646};
const map<map<int>> NESTED646 = {x: MAP646, y: {c: C646}};
const int PICK646 = FLAG646 ? A646 : B646;
const int NEG646 = -A646;
const int? MAYBE646 = ();
const int DEF646 = MAYBE646 ?: 0;
const string TEMPLATE646 = string `${A646}-${S646}`;
const int SHIFTED646 = A646 << 2;
const int BITS646 = SHIFTED646 | (B646 & 7) ^ 1;

function run646() returns int {
    string s = string `${F646}${D646}${S646}${LIST646.length()}${MAP646.length()}${TEMPLATE646}${NESTED646.length()}`;
    return s.length() + PICK646 + NEG646 + DEF646 + BITS646;
}

const int A647 = 3;
const int B647 = A647 * 7 + 2;
const int C647 = (B647 - A647) % 5;
const float F647 = <float>B647 / 2.0;
const decimal D647 = 1.5d * 3;
const string S647 = "prefix" + "x";
const boolean FLAG647 = B647 > 10;
const int[] LIST647 = [A647, B647, C647];
const map<int> MAP647 = {a: A647, b: B647};
const map<map<int>> NESTED647 = {x: MAP647, y: {c: C647}};
const int PICK647 = FLAG647 ? A647 : B647;
const int NEG647 = -A647;
const int? MAYBE647 = ();
const int DEF647 = MAYBE647 ?: 0;
const string TEMPLATE647 = string `${A647}-${S647}`;
const int SHIFTED647 = A647 << 2;
const int BITS647 = SHIFTED647 | (B647 & 7) ^ 1;

function run647() returns int {
    string s = string `${F647}${D647}${S647}${LIST647.length()}${MAP647.length()}${TEMPLATE647}${NESTED647.length()}`;
    return s.length() + PICK647 + NEG647 + DEF647 + BITS647;
}

const int A648 = 3;
const int B648 = A648 * 7 + 2;
const int C648 = (B648 - A648) % 5;
const float F648 = <float>B648 / 2.0;
const decimal D648 = 1.5d * 3;
const string S648 = "prefix" + "x";
const boolean FLAG648 = B648 > 10;
const int[] LIST648 = [A648, B648, C648];
const map<int> MAP648 = {a: A648, b: B648};
const map<map<int>> NESTED648 = {x: MAP648, y: {c: C648}};
const int PICK648 = FLAG648 ? A648 : B648;
const int NEG648 = -A648;
const int? MAYBE648 = ();
const int DEF648 = MAYBE648 ?: 0;
const string TEMPLATE648 = string `${A648}-${S648}`;
const int SHIFTED648 = A648 << 2;
const int BITS648 = SHIFTED648 | (B648 & 7) ^ 1;

function run648() returns int {
    string s = string `${F648}${D648}${S648}${LIST648.length()}${MAP648.length()}${TEMPLATE648}${NESTED648.length()}`;
    return s.length() + PICK648 + NEG648 + DEF648 + BITS648;
}

const int A649 = 3;
const int B649 = A649 * 7 + 2;
const int C649 = (B649 - A649) % 5;
const float F649 = <float>B649 / 2.0;
const decimal D649 = 1.5d * 3;
const string S649 = "prefix" + "x";
const boolean FLAG649 = B649 > 10;
const int[] LIST649 = [A649, B649, C649];
const map<int> MAP649 = {a: A649, b: B649};
const map<map<int>> NESTED649 = {x: MAP649, y: {c: C649}};
const int PICK649 = FLAG649 ? A649 : B649;
const int NEG649 = -A649;
const int? MAYBE649 = ();
const int DEF649 = MAYBE649 ?: 0;
const string TEMPLATE649 = string `${A649}-${S649}`;
const int SHIFTED649 = A649 << 2;
const int BITS649 = SHIFTED649 | (B649 & 7) ^ 1;

function run649() returns int {
    string s = string `${F649}${D649}${S649}${LIST649.length()}${MAP649.length()}${TEMPLATE649}${NESTED649.length()}`;
    return s.length() + PICK649 + NEG649 + DEF649 + BITS649;
}

const int A650 = 3;
const int B650 = A650 * 7 + 2;
const int C650 = (B650 - A650) % 5;
const float F650 = <float>B650 / 2.0;
const decimal D650 = 1.5d * 3;
const string S650 = "prefix" + "x";
const boolean FLAG650 = B650 > 10;
const int[] LIST650 = [A650, B650, C650];
const map<int> MAP650 = {a: A650, b: B650};
const map<map<int>> NESTED650 = {x: MAP650, y: {c: C650}};
const int PICK650 = FLAG650 ? A650 : B650;
const int NEG650 = -A650;
const int? MAYBE650 = ();
const int DEF650 = MAYBE650 ?: 0;
const string TEMPLATE650 = string `${A650}-${S650}`;
const int SHIFTED650 = A650 << 2;
const int BITS650 = SHIFTED650 | (B650 & 7) ^ 1;

function run650() returns int {
    string s = string `${F650}${D650}${S650}${LIST650.length()}${MAP650.length()}${TEMPLATE650}${NESTED650.length()}`;
    return s.length() + PICK650 + NEG650 + DEF650 + BITS650;
}

const int A651 = 3;
const int B651 = A651 * 7 + 2;
const int C651 = (B651 - A651) % 5;
const float F651 = <float>B651 / 2.0;
const decimal D651 = 1.5d * 3;
const string S651 = "prefix" + "x";
const boolean FLAG651 = B651 > 10;
const int[] LIST651 = [A651, B651, C651];
const map<int> MAP651 = {a: A651, b: B651};
const map<map<int>> NESTED651 = {x: MAP651, y: {c: C651}};
const int PICK651 = FLAG651 ? A651 : B651;
const int NEG651 = -A651;
const int? MAYBE651 = ();
const int DEF651 = MAYBE651 ?: 0;
const string TEMPLATE651 = string `${A651}-${S651}`;
const int SHIFTED651 = A651 << 2;
const int BITS651 = SHIFTED651 | (B651 & 7) ^ 1;

function run651() returns int {
    string s = string `${F651}${D651}${S651}${LIST651.length()}${MAP651.length()}${TEMPLATE651}${NESTED651.length()}`;
    return s.length() + PICK651 + NEG651 + DEF651 + BITS651;
}

const int A652 = 3;
const int B652 = A652 * 7 + 2;
const int C652 = (B652 - A652) % 5;
const float F652 = <float>B652 / 2.0;
const decimal D652 = 1.5d * 3;
const string S652 = "prefix" + "x";
const boolean FLAG652 = B652 > 10;
const int[] LIST652 = [A652, B652, C652];
const map<int> MAP652 = {a: A652, b: B652};
const map<map<int>> NESTED652 = {x: MAP652, y: {c: C652}};
const int PICK652 = FLAG652 ? A652 : B652;
const int NEG652 = -A652;
const int? MAYBE652 = ();
const int DEF652 = MAYBE652 ?: 0;
const string TEMPLATE652 = string `${A652}-${S652}`;
const int SHIFTED652 = A652 << 2;
const int BITS652 = SHIFTED652 | (B652 & 7) ^ 1;

function run652() returns int {
    string s = string `${F652}${D652}${S652}${LIST652.length()}${MAP652.length()}${TEMPLATE652}${NESTED652.length()}`;
    return s.length() + PICK652 + NEG652 + DEF652 + BITS652;
}

const int A653 = 3;
const int B653 = A653 * 7 + 2;
const int C653 = (B653 - A653) % 5;
const float F653 = <float>B653 / 2.0;
const decimal D653 = 1.5d * 3;
const string S653 = "prefix" + "x";
const boolean FLAG653 = B653 > 10;
const int[] LIST653 = [A653, B653, C653];
const map<int> MAP653 = {a: A653, b: B653};
const map<map<int>> NESTED653 = {x: MAP653, y: {c: C653}};
const int PICK653 = FLAG653 ? A653 : B653;
const int NEG653 = -A653;
const int? MAYBE653 = ();
const int DEF653 = MAYBE653 ?: 0;
const string TEMPLATE653 = string `${A653}-${S653}`;
const int SHIFTED653 = A653 << 2;
const int BITS653 = SHIFTED653 | (B653 & 7) ^ 1;

function run653() returns int {
    string s = string `${F653}${D653}${S653}${LIST653.length()}${MAP653.length()}${TEMPLATE653}${NESTED653.length()}`;
    return s.length() + PICK653 + NEG653 + DEF653 + BITS653;
}

const int A654 = 3;
const int B654 = A654 * 7 + 2;
const int C654 = (B654 - A654) % 5;
const float F654 = <float>B654 / 2.0;
const decimal D654 = 1.5d * 3;
const string S654 = "prefix" + "x";
const boolean FLAG654 = B654 > 10;
const int[] LIST654 = [A654, B654, C654];
const map<int> MAP654 = {a: A654, b: B654};
const map<map<int>> NESTED654 = {x: MAP654, y: {c: C654}};
const int PICK654 = FLAG654 ? A654 : B654;
const int NEG654 = -A654;
const int? MAYBE654 = ();
const int DEF654 = MAYBE654 ?: 0;
const string TEMPLATE654 = string `${A654}-${S654}`;
const int SHIFTED654 = A654 << 2;
const int BITS654 = SHIFTED654 | (B654 & 7) ^ 1;

function run654() returns int {
    string s = string `${F654}${D654}${S654}${LIST654.length()}${MAP654.length()}${TEMPLATE654}${NESTED654.length()}`;
    return s.length() + PICK654 + NEG654 + DEF654 + BITS654;
}

const int A655 = 3;
const int B655 = A655 * 7 + 2;
const int C655 = (B655 - A655) % 5;
const float F655 = <float>B655 / 2.0;
const decimal D655 = 1.5d * 3;
const string S655 = "prefix" + "x";
const boolean FLAG655 = B655 > 10;
const int[] LIST655 = [A655, B655, C655];
const map<int> MAP655 = {a: A655, b: B655};
const map<map<int>> NESTED655 = {x: MAP655, y: {c: C655}};
const int PICK655 = FLAG655 ? A655 : B655;
const int NEG655 = -A655;
const int? MAYBE655 = ();
const int DEF655 = MAYBE655 ?: 0;
const string TEMPLATE655 = string `${A655}-${S655}`;
const int SHIFTED655 = A655 << 2;
const int BITS655 = SHIFTED655 | (B655 & 7) ^ 1;

function run655() returns int {
    string s = string `${F655}${D655}${S655}${LIST655.length()}${MAP655.length()}${TEMPLATE655}${NESTED655.length()}`;
    return s.length() + PICK655 + NEG655 + DEF655 + BITS655;
}

const int A656 = 3;
const int B656 = A656 * 7 + 2;
const int C656 = (B656 - A656) % 5;
const float F656 = <float>B656 / 2.0;
const decimal D656 = 1.5d * 3;
const string S656 = "prefix" + "x";
const boolean FLAG656 = B656 > 10;
const int[] LIST656 = [A656, B656, C656];
const map<int> MAP656 = {a: A656, b: B656};
const map<map<int>> NESTED656 = {x: MAP656, y: {c: C656}};
const int PICK656 = FLAG656 ? A656 : B656;
const int NEG656 = -A656;
const int? MAYBE656 = ();
const int DEF656 = MAYBE656 ?: 0;
const string TEMPLATE656 = string `${A656}-${S656}`;
const int SHIFTED656 = A656 << 2;
const int BITS656 = SHIFTED656 | (B656 & 7) ^ 1;

function run656() returns int {
    string s = string `${F656}${D656}${S656}${LIST656.length()}${MAP656.length()}${TEMPLATE656}${NESTED656.length()}`;
    return s.length() + PICK656 + NEG656 + DEF656 + BITS656;
}

const int A657 = 3;
const int B657 = A657 * 7 + 2;
const int C657 = (B657 - A657) % 5;
const float F657 = <float>B657 / 2.0;
const decimal D657 = 1.5d * 3;
const string S657 = "prefix" + "x";
const boolean FLAG657 = B657 > 10;
const int[] LIST657 = [A657, B657, C657];
const map<int> MAP657 = {a: A657, b: B657};
const map<map<int>> NESTED657 = {x: MAP657, y: {c: C657}};
const int PICK657 = FLAG657 ? A657 : B657;
const int NEG657 = -A657;
const int? MAYBE657 = ();
const int DEF657 = MAYBE657 ?: 0;
const string TEMPLATE657 = string `${A657}-${S657}`;
const int SHIFTED657 = A657 << 2;
const int BITS657 = SHIFTED657 | (B657 & 7) ^ 1;

function run657() returns int {
    string s = string `${F657}${D657}${S657}${LIST657.length()}${MAP657.length()}${TEMPLATE657}${NESTED657.length()}`;
    return s.length() + PICK657 + NEG657 + DEF657 + BITS657;
}

const int A658 = 3;
const int B658 = A658 * 7 + 2;
const int C658 = (B658 - A658) % 5;
const float F658 = <float>B658 / 2.0;
const decimal D658 = 1.5d * 3;
const string S658 = "prefix" + "x";
const boolean FLAG658 = B658 > 10;
const int[] LIST658 = [A658, B658, C658];
const map<int> MAP658 = {a: A658, b: B658};
const map<map<int>> NESTED658 = {x: MAP658, y: {c: C658}};
const int PICK658 = FLAG658 ? A658 : B658;
const int NEG658 = -A658;
const int? MAYBE658 = ();
const int DEF658 = MAYBE658 ?: 0;
const string TEMPLATE658 = string `${A658}-${S658}`;
const int SHIFTED658 = A658 << 2;
const int BITS658 = SHIFTED658 | (B658 & 7) ^ 1;

function run658() returns int {
    string s = string `${F658}${D658}${S658}${LIST658.length()}${MAP658.length()}${TEMPLATE658}${NESTED658.length()}`;
    return s.length() + PICK658 + NEG658 + DEF658 + BITS658;
}

const int A659 = 3;
const int B659 = A659 * 7 + 2;
const int C659 = (B659 - A659) % 5;
const float F659 = <float>B659 / 2.0;
const decimal D659 = 1.5d * 3;
const string S659 = "prefix" + "x";
const boolean FLAG659 = B659 > 10;
const int[] LIST659 = [A659, B659, C659];
const map<int> MAP659 = {a: A659, b: B659};
const map<map<int>> NESTED659 = {x: MAP659, y: {c: C659}};
const int PICK659 = FLAG659 ? A659 : B659;
const int NEG659 = -A659;
const int? MAYBE659 = ();
const int DEF659 = MAYBE659 ?: 0;
const string TEMPLATE659 = string `${A659}-${S659}`;
const int SHIFTED659 = A659 << 2;
const int BITS659 = SHIFTED659 | (B659 & 7) ^ 1;

function run659() returns int {
    string s = string `${F659}${D659}${S659}${LIST659.length()}${MAP659.length()}${TEMPLATE659}${NESTED659.length()}`;
    return s.length() + PICK659 + NEG659 + DEF659 + BITS659;
}

const int A660 = 3;
const int B660 = A660 * 7 + 2;
const int C660 = (B660 - A660) % 5;
const float F660 = <float>B660 / 2.0;
const decimal D660 = 1.5d * 3;
const string S660 = "prefix" + "x";
const boolean FLAG660 = B660 > 10;
const int[] LIST660 = [A660, B660, C660];
const map<int> MAP660 = {a: A660, b: B660};
const map<map<int>> NESTED660 = {x: MAP660, y: {c: C660}};
const int PICK660 = FLAG660 ? A660 : B660;
const int NEG660 = -A660;
const int? MAYBE660 = ();
const int DEF660 = MAYBE660 ?: 0;
const string TEMPLATE660 = string `${A660}-${S660}`;
const int SHIFTED660 = A660 << 2;
const int BITS660 = SHIFTED660 | (B660 & 7) ^ 1;

function run660() returns int {
    string s = string `${F660}${D660}${S660}${LIST660.length()}${MAP660.length()}${TEMPLATE660}${NESTED660.length()}`;
    return s.length() + PICK660 + NEG660 + DEF660 + BITS660;
}

const int A661 = 3;
const int B661 = A661 * 7 + 2;
const int C661 = (B661 - A661) % 5;
const float F661 = <float>B661 / 2.0;
const decimal D661 = 1.5d * 3;
const string S661 = "prefix" + "x";
const boolean FLAG661 = B661 > 10;
const int[] LIST661 = [A661, B661, C661];
const map<int> MAP661 = {a: A661, b: B661};
const map<map<int>> NESTED661 = {x: MAP661, y: {c: C661}};
const int PICK661 = FLAG661 ? A661 : B661;
const int NEG661 = -A661;
const int? MAYBE661 = ();
const int DEF661 = MAYBE661 ?: 0;
const string TEMPLATE661 = string `${A661}-${S661}`;
const int SHIFTED661 = A661 << 2;
const int BITS661 = SHIFTED661 | (B661 & 7) ^ 1;

function run661() returns int {
    string s = string `${F661}${D661}${S661}${LIST661.length()}${MAP661.length()}${TEMPLATE661}${NESTED661.length()}`;
    return s.length() + PICK661 + NEG661 + DEF661 + BITS661;
}

const int A662 = 3;
const int B662 = A662 * 7 + 2;
const int C662 = (B662 - A662) % 5;
const float F662 = <float>B662 / 2.0;
const decimal D662 = 1.5d * 3;
const string S662 = "prefix" + "x";
const boolean FLAG662 = B662 > 10;
const int[] LIST662 = [A662, B662, C662];
const map<int> MAP662 = {a: A662, b: B662};
const map<map<int>> NESTED662 = {x: MAP662, y: {c: C662}};
const int PICK662 = FLAG662 ? A662 : B662;
const int NEG662 = -A662;
const int? MAYBE662 = ();
const int DEF662 = MAYBE662 ?: 0;
const string TEMPLATE662 = string `${A662}-${S662}`;
const int SHIFTED662 = A662 << 2;
const int BITS662 = SHIFTED662 | (B662 & 7) ^ 1;

function run662() returns int {
    string s = string `${F662}${D662}${S662}${LIST662.length()}${MAP662.length()}${TEMPLATE662}${NESTED662.length()}`;
    return s.length() + PICK662 + NEG662 + DEF662 + BITS662;
}

const int A663 = 3;
const int B663 = A663 * 7 + 2;
const int C663 = (B663 - A663) % 5;
const float F663 = <float>B663 / 2.0;
const decimal D663 = 1.5d * 3;
const string S663 = "prefix" + "x";
const boolean FLAG663 = B663 > 10;
const int[] LIST663 = [A663, B663, C663];
const map<int> MAP663 = {a: A663, b: B663};
const map<map<int>> NESTED663 = {x: MAP663, y: {c: C663}};
const int PICK663 = FLAG663 ? A663 : B663;
const int NEG663 = -A663;
const int? MAYBE663 = ();
const int DEF663 = MAYBE663 ?: 0;
const string TEMPLATE663 = string `${A663}-${S663}`;
const int SHIFTED663 = A663 << 2;
const int BITS663 = SHIFTED663 | (B663 & 7) ^ 1;

function run663() returns int {
    string s = string `${F663}${D663}${S663}${LIST663.length()}${MAP663.length()}${TEMPLATE663}${NESTED663.length()}`;
    return s.length() + PICK663 + NEG663 + DEF663 + BITS663;
}

const int A664 = 3;
const int B664 = A664 * 7 + 2;
const int C664 = (B664 - A664) % 5;
const float F664 = <float>B664 / 2.0;
const decimal D664 = 1.5d * 3;
const string S664 = "prefix" + "x";
const boolean FLAG664 = B664 > 10;
const int[] LIST664 = [A664, B664, C664];
const map<int> MAP664 = {a: A664, b: B664};
const map<map<int>> NESTED664 = {x: MAP664, y: {c: C664}};
const int PICK664 = FLAG664 ? A664 : B664;
const int NEG664 = -A664;
const int? MAYBE664 = ();
const int DEF664 = MAYBE664 ?: 0;
const string TEMPLATE664 = string `${A664}-${S664}`;
const int SHIFTED664 = A664 << 2;
const int BITS664 = SHIFTED664 | (B664 & 7) ^ 1;

function run664() returns int {
    string s = string `${F664}${D664}${S664}${LIST664.length()}${MAP664.length()}${TEMPLATE664}${NESTED664.length()}`;
    return s.length() + PICK664 + NEG664 + DEF664 + BITS664;
}

const int A665 = 3;
const int B665 = A665 * 7 + 2;
const int C665 = (B665 - A665) % 5;
const float F665 = <float>B665 / 2.0;
const decimal D665 = 1.5d * 3;
const string S665 = "prefix" + "x";
const boolean FLAG665 = B665 > 10;
const int[] LIST665 = [A665, B665, C665];
const map<int> MAP665 = {a: A665, b: B665};
const map<map<int>> NESTED665 = {x: MAP665, y: {c: C665}};
const int PICK665 = FLAG665 ? A665 : B665;
const int NEG665 = -A665;
const int? MAYBE665 = ();
const int DEF665 = MAYBE665 ?: 0;
const string TEMPLATE665 = string `${A665}-${S665}`;
const int SHIFTED665 = A665 << 2;
const int BITS665 = SHIFTED665 | (B665 & 7) ^ 1;

function run665() returns int {
    string s = string `${F665}${D665}${S665}${LIST665.length()}${MAP665.length()}${TEMPLATE665}${NESTED665.length()}`;
    return s.length() + PICK665 + NEG665 + DEF665 + BITS665;
}

const int A666 = 3;
const int B666 = A666 * 7 + 2;
const int C666 = (B666 - A666) % 5;
const float F666 = <float>B666 / 2.0;
const decimal D666 = 1.5d * 3;
const string S666 = "prefix" + "x";
const boolean FLAG666 = B666 > 10;
const int[] LIST666 = [A666, B666, C666];
const map<int> MAP666 = {a: A666, b: B666};
const map<map<int>> NESTED666 = {x: MAP666, y: {c: C666}};
const int PICK666 = FLAG666 ? A666 : B666;
const int NEG666 = -A666;
const int? MAYBE666 = ();
const int DEF666 = MAYBE666 ?: 0;
const string TEMPLATE666 = string `${A666}-${S666}`;
const int SHIFTED666 = A666 << 2;
const int BITS666 = SHIFTED666 | (B666 & 7) ^ 1;

function run666() returns int {
    string s = string `${F666}${D666}${S666}${LIST666.length()}${MAP666.length()}${TEMPLATE666}${NESTED666.length()}`;
    return s.length() + PICK666 + NEG666 + DEF666 + BITS666;
}

const int A667 = 3;
const int B667 = A667 * 7 + 2;
const int C667 = (B667 - A667) % 5;
const float F667 = <float>B667 / 2.0;
const decimal D667 = 1.5d * 3;
const string S667 = "prefix" + "x";
const boolean FLAG667 = B667 > 10;
const int[] LIST667 = [A667, B667, C667];
const map<int> MAP667 = {a: A667, b: B667};
const map<map<int>> NESTED667 = {x: MAP667, y: {c: C667}};
const int PICK667 = FLAG667 ? A667 : B667;
const int NEG667 = -A667;
const int? MAYBE667 = ();
const int DEF667 = MAYBE667 ?: 0;
const string TEMPLATE667 = string `${A667}-${S667}`;
const int SHIFTED667 = A667 << 2;
const int BITS667 = SHIFTED667 | (B667 & 7) ^ 1;

function run667() returns int {
    string s = string `${F667}${D667}${S667}${LIST667.length()}${MAP667.length()}${TEMPLATE667}${NESTED667.length()}`;
    return s.length() + PICK667 + NEG667 + DEF667 + BITS667;
}

const int A668 = 3;
const int B668 = A668 * 7 + 2;
const int C668 = (B668 - A668) % 5;
const float F668 = <float>B668 / 2.0;
const decimal D668 = 1.5d * 3;
const string S668 = "prefix" + "x";
const boolean FLAG668 = B668 > 10;
const int[] LIST668 = [A668, B668, C668];
const map<int> MAP668 = {a: A668, b: B668};
const map<map<int>> NESTED668 = {x: MAP668, y: {c: C668}};
const int PICK668 = FLAG668 ? A668 : B668;
const int NEG668 = -A668;
const int? MAYBE668 = ();
const int DEF668 = MAYBE668 ?: 0;
const string TEMPLATE668 = string `${A668}-${S668}`;
const int SHIFTED668 = A668 << 2;
const int BITS668 = SHIFTED668 | (B668 & 7) ^ 1;

function run668() returns int {
    string s = string `${F668}${D668}${S668}${LIST668.length()}${MAP668.length()}${TEMPLATE668}${NESTED668.length()}`;
    return s.length() + PICK668 + NEG668 + DEF668 + BITS668;
}

const int A669 = 3;
const int B669 = A669 * 7 + 2;
const int C669 = (B669 - A669) % 5;
const float F669 = <float>B669 / 2.0;
const decimal D669 = 1.5d * 3;
const string S669 = "prefix" + "x";
const boolean FLAG669 = B669 > 10;
const int[] LIST669 = [A669, B669, C669];
const map<int> MAP669 = {a: A669, b: B669};
const map<map<int>> NESTED669 = {x: MAP669, y: {c: C669}};
const int PICK669 = FLAG669 ? A669 : B669;
const int NEG669 = -A669;
const int? MAYBE669 = ();
const int DEF669 = MAYBE669 ?: 0;
const string TEMPLATE669 = string `${A669}-${S669}`;
const int SHIFTED669 = A669 << 2;
const int BITS669 = SHIFTED669 | (B669 & 7) ^ 1;

function run669() returns int {
    string s = string `${F669}${D669}${S669}${LIST669.length()}${MAP669.length()}${TEMPLATE669}${NESTED669.length()}`;
    return s.length() + PICK669 + NEG669 + DEF669 + BITS669;
}

const int A670 = 3;
const int B670 = A670 * 7 + 2;
const int C670 = (B670 - A670) % 5;
const float F670 = <float>B670 / 2.0;
const decimal D670 = 1.5d * 3;
const string S670 = "prefix" + "x";
const boolean FLAG670 = B670 > 10;
const int[] LIST670 = [A670, B670, C670];
const map<int> MAP670 = {a: A670, b: B670};
const map<map<int>> NESTED670 = {x: MAP670, y: {c: C670}};
const int PICK670 = FLAG670 ? A670 : B670;
const int NEG670 = -A670;
const int? MAYBE670 = ();
const int DEF670 = MAYBE670 ?: 0;
const string TEMPLATE670 = string `${A670}-${S670}`;
const int SHIFTED670 = A670 << 2;
const int BITS670 = SHIFTED670 | (B670 & 7) ^ 1;

function run670() returns int {
    string s = string `${F670}${D670}${S670}${LIST670.length()}${MAP670.length()}${TEMPLATE670}${NESTED670.length()}`;
    return s.length() + PICK670 + NEG670 + DEF670 + BITS670;
}

const int A671 = 3;
const int B671 = A671 * 7 + 2;
const int C671 = (B671 - A671) % 5;
const float F671 = <float>B671 / 2.0;
const decimal D671 = 1.5d * 3;
const string S671 = "prefix" + "x";
const boolean FLAG671 = B671 > 10;
const int[] LIST671 = [A671, B671, C671];
const map<int> MAP671 = {a: A671, b: B671};
const map<map<int>> NESTED671 = {x: MAP671, y: {c: C671}};
const int PICK671 = FLAG671 ? A671 : B671;
const int NEG671 = -A671;
const int? MAYBE671 = ();
const int DEF671 = MAYBE671 ?: 0;
const string TEMPLATE671 = string `${A671}-${S671}`;
const int SHIFTED671 = A671 << 2;
const int BITS671 = SHIFTED671 | (B671 & 7) ^ 1;

function run671() returns int {
    string s = string `${F671}${D671}${S671}${LIST671.length()}${MAP671.length()}${TEMPLATE671}${NESTED671.length()}`;
    return s.length() + PICK671 + NEG671 + DEF671 + BITS671;
}

const int A672 = 3;
const int B672 = A672 * 7 + 2;
const int C672 = (B672 - A672) % 5;
const float F672 = <float>B672 / 2.0;
const decimal D672 = 1.5d * 3;
const string S672 = "prefix" + "x";
const boolean FLAG672 = B672 > 10;
const int[] LIST672 = [A672, B672, C672];
const map<int> MAP672 = {a: A672, b: B672};
const map<map<int>> NESTED672 = {x: MAP672, y: {c: C672}};
const int PICK672 = FLAG672 ? A672 : B672;
const int NEG672 = -A672;
const int? MAYBE672 = ();
const int DEF672 = MAYBE672 ?: 0;
const string TEMPLATE672 = string `${A672}-${S672}`;
const int SHIFTED672 = A672 << 2;
const int BITS672 = SHIFTED672 | (B672 & 7) ^ 1;

function run672() returns int {
    string s = string `${F672}${D672}${S672}${LIST672.length()}${MAP672.length()}${TEMPLATE672}${NESTED672.length()}`;
    return s.length() + PICK672 + NEG672 + DEF672 + BITS672;
}

const int A673 = 3;
const int B673 = A673 * 7 + 2;
const int C673 = (B673 - A673) % 5;
const float F673 = <float>B673 / 2.0;
const decimal D673 = 1.5d * 3;
const string S673 = "prefix" + "x";
const boolean FLAG673 = B673 > 10;
const int[] LIST673 = [A673, B673, C673];
const map<int> MAP673 = {a: A673, b: B673};
const map<map<int>> NESTED673 = {x: MAP673, y: {c: C673}};
const int PICK673 = FLAG673 ? A673 : B673;
const int NEG673 = -A673;
const int? MAYBE673 = ();
const int DEF673 = MAYBE673 ?: 0;
const string TEMPLATE673 = string `${A673}-${S673}`;
const int SHIFTED673 = A673 << 2;
const int BITS673 = SHIFTED673 | (B673 & 7) ^ 1;

function run673() returns int {
    string s = string `${F673}${D673}${S673}${LIST673.length()}${MAP673.length()}${TEMPLATE673}${NESTED673.length()}`;
    return s.length() + PICK673 + NEG673 + DEF673 + BITS673;
}

const int A674 = 3;
const int B674 = A674 * 7 + 2;
const int C674 = (B674 - A674) % 5;
const float F674 = <float>B674 / 2.0;
const decimal D674 = 1.5d * 3;
const string S674 = "prefix" + "x";
const boolean FLAG674 = B674 > 10;
const int[] LIST674 = [A674, B674, C674];
const map<int> MAP674 = {a: A674, b: B674};
const map<map<int>> NESTED674 = {x: MAP674, y: {c: C674}};
const int PICK674 = FLAG674 ? A674 : B674;
const int NEG674 = -A674;
const int? MAYBE674 = ();
const int DEF674 = MAYBE674 ?: 0;
const string TEMPLATE674 = string `${A674}-${S674}`;
const int SHIFTED674 = A674 << 2;
const int BITS674 = SHIFTED674 | (B674 & 7) ^ 1;

function run674() returns int {
    string s = string `${F674}${D674}${S674}${LIST674.length()}${MAP674.length()}${TEMPLATE674}${NESTED674.length()}`;
    return s.length() + PICK674 + NEG674 + DEF674 + BITS674;
}

const int A675 = 3;
const int B675 = A675 * 7 + 2;
const int C675 = (B675 - A675) % 5;
const float F675 = <float>B675 / 2.0;
const decimal D675 = 1.5d * 3;
const string S675 = "prefix" + "x";
const boolean FLAG675 = B675 > 10;
const int[] LIST675 = [A675, B675, C675];
const map<int> MAP675 = {a: A675, b: B675};
const map<map<int>> NESTED675 = {x: MAP675, y: {c: C675}};
const int PICK675 = FLAG675 ? A675 : B675;
const int NEG675 = -A675;
const int? MAYBE675 = ();
const int DEF675 = MAYBE675 ?: 0;
const string TEMPLATE675 = string `${A675}-${S675}`;
const int SHIFTED675 = A675 << 2;
const int BITS675 = SHIFTED675 | (B675 & 7) ^ 1;

function run675() returns int {
    string s = string `${F675}${D675}${S675}${LIST675.length()}${MAP675.length()}${TEMPLATE675}${NESTED675.length()}`;
    return s.length() + PICK675 + NEG675 + DEF675 + BITS675;
}

const int A676 = 3;
const int B676 = A676 * 7 + 2;
const int C676 = (B676 - A676) % 5;
const float F676 = <float>B676 / 2.0;
const decimal D676 = 1.5d * 3;
const string S676 = "prefix" + "x";
const boolean FLAG676 = B676 > 10;
const int[] LIST676 = [A676, B676, C676];
const map<int> MAP676 = {a: A676, b: B676};
const map<map<int>> NESTED676 = {x: MAP676, y: {c: C676}};
const int PICK676 = FLAG676 ? A676 : B676;
const int NEG676 = -A676;
const int? MAYBE676 = ();
const int DEF676 = MAYBE676 ?: 0;
const string TEMPLATE676 = string `${A676}-${S676}`;
const int SHIFTED676 = A676 << 2;
const int BITS676 = SHIFTED676 | (B676 & 7) ^ 1;

function run676() returns int {
    string s = string `${F676}${D676}${S676}${LIST676.length()}${MAP676.length()}${TEMPLATE676}${NESTED676.length()}`;
    return s.length() + PICK676 + NEG676 + DEF676 + BITS676;
}

const int A677 = 3;
const int B677 = A677 * 7 + 2;
const int C677 = (B677 - A677) % 5;
const float F677 = <float>B677 / 2.0;
const decimal D677 = 1.5d * 3;
const string S677 = "prefix" + "x";
const boolean FLAG677 = B677 > 10;
const int[] LIST677 = [A677, B677, C677];
const map<int> MAP677 = {a: A677, b: B677};
const map<map<int>> NESTED677 = {x: MAP677, y: {c: C677}};
const int PICK677 = FLAG677 ? A677 : B677;
const int NEG677 = -A677;
const int? MAYBE677 = ();
const int DEF677 = MAYBE677 ?: 0;
const string TEMPLATE677 = string `${A677}-${S677}`;
const int SHIFTED677 = A677 << 2;
const int BITS677 = SHIFTED677 | (B677 & 7) ^ 1;

function run677() returns int {
    string s = string `${F677}${D677}${S677}${LIST677.length()}${MAP677.length()}${TEMPLATE677}${NESTED677.length()}`;
    return s.length() + PICK677 + NEG677 + DEF677 + BITS677;
}

const int A678 = 3;
const int B678 = A678 * 7 + 2;
const int C678 = (B678 - A678) % 5;
const float F678 = <float>B678 / 2.0;
const decimal D678 = 1.5d * 3;
const string S678 = "prefix" + "x";
const boolean FLAG678 = B678 > 10;
const int[] LIST678 = [A678, B678, C678];
const map<int> MAP678 = {a: A678, b: B678};
const map<map<int>> NESTED678 = {x: MAP678, y: {c: C678}};
const int PICK678 = FLAG678 ? A678 : B678;
const int NEG678 = -A678;
const int? MAYBE678 = ();
const int DEF678 = MAYBE678 ?: 0;
const string TEMPLATE678 = string `${A678}-${S678}`;
const int SHIFTED678 = A678 << 2;
const int BITS678 = SHIFTED678 | (B678 & 7) ^ 1;

function run678() returns int {
    string s = string `${F678}${D678}${S678}${LIST678.length()}${MAP678.length()}${TEMPLATE678}${NESTED678.length()}`;
    return s.length() + PICK678 + NEG678 + DEF678 + BITS678;
}

const int A679 = 3;
const int B679 = A679 * 7 + 2;
const int C679 = (B679 - A679) % 5;
const float F679 = <float>B679 / 2.0;
const decimal D679 = 1.5d * 3;
const string S679 = "prefix" + "x";
const boolean FLAG679 = B679 > 10;
const int[] LIST679 = [A679, B679, C679];
const map<int> MAP679 = {a: A679, b: B679};
const map<map<int>> NESTED679 = {x: MAP679, y: {c: C679}};
const int PICK679 = FLAG679 ? A679 : B679;
const int NEG679 = -A679;
const int? MAYBE679 = ();
const int DEF679 = MAYBE679 ?: 0;
const string TEMPLATE679 = string `${A679}-${S679}`;
const int SHIFTED679 = A679 << 2;
const int BITS679 = SHIFTED679 | (B679 & 7) ^ 1;

function run679() returns int {
    string s = string `${F679}${D679}${S679}${LIST679.length()}${MAP679.length()}${TEMPLATE679}${NESTED679.length()}`;
    return s.length() + PICK679 + NEG679 + DEF679 + BITS679;
}

const int A680 = 3;
const int B680 = A680 * 7 + 2;
const int C680 = (B680 - A680) % 5;
const float F680 = <float>B680 / 2.0;
const decimal D680 = 1.5d * 3;
const string S680 = "prefix" + "x";
const boolean FLAG680 = B680 > 10;
const int[] LIST680 = [A680, B680, C680];
const map<int> MAP680 = {a: A680, b: B680};
const map<map<int>> NESTED680 = {x: MAP680, y: {c: C680}};
const int PICK680 = FLAG680 ? A680 : B680;
const int NEG680 = -A680;
const int? MAYBE680 = ();
const int DEF680 = MAYBE680 ?: 0;
const string TEMPLATE680 = string `${A680}-${S680}`;
const int SHIFTED680 = A680 << 2;
const int BITS680 = SHIFTED680 | (B680 & 7) ^ 1;

function run680() returns int {
    string s = string `${F680}${D680}${S680}${LIST680.length()}${MAP680.length()}${TEMPLATE680}${NESTED680.length()}`;
    return s.length() + PICK680 + NEG680 + DEF680 + BITS680;
}

const int A681 = 3;
const int B681 = A681 * 7 + 2;
const int C681 = (B681 - A681) % 5;
const float F681 = <float>B681 / 2.0;
const decimal D681 = 1.5d * 3;
const string S681 = "prefix" + "x";
const boolean FLAG681 = B681 > 10;
const int[] LIST681 = [A681, B681, C681];
const map<int> MAP681 = {a: A681, b: B681};
const map<map<int>> NESTED681 = {x: MAP681, y: {c: C681}};
const int PICK681 = FLAG681 ? A681 : B681;
const int NEG681 = -A681;
const int? MAYBE681 = ();
const int DEF681 = MAYBE681 ?: 0;
const string TEMPLATE681 = string `${A681}-${S681}`;
const int SHIFTED681 = A681 << 2;
const int BITS681 = SHIFTED681 | (B681 & 7) ^ 1;

function run681() returns int {
    string s = string `${F681}${D681}${S681}${LIST681.length()}${MAP681.length()}${TEMPLATE681}${NESTED681.length()}`;
    return s.length() + PICK681 + NEG681 + DEF681 + BITS681;
}

const int A682 = 3;
const int B682 = A682 * 7 + 2;
const int C682 = (B682 - A682) % 5;
const float F682 = <float>B682 / 2.0;
const decimal D682 = 1.5d * 3;
const string S682 = "prefix" + "x";
const boolean FLAG682 = B682 > 10;
const int[] LIST682 = [A682, B682, C682];
const map<int> MAP682 = {a: A682, b: B682};
const map<map<int>> NESTED682 = {x: MAP682, y: {c: C682}};
const int PICK682 = FLAG682 ? A682 : B682;
const int NEG682 = -A682;
const int? MAYBE682 = ();
const int DEF682 = MAYBE682 ?: 0;
const string TEMPLATE682 = string `${A682}-${S682}`;
const int SHIFTED682 = A682 << 2;
const int BITS682 = SHIFTED682 | (B682 & 7) ^ 1;

function run682() returns int {
    string s = string `${F682}${D682}${S682}${LIST682.length()}${MAP682.length()}${TEMPLATE682}${NESTED682.length()}`;
    return s.length() + PICK682 + NEG682 + DEF682 + BITS682;
}

const int A683 = 3;
const int B683 = A683 * 7 + 2;
const int C683 = (B683 - A683) % 5;
const float F683 = <float>B683 / 2.0;
const decimal D683 = 1.5d * 3;
const string S683 = "prefix" + "x";
const boolean FLAG683 = B683 > 10;
const int[] LIST683 = [A683, B683, C683];
const map<int> MAP683 = {a: A683, b: B683};
const map<map<int>> NESTED683 = {x: MAP683, y: {c: C683}};
const int PICK683 = FLAG683 ? A683 : B683;
const int NEG683 = -A683;
const int? MAYBE683 = ();
const int DEF683 = MAYBE683 ?: 0;
const string TEMPLATE683 = string `${A683}-${S683}`;
const int SHIFTED683 = A683 << 2;
const int BITS683 = SHIFTED683 | (B683 & 7) ^ 1;

function run683() returns int {
    string s = string `${F683}${D683}${S683}${LIST683.length()}${MAP683.length()}${TEMPLATE683}${NESTED683.length()}`;
    return s.length() + PICK683 + NEG683 + DEF683 + BITS683;
}

const int A684 = 3;
const int B684 = A684 * 7 + 2;
const int C684 = (B684 - A684) % 5;
const float F684 = <float>B684 / 2.0;
const decimal D684 = 1.5d * 3;
const string S684 = "prefix" + "x";
const boolean FLAG684 = B684 > 10;
const int[] LIST684 = [A684, B684, C684];
const map<int> MAP684 = {a: A684, b: B684};
const map<map<int>> NESTED684 = {x: MAP684, y: {c: C684}};
const int PICK684 = FLAG684 ? A684 : B684;
const int NEG684 = -A684;
const int? MAYBE684 = ();
const int DEF684 = MAYBE684 ?: 0;
const string TEMPLATE684 = string `${A684}-${S684}`;
const int SHIFTED684 = A684 << 2;
const int BITS684 = SHIFTED684 | (B684 & 7) ^ 1;

function run684() returns int {
    string s = string `${F684}${D684}${S684}${LIST684.length()}${MAP684.length()}${TEMPLATE684}${NESTED684.length()}`;
    return s.length() + PICK684 + NEG684 + DEF684 + BITS684;
}

const int A685 = 3;
const int B685 = A685 * 7 + 2;
const int C685 = (B685 - A685) % 5;
const float F685 = <float>B685 / 2.0;
const decimal D685 = 1.5d * 3;
const string S685 = "prefix" + "x";
const boolean FLAG685 = B685 > 10;
const int[] LIST685 = [A685, B685, C685];
const map<int> MAP685 = {a: A685, b: B685};
const map<map<int>> NESTED685 = {x: MAP685, y: {c: C685}};
const int PICK685 = FLAG685 ? A685 : B685;
const int NEG685 = -A685;
const int? MAYBE685 = ();
const int DEF685 = MAYBE685 ?: 0;
const string TEMPLATE685 = string `${A685}-${S685}`;
const int SHIFTED685 = A685 << 2;
const int BITS685 = SHIFTED685 | (B685 & 7) ^ 1;

function run685() returns int {
    string s = string `${F685}${D685}${S685}${LIST685.length()}${MAP685.length()}${TEMPLATE685}${NESTED685.length()}`;
    return s.length() + PICK685 + NEG685 + DEF685 + BITS685;
}

const int A686 = 3;
const int B686 = A686 * 7 + 2;
const int C686 = (B686 - A686) % 5;
const float F686 = <float>B686 / 2.0;
const decimal D686 = 1.5d * 3;
const string S686 = "prefix" + "x";
const boolean FLAG686 = B686 > 10;
const int[] LIST686 = [A686, B686, C686];
const map<int> MAP686 = {a: A686, b: B686};
const map<map<int>> NESTED686 = {x: MAP686, y: {c: C686}};
const int PICK686 = FLAG686 ? A686 : B686;
const int NEG686 = -A686;
const int? MAYBE686 = ();
const int DEF686 = MAYBE686 ?: 0;
const string TEMPLATE686 = string `${A686}-${S686}`;
const int SHIFTED686 = A686 << 2;
const int BITS686 = SHIFTED686 | (B686 & 7) ^ 1;

function run686() returns int {
    string s = string `${F686}${D686}${S686}${LIST686.length()}${MAP686.length()}${TEMPLATE686}${NESTED686.length()}`;
    return s.length() + PICK686 + NEG686 + DEF686 + BITS686;
}

const int A687 = 3;
const int B687 = A687 * 7 + 2;
const int C687 = (B687 - A687) % 5;
const float F687 = <float>B687 / 2.0;
const decimal D687 = 1.5d * 3;
const string S687 = "prefix" + "x";
const boolean FLAG687 = B687 > 10;
const int[] LIST687 = [A687, B687, C687];
const map<int> MAP687 = {a: A687, b: B687};
const map<map<int>> NESTED687 = {x: MAP687, y: {c: C687}};
const int PICK687 = FLAG687 ? A687 : B687;
const int NEG687 = -A687;
const int? MAYBE687 = ();
const int DEF687 = MAYBE687 ?: 0;
const string TEMPLATE687 = string `${A687}-${S687}`;
const int SHIFTED687 = A687 << 2;
const int BITS687 = SHIFTED687 | (B687 & 7) ^ 1;

function run687() returns int {
    string s = string `${F687}${D687}${S687}${LIST687.length()}${MAP687.length()}${TEMPLATE687}${NESTED687.length()}`;
    return s.length() + PICK687 + NEG687 + DEF687 + BITS687;
}

const int A688 = 3;
const int B688 = A688 * 7 + 2;
const int C688 = (B688 - A688) % 5;
const float F688 = <float>B688 / 2.0;
const decimal D688 = 1.5d * 3;
const string S688 = "prefix" + "x";
const boolean FLAG688 = B688 > 10;
const int[] LIST688 = [A688, B688, C688];
const map<int> MAP688 = {a: A688, b: B688};
const map<map<int>> NESTED688 = {x: MAP688, y: {c: C688}};
const int PICK688 = FLAG688 ? A688 : B688;
const int NEG688 = -A688;
const int? MAYBE688 = ();
const int DEF688 = MAYBE688 ?: 0;
const string TEMPLATE688 = string `${A688}-${S688}`;
const int SHIFTED688 = A688 << 2;
const int BITS688 = SHIFTED688 | (B688 & 7) ^ 1;

function run688() returns int {
    string s = string `${F688}${D688}${S688}${LIST688.length()}${MAP688.length()}${TEMPLATE688}${NESTED688.length()}`;
    return s.length() + PICK688 + NEG688 + DEF688 + BITS688;
}

const int A689 = 3;
const int B689 = A689 * 7 + 2;
const int C689 = (B689 - A689) % 5;
const float F689 = <float>B689 / 2.0;
const decimal D689 = 1.5d * 3;
const string S689 = "prefix" + "x";
const boolean FLAG689 = B689 > 10;
const int[] LIST689 = [A689, B689, C689];
const map<int> MAP689 = {a: A689, b: B689};
const map<map<int>> NESTED689 = {x: MAP689, y: {c: C689}};
const int PICK689 = FLAG689 ? A689 : B689;
const int NEG689 = -A689;
const int? MAYBE689 = ();
const int DEF689 = MAYBE689 ?: 0;
const string TEMPLATE689 = string `${A689}-${S689}`;
const int SHIFTED689 = A689 << 2;
const int BITS689 = SHIFTED689 | (B689 & 7) ^ 1;

function run689() returns int {
    string s = string `${F689}${D689}${S689}${LIST689.length()}${MAP689.length()}${TEMPLATE689}${NESTED689.length()}`;
    return s.length() + PICK689 + NEG689 + DEF689 + BITS689;
}

const int A690 = 3;
const int B690 = A690 * 7 + 2;
const int C690 = (B690 - A690) % 5;
const float F690 = <float>B690 / 2.0;
const decimal D690 = 1.5d * 3;
const string S690 = "prefix" + "x";
const boolean FLAG690 = B690 > 10;
const int[] LIST690 = [A690, B690, C690];
const map<int> MAP690 = {a: A690, b: B690};
const map<map<int>> NESTED690 = {x: MAP690, y: {c: C690}};
const int PICK690 = FLAG690 ? A690 : B690;
const int NEG690 = -A690;
const int? MAYBE690 = ();
const int DEF690 = MAYBE690 ?: 0;
const string TEMPLATE690 = string `${A690}-${S690}`;
const int SHIFTED690 = A690 << 2;
const int BITS690 = SHIFTED690 | (B690 & 7) ^ 1;

function run690() returns int {
    string s = string `${F690}${D690}${S690}${LIST690.length()}${MAP690.length()}${TEMPLATE690}${NESTED690.length()}`;
    return s.length() + PICK690 + NEG690 + DEF690 + BITS690;
}

const int A691 = 3;
const int B691 = A691 * 7 + 2;
const int C691 = (B691 - A691) % 5;
const float F691 = <float>B691 / 2.0;
const decimal D691 = 1.5d * 3;
const string S691 = "prefix" + "x";
const boolean FLAG691 = B691 > 10;
const int[] LIST691 = [A691, B691, C691];
const map<int> MAP691 = {a: A691, b: B691};
const map<map<int>> NESTED691 = {x: MAP691, y: {c: C691}};
const int PICK691 = FLAG691 ? A691 : B691;
const int NEG691 = -A691;
const int? MAYBE691 = ();
const int DEF691 = MAYBE691 ?: 0;
const string TEMPLATE691 = string `${A691}-${S691}`;
const int SHIFTED691 = A691 << 2;
const int BITS691 = SHIFTED691 | (B691 & 7) ^ 1;

function run691() returns int {
    string s = string `${F691}${D691}${S691}${LIST691.length()}${MAP691.length()}${TEMPLATE691}${NESTED691.length()}`;
    return s.length() + PICK691 + NEG691 + DEF691 + BITS691;
}

const int A692 = 3;
const int B692 = A692 * 7 + 2;
const int C692 = (B692 - A692) % 5;
const float F692 = <float>B692 / 2.0;
const decimal D692 = 1.5d * 3;
const string S692 = "prefix" + "x";
const boolean FLAG692 = B692 > 10;
const int[] LIST692 = [A692, B692, C692];
const map<int> MAP692 = {a: A692, b: B692};
const map<map<int>> NESTED692 = {x: MAP692, y: {c: C692}};
const int PICK692 = FLAG692 ? A692 : B692;
const int NEG692 = -A692;
const int? MAYBE692 = ();
const int DEF692 = MAYBE692 ?: 0;
const string TEMPLATE692 = string `${A692}-${S692}`;
const int SHIFTED692 = A692 << 2;
const int BITS692 = SHIFTED692 | (B692 & 7) ^ 1;

function run692() returns int {
    string s = string `${F692}${D692}${S692}${LIST692.length()}${MAP692.length()}${TEMPLATE692}${NESTED692.length()}`;
    return s.length() + PICK692 + NEG692 + DEF692 + BITS692;
}

const int A693 = 3;
const int B693 = A693 * 7 + 2;
const int C693 = (B693 - A693) % 5;
const float F693 = <float>B693 / 2.0;
const decimal D693 = 1.5d * 3;
const string S693 = "prefix" + "x";
const boolean FLAG693 = B693 > 10;
const int[] LIST693 = [A693, B693, C693];
const map<int> MAP693 = {a: A693, b: B693};
const map<map<int>> NESTED693 = {x: MAP693, y: {c: C693}};
const int PICK693 = FLAG693 ? A693 : B693;
const int NEG693 = -A693;
const int? MAYBE693 = ();
const int DEF693 = MAYBE693 ?: 0;
const string TEMPLATE693 = string `${A693}-${S693}`;
const int SHIFTED693 = A693 << 2;
const int BITS693 = SHIFTED693 | (B693 & 7) ^ 1;

function run693() returns int {
    string s = string `${F693}${D693}${S693}${LIST693.length()}${MAP693.length()}${TEMPLATE693}${NESTED693.length()}`;
    return s.length() + PICK693 + NEG693 + DEF693 + BITS693;
}

const int A694 = 3;
const int B694 = A694 * 7 + 2;
const int C694 = (B694 - A694) % 5;
const float F694 = <float>B694 / 2.0;
const decimal D694 = 1.5d * 3;
const string S694 = "prefix" + "x";
const boolean FLAG694 = B694 > 10;
const int[] LIST694 = [A694, B694, C694];
const map<int> MAP694 = {a: A694, b: B694};
const map<map<int>> NESTED694 = {x: MAP694, y: {c: C694}};
const int PICK694 = FLAG694 ? A694 : B694;
const int NEG694 = -A694;
const int? MAYBE694 = ();
const int DEF694 = MAYBE694 ?: 0;
const string TEMPLATE694 = string `${A694}-${S694}`;
const int SHIFTED694 = A694 << 2;
const int BITS694 = SHIFTED694 | (B694 & 7) ^ 1;

function run694() returns int {
    string s = string `${F694}${D694}${S694}${LIST694.length()}${MAP694.length()}${TEMPLATE694}${NESTED694.length()}`;
    return s.length() + PICK694 + NEG694 + DEF694 + BITS694;
}

const int A695 = 3;
const int B695 = A695 * 7 + 2;
const int C695 = (B695 - A695) % 5;
const float F695 = <float>B695 / 2.0;
const decimal D695 = 1.5d * 3;
const string S695 = "prefix" + "x";
const boolean FLAG695 = B695 > 10;
const int[] LIST695 = [A695, B695, C695];
const map<int> MAP695 = {a: A695, b: B695};
const map<map<int>> NESTED695 = {x: MAP695, y: {c: C695}};
const int PICK695 = FLAG695 ? A695 : B695;
const int NEG695 = -A695;
const int? MAYBE695 = ();
const int DEF695 = MAYBE695 ?: 0;
const string TEMPLATE695 = string `${A695}-${S695}`;
const int SHIFTED695 = A695 << 2;
const int BITS695 = SHIFTED695 | (B695 & 7) ^ 1;

function run695() returns int {
    string s = string `${F695}${D695}${S695}${LIST695.length()}${MAP695.length()}${TEMPLATE695}${NESTED695.length()}`;
    return s.length() + PICK695 + NEG695 + DEF695 + BITS695;
}

const int A696 = 3;
const int B696 = A696 * 7 + 2;
const int C696 = (B696 - A696) % 5;
const float F696 = <float>B696 / 2.0;
const decimal D696 = 1.5d * 3;
const string S696 = "prefix" + "x";
const boolean FLAG696 = B696 > 10;
const int[] LIST696 = [A696, B696, C696];
const map<int> MAP696 = {a: A696, b: B696};
const map<map<int>> NESTED696 = {x: MAP696, y: {c: C696}};
const int PICK696 = FLAG696 ? A696 : B696;
const int NEG696 = -A696;
const int? MAYBE696 = ();
const int DEF696 = MAYBE696 ?: 0;
const string TEMPLATE696 = string `${A696}-${S696}`;
const int SHIFTED696 = A696 << 2;
const int BITS696 = SHIFTED696 | (B696 & 7) ^ 1;

function run696() returns int {
    string s = string `${F696}${D696}${S696}${LIST696.length()}${MAP696.length()}${TEMPLATE696}${NESTED696.length()}`;
    return s.length() + PICK696 + NEG696 + DEF696 + BITS696;
}

const int A697 = 3;
const int B697 = A697 * 7 + 2;
const int C697 = (B697 - A697) % 5;
const float F697 = <float>B697 / 2.0;
const decimal D697 = 1.5d * 3;
const string S697 = "prefix" + "x";
const boolean FLAG697 = B697 > 10;
const int[] LIST697 = [A697, B697, C697];
const map<int> MAP697 = {a: A697, b: B697};
const map<map<int>> NESTED697 = {x: MAP697, y: {c: C697}};
const int PICK697 = FLAG697 ? A697 : B697;
const int NEG697 = -A697;
const int? MAYBE697 = ();
const int DEF697 = MAYBE697 ?: 0;
const string TEMPLATE697 = string `${A697}-${S697}`;
const int SHIFTED697 = A697 << 2;
const int BITS697 = SHIFTED697 | (B697 & 7) ^ 1;

function run697() returns int {
    string s = string `${F697}${D697}${S697}${LIST697.length()}${MAP697.length()}${TEMPLATE697}${NESTED697.length()}`;
    return s.length() + PICK697 + NEG697 + DEF697 + BITS697;
}

const int A698 = 3;
const int B698 = A698 * 7 + 2;
const int C698 = (B698 - A698) % 5;
const float F698 = <float>B698 / 2.0;
const decimal D698 = 1.5d * 3;
const string S698 = "prefix" + "x";
const boolean FLAG698 = B698 > 10;
const int[] LIST698 = [A698, B698, C698];
const map<int> MAP698 = {a: A698, b: B698};
const map<map<int>> NESTED698 = {x: MAP698, y: {c: C698}};
const int PICK698 = FLAG698 ? A698 : B698;
const int NEG698 = -A698;
const int? MAYBE698 = ();
const int DEF698 = MAYBE698 ?: 0;
const string TEMPLATE698 = string `${A698}-${S698}`;
const int SHIFTED698 = A698 << 2;
const int BITS698 = SHIFTED698 | (B698 & 7) ^ 1;

function run698() returns int {
    string s = string `${F698}${D698}${S698}${LIST698.length()}${MAP698.length()}${TEMPLATE698}${NESTED698.length()}`;
    return s.length() + PICK698 + NEG698 + DEF698 + BITS698;
}

const int A699 = 3;
const int B699 = A699 * 7 + 2;
const int C699 = (B699 - A699) % 5;
const float F699 = <float>B699 / 2.0;
const decimal D699 = 1.5d * 3;
const string S699 = "prefix" + "x";
const boolean FLAG699 = B699 > 10;
const int[] LIST699 = [A699, B699, C699];
const map<int> MAP699 = {a: A699, b: B699};
const map<map<int>> NESTED699 = {x: MAP699, y: {c: C699}};
const int PICK699 = FLAG699 ? A699 : B699;
const int NEG699 = -A699;
const int? MAYBE699 = ();
const int DEF699 = MAYBE699 ?: 0;
const string TEMPLATE699 = string `${A699}-${S699}`;
const int SHIFTED699 = A699 << 2;
const int BITS699 = SHIFTED699 | (B699 & 7) ^ 1;

function run699() returns int {
    string s = string `${F699}${D699}${S699}${LIST699.length()}${MAP699.length()}${TEMPLATE699}${NESTED699.length()}`;
    return s.length() + PICK699 + NEG699 + DEF699 + BITS699;
}

const int A700 = 3;
const int B700 = A700 * 7 + 2;
const int C700 = (B700 - A700) % 5;
const float F700 = <float>B700 / 2.0;
const decimal D700 = 1.5d * 3;
const string S700 = "prefix" + "x";
const boolean FLAG700 = B700 > 10;
const int[] LIST700 = [A700, B700, C700];
const map<int> MAP700 = {a: A700, b: B700};
const map<map<int>> NESTED700 = {x: MAP700, y: {c: C700}};
const int PICK700 = FLAG700 ? A700 : B700;
const int NEG700 = -A700;
const int? MAYBE700 = ();
const int DEF700 = MAYBE700 ?: 0;
const string TEMPLATE700 = string `${A700}-${S700}`;
const int SHIFTED700 = A700 << 2;
const int BITS700 = SHIFTED700 | (B700 & 7) ^ 1;

function run700() returns int {
    string s = string `${F700}${D700}${S700}${LIST700.length()}${MAP700.length()}${TEMPLATE700}${NESTED700.length()}`;
    return s.length() + PICK700 + NEG700 + DEF700 + BITS700;
}

const int A701 = 3;
const int B701 = A701 * 7 + 2;
const int C701 = (B701 - A701) % 5;
const float F701 = <float>B701 / 2.0;
const decimal D701 = 1.5d * 3;
const string S701 = "prefix" + "x";
const boolean FLAG701 = B701 > 10;
const int[] LIST701 = [A701, B701, C701];
const map<int> MAP701 = {a: A701, b: B701};
const map<map<int>> NESTED701 = {x: MAP701, y: {c: C701}};
const int PICK701 = FLAG701 ? A701 : B701;
const int NEG701 = -A701;
const int? MAYBE701 = ();
const int DEF701 = MAYBE701 ?: 0;
const string TEMPLATE701 = string `${A701}-${S701}`;
const int SHIFTED701 = A701 << 2;
const int BITS701 = SHIFTED701 | (B701 & 7) ^ 1;

function run701() returns int {
    string s = string `${F701}${D701}${S701}${LIST701.length()}${MAP701.length()}${TEMPLATE701}${NESTED701.length()}`;
    return s.length() + PICK701 + NEG701 + DEF701 + BITS701;
}

const int A702 = 3;
const int B702 = A702 * 7 + 2;
const int C702 = (B702 - A702) % 5;
const float F702 = <float>B702 / 2.0;
const decimal D702 = 1.5d * 3;
const string S702 = "prefix" + "x";
const boolean FLAG702 = B702 > 10;
const int[] LIST702 = [A702, B702, C702];
const map<int> MAP702 = {a: A702, b: B702};
const map<map<int>> NESTED702 = {x: MAP702, y: {c: C702}};
const int PICK702 = FLAG702 ? A702 : B702;
const int NEG702 = -A702;
const int? MAYBE702 = ();
const int DEF702 = MAYBE702 ?: 0;
const string TEMPLATE702 = string `${A702}-${S702}`;
const int SHIFTED702 = A702 << 2;
const int BITS702 = SHIFTED702 | (B702 & 7) ^ 1;

function run702() returns int {
    string s = string `${F702}${D702}${S702}${LIST702.length()}${MAP702.length()}${TEMPLATE702}${NESTED702.length()}`;
    return s.length() + PICK702 + NEG702 + DEF702 + BITS702;
}

const int A703 = 3;
const int B703 = A703 * 7 + 2;
const int C703 = (B703 - A703) % 5;
const float F703 = <float>B703 / 2.0;
const decimal D703 = 1.5d * 3;
const string S703 = "prefix" + "x";
const boolean FLAG703 = B703 > 10;
const int[] LIST703 = [A703, B703, C703];
const map<int> MAP703 = {a: A703, b: B703};
const map<map<int>> NESTED703 = {x: MAP703, y: {c: C703}};
const int PICK703 = FLAG703 ? A703 : B703;
const int NEG703 = -A703;
const int? MAYBE703 = ();
const int DEF703 = MAYBE703 ?: 0;
const string TEMPLATE703 = string `${A703}-${S703}`;
const int SHIFTED703 = A703 << 2;
const int BITS703 = SHIFTED703 | (B703 & 7) ^ 1;

function run703() returns int {
    string s = string `${F703}${D703}${S703}${LIST703.length()}${MAP703.length()}${TEMPLATE703}${NESTED703.length()}`;
    return s.length() + PICK703 + NEG703 + DEF703 + BITS703;
}

const int A704 = 3;
const int B704 = A704 * 7 + 2;
const int C704 = (B704 - A704) % 5;
const float F704 = <float>B704 / 2.0;
const decimal D704 = 1.5d * 3;
const string S704 = "prefix" + "x";
const boolean FLAG704 = B704 > 10;
const int[] LIST704 = [A704, B704, C704];
const map<int> MAP704 = {a: A704, b: B704};
const map<map<int>> NESTED704 = {x: MAP704, y: {c: C704}};
const int PICK704 = FLAG704 ? A704 : B704;
const int NEG704 = -A704;
const int? MAYBE704 = ();
const int DEF704 = MAYBE704 ?: 0;
const string TEMPLATE704 = string `${A704}-${S704}`;
const int SHIFTED704 = A704 << 2;
const int BITS704 = SHIFTED704 | (B704 & 7) ^ 1;

function run704() returns int {
    string s = string `${F704}${D704}${S704}${LIST704.length()}${MAP704.length()}${TEMPLATE704}${NESTED704.length()}`;
    return s.length() + PICK704 + NEG704 + DEF704 + BITS704;
}

const int A705 = 3;
const int B705 = A705 * 7 + 2;
const int C705 = (B705 - A705) % 5;
const float F705 = <float>B705 / 2.0;
const decimal D705 = 1.5d * 3;
const string S705 = "prefix" + "x";
const boolean FLAG705 = B705 > 10;
const int[] LIST705 = [A705, B705, C705];
const map<int> MAP705 = {a: A705, b: B705};
const map<map<int>> NESTED705 = {x: MAP705, y: {c: C705}};
const int PICK705 = FLAG705 ? A705 : B705;
const int NEG705 = -A705;
const int? MAYBE705 = ();
const int DEF705 = MAYBE705 ?: 0;
const string TEMPLATE705 = string `${A705}-${S705}`;
const int SHIFTED705 = A705 << 2;
const int BITS705 = SHIFTED705 | (B705 & 7) ^ 1;

function run705() returns int {
    string s = string `${F705}${D705}${S705}${LIST705.length()}${MAP705.length()}${TEMPLATE705}${NESTED705.length()}`;
    return s.length() + PICK705 + NEG705 + DEF705 + BITS705;
}

const int A706 = 3;
const int B706 = A706 * 7 + 2;
const int C706 = (B706 - A706) % 5;
const float F706 = <float>B706 / 2.0;
const decimal D706 = 1.5d * 3;
const string S706 = "prefix" + "x";
const boolean FLAG706 = B706 > 10;
const int[] LIST706 = [A706, B706, C706];
const map<int> MAP706 = {a: A706, b: B706};
const map<map<int>> NESTED706 = {x: MAP706, y: {c: C706}};
const int PICK706 = FLAG706 ? A706 : B706;
const int NEG706 = -A706;
const int? MAYBE706 = ();
const int DEF706 = MAYBE706 ?: 0;
const string TEMPLATE706 = string `${A706}-${S706}`;
const int SHIFTED706 = A706 << 2;
const int BITS706 = SHIFTED706 | (B706 & 7) ^ 1;

function run706() returns int {
    string s = string `${F706}${D706}${S706}${LIST706.length()}${MAP706.length()}${TEMPLATE706}${NESTED706.length()}`;
    return s.length() + PICK706 + NEG706 + DEF706 + BITS706;
}

const int A707 = 3;
const int B707 = A707 * 7 + 2;
const int C707 = (B707 - A707) % 5;
const float F707 = <float>B707 / 2.0;
const decimal D707 = 1.5d * 3;
const string S707 = "prefix" + "x";
const boolean FLAG707 = B707 > 10;
const int[] LIST707 = [A707, B707, C707];
const map<int> MAP707 = {a: A707, b: B707};
const map<map<int>> NESTED707 = {x: MAP707, y: {c: C707}};
const int PICK707 = FLAG707 ? A707 : B707;
const int NEG707 = -A707;
const int? MAYBE707 = ();
const int DEF707 = MAYBE707 ?: 0;
const string TEMPLATE707 = string `${A707}-${S707}`;
const int SHIFTED707 = A707 << 2;
const int BITS707 = SHIFTED707 | (B707 & 7) ^ 1;

function run707() returns int {
    string s = string `${F707}${D707}${S707}${LIST707.length()}${MAP707.length()}${TEMPLATE707}${NESTED707.length()}`;
    return s.length() + PICK707 + NEG707 + DEF707 + BITS707;
}

const int A708 = 3;
const int B708 = A708 * 7 + 2;
const int C708 = (B708 - A708) % 5;
const float F708 = <float>B708 / 2.0;
const decimal D708 = 1.5d * 3;
const string S708 = "prefix" + "x";
const boolean FLAG708 = B708 > 10;
const int[] LIST708 = [A708, B708, C708];
const map<int> MAP708 = {a: A708, b: B708};
const map<map<int>> NESTED708 = {x: MAP708, y: {c: C708}};
const int PICK708 = FLAG708 ? A708 : B708;
const int NEG708 = -A708;
const int? MAYBE708 = ();
const int DEF708 = MAYBE708 ?: 0;
const string TEMPLATE708 = string `${A708}-${S708}`;
const int SHIFTED708 = A708 << 2;
const int BITS708 = SHIFTED708 | (B708 & 7) ^ 1;

function run708() returns int {
    string s = string `${F708}${D708}${S708}${LIST708.length()}${MAP708.length()}${TEMPLATE708}${NESTED708.length()}`;
    return s.length() + PICK708 + NEG708 + DEF708 + BITS708;
}

const int A709 = 3;
const int B709 = A709 * 7 + 2;
const int C709 = (B709 - A709) % 5;
const float F709 = <float>B709 / 2.0;
const decimal D709 = 1.5d * 3;
const string S709 = "prefix" + "x";
const boolean FLAG709 = B709 > 10;
const int[] LIST709 = [A709, B709, C709];
const map<int> MAP709 = {a: A709, b: B709};
const map<map<int>> NESTED709 = {x: MAP709, y: {c: C709}};
const int PICK709 = FLAG709 ? A709 : B709;
const int NEG709 = -A709;
const int? MAYBE709 = ();
const int DEF709 = MAYBE709 ?: 0;
const string TEMPLATE709 = string `${A709}-${S709}`;
const int SHIFTED709 = A709 << 2;
const int BITS709 = SHIFTED709 | (B709 & 7) ^ 1;

function run709() returns int {
    string s = string `${F709}${D709}${S709}${LIST709.length()}${MAP709.length()}${TEMPLATE709}${NESTED709.length()}`;
    return s.length() + PICK709 + NEG709 + DEF709 + BITS709;
}

const int A710 = 3;
const int B710 = A710 * 7 + 2;
const int C710 = (B710 - A710) % 5;
const float F710 = <float>B710 / 2.0;
const decimal D710 = 1.5d * 3;
const string S710 = "prefix" + "x";
const boolean FLAG710 = B710 > 10;
const int[] LIST710 = [A710, B710, C710];
const map<int> MAP710 = {a: A710, b: B710};
const map<map<int>> NESTED710 = {x: MAP710, y: {c: C710}};
const int PICK710 = FLAG710 ? A710 : B710;
const int NEG710 = -A710;
const int? MAYBE710 = ();
const int DEF710 = MAYBE710 ?: 0;
const string TEMPLATE710 = string `${A710}-${S710}`;
const int SHIFTED710 = A710 << 2;
const int BITS710 = SHIFTED710 | (B710 & 7) ^ 1;

function run710() returns int {
    string s = string `${F710}${D710}${S710}${LIST710.length()}${MAP710.length()}${TEMPLATE710}${NESTED710.length()}`;
    return s.length() + PICK710 + NEG710 + DEF710 + BITS710;
}

const int A711 = 3;
const int B711 = A711 * 7 + 2;
const int C711 = (B711 - A711) % 5;
const float F711 = <float>B711 / 2.0;
const decimal D711 = 1.5d * 3;
const string S711 = "prefix" + "x";
const boolean FLAG711 = B711 > 10;
const int[] LIST711 = [A711, B711, C711];
const map<int> MAP711 = {a: A711, b: B711};
const map<map<int>> NESTED711 = {x: MAP711, y: {c: C711}};
const int PICK711 = FLAG711 ? A711 : B711;
const int NEG711 = -A711;
const int? MAYBE711 = ();
const int DEF711 = MAYBE711 ?: 0;
const string TEMPLATE711 = string `${A711}-${S711}`;
const int SHIFTED711 = A711 << 2;
const int BITS711 = SHIFTED711 | (B711 & 7) ^ 1;

function run711() returns int {
    string s = string `${F711}${D711}${S711}${LIST711.length()}${MAP711.length()}${TEMPLATE711}${NESTED711.length()}`;
    return s.length() + PICK711 + NEG711 + DEF711 + BITS711;
}

const int A712 = 3;
const int B712 = A712 * 7 + 2;
const int C712 = (B712 - A712) % 5;
const float F712 = <float>B712 / 2.0;
const decimal D712 = 1.5d * 3;
const string S712 = "prefix" + "x";
const boolean FLAG712 = B712 > 10;
const int[] LIST712 = [A712, B712, C712];
const map<int> MAP712 = {a: A712, b: B712};
const map<map<int>> NESTED712 = {x: MAP712, y: {c: C712}};
const int PICK712 = FLAG712 ? A712 : B712;
const int NEG712 = -A712;
const int? MAYBE712 = ();
const int DEF712 = MAYBE712 ?: 0;
const string TEMPLATE712 = string `${A712}-${S712}`;
const int SHIFTED712 = A712 << 2;
const int BITS712 = SHIFTED712 | (B712 & 7) ^ 1;

function run712() returns int {
    string s = string `${F712}${D712}${S712}${LIST712.length()}${MAP712.length()}${TEMPLATE712}${NESTED712.length()}`;
    return s.length() + PICK712 + NEG712 + DEF712 + BITS712;
}

const int A713 = 3;
const int B713 = A713 * 7 + 2;
const int C713 = (B713 - A713) % 5;
const float F713 = <float>B713 / 2.0;
const decimal D713 = 1.5d * 3;
const string S713 = "prefix" + "x";
const boolean FLAG713 = B713 > 10;
const int[] LIST713 = [A713, B713, C713];
const map<int> MAP713 = {a: A713, b: B713};
const map<map<int>> NESTED713 = {x: MAP713, y: {c: C713}};
const int PICK713 = FLAG713 ? A713 : B713;
const int NEG713 = -A713;
const int? MAYBE713 = ();
const int DEF713 = MAYBE713 ?: 0;
const string TEMPLATE713 = string `${A713}-${S713}`;
const int SHIFTED713 = A713 << 2;
const int BITS713 = SHIFTED713 | (B713 & 7) ^ 1;

function run713() returns int {
    string s = string `${F713}${D713}${S713}${LIST713.length()}${MAP713.length()}${TEMPLATE713}${NESTED713.length()}`;
    return s.length() + PICK713 + NEG713 + DEF713 + BITS713;
}

const int A714 = 3;
const int B714 = A714 * 7 + 2;
const int C714 = (B714 - A714) % 5;
const float F714 = <float>B714 / 2.0;
const decimal D714 = 1.5d * 3;
const string S714 = "prefix" + "x";
const boolean FLAG714 = B714 > 10;
const int[] LIST714 = [A714, B714, C714];
const map<int> MAP714 = {a: A714, b: B714};
const map<map<int>> NESTED714 = {x: MAP714, y: {c: C714}};
const int PICK714 = FLAG714 ? A714 : B714;
const int NEG714 = -A714;
const int? MAYBE714 = ();
const int DEF714 = MAYBE714 ?: 0;
const string TEMPLATE714 = string `${A714}-${S714}`;
const int SHIFTED714 = A714 << 2;
const int BITS714 = SHIFTED714 | (B714 & 7) ^ 1;

function run714() returns int {
    string s = string `${F714}${D714}${S714}${LIST714.length()}${MAP714.length()}${TEMPLATE714}${NESTED714.length()}`;
    return s.length() + PICK714 + NEG714 + DEF714 + BITS714;
}

const int A715 = 3;
const int B715 = A715 * 7 + 2;
const int C715 = (B715 - A715) % 5;
const float F715 = <float>B715 / 2.0;
const decimal D715 = 1.5d * 3;
const string S715 = "prefix" + "x";
const boolean FLAG715 = B715 > 10;
const int[] LIST715 = [A715, B715, C715];
const map<int> MAP715 = {a: A715, b: B715};
const map<map<int>> NESTED715 = {x: MAP715, y: {c: C715}};
const int PICK715 = FLAG715 ? A715 : B715;
const int NEG715 = -A715;
const int? MAYBE715 = ();
const int DEF715 = MAYBE715 ?: 0;
const string TEMPLATE715 = string `${A715}-${S715}`;
const int SHIFTED715 = A715 << 2;
const int BITS715 = SHIFTED715 | (B715 & 7) ^ 1;

function run715() returns int {
    string s = string `${F715}${D715}${S715}${LIST715.length()}${MAP715.length()}${TEMPLATE715}${NESTED715.length()}`;
    return s.length() + PICK715 + NEG715 + DEF715 + BITS715;
}

const int A716 = 3;
const int B716 = A716 * 7 + 2;
const int C716 = (B716 - A716) % 5;
const float F716 = <float>B716 / 2.0;
const decimal D716 = 1.5d * 3;
const string S716 = "prefix" + "x";
const boolean FLAG716 = B716 > 10;
const int[] LIST716 = [A716, B716, C716];
const map<int> MAP716 = {a: A716, b: B716};
const map<map<int>> NESTED716 = {x: MAP716, y: {c: C716}};
const int PICK716 = FLAG716 ? A716 : B716;
const int NEG716 = -A716;
const int? MAYBE716 = ();
const int DEF716 = MAYBE716 ?: 0;
const string TEMPLATE716 = string `${A716}-${S716}`;
const int SHIFTED716 = A716 << 2;
const int BITS716 = SHIFTED716 | (B716 & 7) ^ 1;

function run716() returns int {
    string s = string `${F716}${D716}${S716}${LIST716.length()}${MAP716.length()}${TEMPLATE716}${NESTED716.length()}`;
    return s.length() + PICK716 + NEG716 + DEF716 + BITS716;
}

const int A717 = 3;
const int B717 = A717 * 7 + 2;
const int C717 = (B717 - A717) % 5;
const float F717 = <float>B717 / 2.0;
const decimal D717 = 1.5d * 3;
const string S717 = "prefix" + "x";
const boolean FLAG717 = B717 > 10;
const int[] LIST717 = [A717, B717, C717];
const map<int> MAP717 = {a: A717, b: B717};
const map<map<int>> NESTED717 = {x: MAP717, y: {c: C717}};
const int PICK717 = FLAG717 ? A717 : B717;
const int NEG717 = -A717;
const int? MAYBE717 = ();
const int DEF717 = MAYBE717 ?: 0;
const string TEMPLATE717 = string `${A717}-${S717}`;
const int SHIFTED717 = A717 << 2;
const int BITS717 = SHIFTED717 | (B717 & 7) ^ 1;

function run717() returns int {
    string s = string `${F717}${D717}${S717}${LIST717.length()}${MAP717.length()}${TEMPLATE717}${NESTED717.length()}`;
    return s.length() + PICK717 + NEG717 + DEF717 + BITS717;
}

const int A718 = 3;
const int B718 = A718 * 7 + 2;
const int C718 = (B718 - A718) % 5;
const float F718 = <float>B718 / 2.0;
const decimal D718 = 1.5d * 3;
const string S718 = "prefix" + "x";
const boolean FLAG718 = B718 > 10;
const int[] LIST718 = [A718, B718, C718];
const map<int> MAP718 = {a: A718, b: B718};
const map<map<int>> NESTED718 = {x: MAP718, y: {c: C718}};
const int PICK718 = FLAG718 ? A718 : B718;
const int NEG718 = -A718;
const int? MAYBE718 = ();
const int DEF718 = MAYBE718 ?: 0;
const string TEMPLATE718 = string `${A718}-${S718}`;
const int SHIFTED718 = A718 << 2;
const int BITS718 = SHIFTED718 | (B718 & 7) ^ 1;

function run718() returns int {
    string s = string `${F718}${D718}${S718}${LIST718.length()}${MAP718.length()}${TEMPLATE718}${NESTED718.length()}`;
    return s.length() + PICK718 + NEG718 + DEF718 + BITS718;
}

const int A719 = 3;
const int B719 = A719 * 7 + 2;
const int C719 = (B719 - A719) % 5;
const float F719 = <float>B719 / 2.0;
const decimal D719 = 1.5d * 3;
const string S719 = "prefix" + "x";
const boolean FLAG719 = B719 > 10;
const int[] LIST719 = [A719, B719, C719];
const map<int> MAP719 = {a: A719, b: B719};
const map<map<int>> NESTED719 = {x: MAP719, y: {c: C719}};
const int PICK719 = FLAG719 ? A719 : B719;
const int NEG719 = -A719;
const int? MAYBE719 = ();
const int DEF719 = MAYBE719 ?: 0;
const string TEMPLATE719 = string `${A719}-${S719}`;
const int SHIFTED719 = A719 << 2;
const int BITS719 = SHIFTED719 | (B719 & 7) ^ 1;

function run719() returns int {
    string s = string `${F719}${D719}${S719}${LIST719.length()}${MAP719.length()}${TEMPLATE719}${NESTED719.length()}`;
    return s.length() + PICK719 + NEG719 + DEF719 + BITS719;
}

const int A720 = 3;
const int B720 = A720 * 7 + 2;
const int C720 = (B720 - A720) % 5;
const float F720 = <float>B720 / 2.0;
const decimal D720 = 1.5d * 3;
const string S720 = "prefix" + "x";
const boolean FLAG720 = B720 > 10;
const int[] LIST720 = [A720, B720, C720];
const map<int> MAP720 = {a: A720, b: B720};
const map<map<int>> NESTED720 = {x: MAP720, y: {c: C720}};
const int PICK720 = FLAG720 ? A720 : B720;
const int NEG720 = -A720;
const int? MAYBE720 = ();
const int DEF720 = MAYBE720 ?: 0;
const string TEMPLATE720 = string `${A720}-${S720}`;
const int SHIFTED720 = A720 << 2;
const int BITS720 = SHIFTED720 | (B720 & 7) ^ 1;

function run720() returns int {
    string s = string `${F720}${D720}${S720}${LIST720.length()}${MAP720.length()}${TEMPLATE720}${NESTED720.length()}`;
    return s.length() + PICK720 + NEG720 + DEF720 + BITS720;
}

const int A721 = 3;
const int B721 = A721 * 7 + 2;
const int C721 = (B721 - A721) % 5;
const float F721 = <float>B721 / 2.0;
const decimal D721 = 1.5d * 3;
const string S721 = "prefix" + "x";
const boolean FLAG721 = B721 > 10;
const int[] LIST721 = [A721, B721, C721];
const map<int> MAP721 = {a: A721, b: B721};
const map<map<int>> NESTED721 = {x: MAP721, y: {c: C721}};
const int PICK721 = FLAG721 ? A721 : B721;
const int NEG721 = -A721;
const int? MAYBE721 = ();
const int DEF721 = MAYBE721 ?: 0;
const string TEMPLATE721 = string `${A721}-${S721}`;
const int SHIFTED721 = A721 << 2;
const int BITS721 = SHIFTED721 | (B721 & 7) ^ 1;

function run721() returns int {
    string s = string `${F721}${D721}${S721}${LIST721.length()}${MAP721.length()}${TEMPLATE721}${NESTED721.length()}`;
    return s.length() + PICK721 + NEG721 + DEF721 + BITS721;
}

const int A722 = 3;
const int B722 = A722 * 7 + 2;
const int C722 = (B722 - A722) % 5;
const float F722 = <float>B722 / 2.0;
const decimal D722 = 1.5d * 3;
const string S722 = "prefix" + "x";
const boolean FLAG722 = B722 > 10;
const int[] LIST722 = [A722, B722, C722];
const map<int> MAP722 = {a: A722, b: B722};
const map<map<int>> NESTED722 = {x: MAP722, y: {c: C722}};
const int PICK722 = FLAG722 ? A722 : B722;
const int NEG722 = -A722;
const int? MAYBE722 = ();
const int DEF722 = MAYBE722 ?: 0;
const string TEMPLATE722 = string `${A722}-${S722}`;
const int SHIFTED722 = A722 << 2;
const int BITS722 = SHIFTED722 | (B722 & 7) ^ 1;

function run722() returns int {
    string s = string `${F722}${D722}${S722}${LIST722.length()}${MAP722.length()}${TEMPLATE722}${NESTED722.length()}`;
    return s.length() + PICK722 + NEG722 + DEF722 + BITS722;
}

const int A723 = 3;
const int B723 = A723 * 7 + 2;
const int C723 = (B723 - A723) % 5;
const float F723 = <float>B723 / 2.0;
const decimal D723 = 1.5d * 3;
const string S723 = "prefix" + "x";
const boolean FLAG723 = B723 > 10;
const int[] LIST723 = [A723, B723, C723];
const map<int> MAP723 = {a: A723, b: B723};
const map<map<int>> NESTED723 = {x: MAP723, y: {c: C723}};
const int PICK723 = FLAG723 ? A723 : B723;
const int NEG723 = -A723;
const int? MAYBE723 = ();
const int DEF723 = MAYBE723 ?: 0;
const string TEMPLATE723 = string `${A723}-${S723}`;
const int SHIFTED723 = A723 << 2;
const int BITS723 = SHIFTED723 | (B723 & 7) ^ 1;

function run723() returns int {
    string s = string `${F723}${D723}${S723}${LIST723.length()}${MAP723.length()}${TEMPLATE723}${NESTED723.length()}`;
    return s.length() + PICK723 + NEG723 + DEF723 + BITS723;
}

const int A724 = 3;
const int B724 = A724 * 7 + 2;
const int C724 = (B724 - A724) % 5;
const float F724 = <float>B724 / 2.0;
const decimal D724 = 1.5d * 3;
const string S724 = "prefix" + "x";
const boolean FLAG724 = B724 > 10;
const int[] LIST724 = [A724, B724, C724];
const map<int> MAP724 = {a: A724, b: B724};
const map<map<int>> NESTED724 = {x: MAP724, y: {c: C724}};
const int PICK724 = FLAG724 ? A724 : B724;
const int NEG724 = -A724;
const int? MAYBE724 = ();
const int DEF724 = MAYBE724 ?: 0;
const string TEMPLATE724 = string `${A724}-${S724}`;
const int SHIFTED724 = A724 << 2;
const int BITS724 = SHIFTED724 | (B724 & 7) ^ 1;

function run724() returns int {
    string s = string `${F724}${D724}${S724}${LIST724.length()}${MAP724.length()}${TEMPLATE724}${NESTED724.length()}`;
    return s.length() + PICK724 + NEG724 + DEF724 + BITS724;
}

const int A725 = 3;
const int B725 = A725 * 7 + 2;
const int C725 = (B725 - A725) % 5;
const float F725 = <float>B725 / 2.0;
const decimal D725 = 1.5d * 3;
const string S725 = "prefix" + "x";
const boolean FLAG725 = B725 > 10;
const int[] LIST725 = [A725, B725, C725];
const map<int> MAP725 = {a: A725, b: B725};
const map<map<int>> NESTED725 = {x: MAP725, y: {c: C725}};
const int PICK725 = FLAG725 ? A725 : B725;
const int NEG725 = -A725;
const int? MAYBE725 = ();
const int DEF725 = MAYBE725 ?: 0;
const string TEMPLATE725 = string `${A725}-${S725}`;
const int SHIFTED725 = A725 << 2;
const int BITS725 = SHIFTED725 | (B725 & 7) ^ 1;

function run725() returns int {
    string s = string `${F725}${D725}${S725}${LIST725.length()}${MAP725.length()}${TEMPLATE725}${NESTED725.length()}`;
    return s.length() + PICK725 + NEG725 + DEF725 + BITS725;
}

const int A726 = 3;
const int B726 = A726 * 7 + 2;
const int C726 = (B726 - A726) % 5;
const float F726 = <float>B726 / 2.0;
const decimal D726 = 1.5d * 3;
const string S726 = "prefix" + "x";
const boolean FLAG726 = B726 > 10;
const int[] LIST726 = [A726, B726, C726];
const map<int> MAP726 = {a: A726, b: B726};
const map<map<int>> NESTED726 = {x: MAP726, y: {c: C726}};
const int PICK726 = FLAG726 ? A726 : B726;
const int NEG726 = -A726;
const int? MAYBE726 = ();
const int DEF726 = MAYBE726 ?: 0;
const string TEMPLATE726 = string `${A726}-${S726}`;
const int SHIFTED726 = A726 << 2;
const int BITS726 = SHIFTED726 | (B726 & 7) ^ 1;

function run726() returns int {
    string s = string `${F726}${D726}${S726}${LIST726.length()}${MAP726.length()}${TEMPLATE726}${NESTED726.length()}`;
    return s.length() + PICK726 + NEG726 + DEF726 + BITS726;
}

const int A727 = 3;
const int B727 = A727 * 7 + 2;
const int C727 = (B727 - A727) % 5;
const float F727 = <float>B727 / 2.0;
const decimal D727 = 1.5d * 3;
const string S727 = "prefix" + "x";
const boolean FLAG727 = B727 > 10;
const int[] LIST727 = [A727, B727, C727];
const map<int> MAP727 = {a: A727, b: B727};
const map<map<int>> NESTED727 = {x: MAP727, y: {c: C727}};
const int PICK727 = FLAG727 ? A727 : B727;
const int NEG727 = -A727;
const int? MAYBE727 = ();
const int DEF727 = MAYBE727 ?: 0;
const string TEMPLATE727 = string `${A727}-${S727}`;
const int SHIFTED727 = A727 << 2;
const int BITS727 = SHIFTED727 | (B727 & 7) ^ 1;

function run727() returns int {
    string s = string `${F727}${D727}${S727}${LIST727.length()}${MAP727.length()}${TEMPLATE727}${NESTED727.length()}`;
    return s.length() + PICK727 + NEG727 + DEF727 + BITS727;
}

const int A728 = 3;
const int B728 = A728 * 7 + 2;
const int C728 = (B728 - A728) % 5;
const float F728 = <float>B728 / 2.0;
const decimal D728 = 1.5d * 3;
const string S728 = "prefix" + "x";
const boolean FLAG728 = B728 > 10;
const int[] LIST728 = [A728, B728, C728];
const map<int> MAP728 = {a: A728, b: B728};
const map<map<int>> NESTED728 = {x: MAP728, y: {c: C728}};
const int PICK728 = FLAG728 ? A728 : B728;
const int NEG728 = -A728;
const int? MAYBE728 = ();
const int DEF728 = MAYBE728 ?: 0;
const string TEMPLATE728 = string `${A728}-${S728}`;
const int SHIFTED728 = A728 << 2;
const int BITS728 = SHIFTED728 | (B728 & 7) ^ 1;

function run728() returns int {
    string s = string `${F728}${D728}${S728}${LIST728.length()}${MAP728.length()}${TEMPLATE728}${NESTED728.length()}`;
    return s.length() + PICK728 + NEG728 + DEF728 + BITS728;
}

const int A729 = 3;
const int B729 = A729 * 7 + 2;
const int C729 = (B729 - A729) % 5;
const float F729 = <float>B729 / 2.0;
const decimal D729 = 1.5d * 3;
const string S729 = "prefix" + "x";
const boolean FLAG729 = B729 > 10;
const int[] LIST729 = [A729, B729, C729];
const map<int> MAP729 = {a: A729, b: B729};
const map<map<int>> NESTED729 = {x: MAP729, y: {c: C729}};
const int PICK729 = FLAG729 ? A729 : B729;
const int NEG729 = -A729;
const int? MAYBE729 = ();
const int DEF729 = MAYBE729 ?: 0;
const string TEMPLATE729 = string `${A729}-${S729}`;
const int SHIFTED729 = A729 << 2;
const int BITS729 = SHIFTED729 | (B729 & 7) ^ 1;

function run729() returns int {
    string s = string `${F729}${D729}${S729}${LIST729.length()}${MAP729.length()}${TEMPLATE729}${NESTED729.length()}`;
    return s.length() + PICK729 + NEG729 + DEF729 + BITS729;
}

const int A730 = 3;
const int B730 = A730 * 7 + 2;
const int C730 = (B730 - A730) % 5;
const float F730 = <float>B730 / 2.0;
const decimal D730 = 1.5d * 3;
const string S730 = "prefix" + "x";
const boolean FLAG730 = B730 > 10;
const int[] LIST730 = [A730, B730, C730];
const map<int> MAP730 = {a: A730, b: B730};
const map<map<int>> NESTED730 = {x: MAP730, y: {c: C730}};
const int PICK730 = FLAG730 ? A730 : B730;
const int NEG730 = -A730;
const int? MAYBE730 = ();
const int DEF730 = MAYBE730 ?: 0;
const string TEMPLATE730 = string `${A730}-${S730}`;
const int SHIFTED730 = A730 << 2;
const int BITS730 = SHIFTED730 | (B730 & 7) ^ 1;

function run730() returns int {
    string s = string `${F730}${D730}${S730}${LIST730.length()}${MAP730.length()}${TEMPLATE730}${NESTED730.length()}`;
    return s.length() + PICK730 + NEG730 + DEF730 + BITS730;
}

const int A731 = 3;
const int B731 = A731 * 7 + 2;
const int C731 = (B731 - A731) % 5;
const float F731 = <float>B731 / 2.0;
const decimal D731 = 1.5d * 3;
const string S731 = "prefix" + "x";
const boolean FLAG731 = B731 > 10;
const int[] LIST731 = [A731, B731, C731];
const map<int> MAP731 = {a: A731, b: B731};
const map<map<int>> NESTED731 = {x: MAP731, y: {c: C731}};
const int PICK731 = FLAG731 ? A731 : B731;
const int NEG731 = -A731;
const int? MAYBE731 = ();
const int DEF731 = MAYBE731 ?: 0;
const string TEMPLATE731 = string `${A731}-${S731}`;
const int SHIFTED731 = A731 << 2;
const int BITS731 = SHIFTED731 | (B731 & 7) ^ 1;

function run731() returns int {
    string s = string `${F731}${D731}${S731}${LIST731.length()}${MAP731.length()}${TEMPLATE731}${NESTED731.length()}`;
    return s.length() + PICK731 + NEG731 + DEF731 + BITS731;
}

const int A732 = 3;
const int B732 = A732 * 7 + 2;
const int C732 = (B732 - A732) % 5;
const float F732 = <float>B732 / 2.0;
const decimal D732 = 1.5d * 3;
const string S732 = "prefix" + "x";
const boolean FLAG732 = B732 > 10;
const int[] LIST732 = [A732, B732, C732];
const map<int> MAP732 = {a: A732, b: B732};
const map<map<int>> NESTED732 = {x: MAP732, y: {c: C732}};
const int PICK732 = FLAG732 ? A732 : B732;
const int NEG732 = -A732;
const int? MAYBE732 = ();
const int DEF732 = MAYBE732 ?: 0;
const string TEMPLATE732 = string `${A732}-${S732}`;
const int SHIFTED732 = A732 << 2;
const int BITS732 = SHIFTED732 | (B732 & 7) ^ 1;

function run732() returns int {
    string s = string `${F732}${D732}${S732}${LIST732.length()}${MAP732.length()}${TEMPLATE732}${NESTED732.length()}`;
    return s.length() + PICK732 + NEG732 + DEF732 + BITS732;
}

const int A733 = 3;
const int B733 = A733 * 7 + 2;
const int C733 = (B733 - A733) % 5;
const float F733 = <float>B733 / 2.0;
const decimal D733 = 1.5d * 3;
const string S733 = "prefix" + "x";
const boolean FLAG733 = B733 > 10;
const int[] LIST733 = [A733, B733, C733];
const map<int> MAP733 = {a: A733, b: B733};
const map<map<int>> NESTED733 = {x: MAP733, y: {c: C733}};
const int PICK733 = FLAG733 ? A733 : B733;
const int NEG733 = -A733;
const int? MAYBE733 = ();
const int DEF733 = MAYBE733 ?: 0;
const string TEMPLATE733 = string `${A733}-${S733}`;
const int SHIFTED733 = A733 << 2;
const int BITS733 = SHIFTED733 | (B733 & 7) ^ 1;

function run733() returns int {
    string s = string `${F733}${D733}${S733}${LIST733.length()}${MAP733.length()}${TEMPLATE733}${NESTED733.length()}`;
    return s.length() + PICK733 + NEG733 + DEF733 + BITS733;
}

const int A734 = 3;
const int B734 = A734 * 7 + 2;
const int C734 = (B734 - A734) % 5;
const float F734 = <float>B734 / 2.0;
const decimal D734 = 1.5d * 3;
const string S734 = "prefix" + "x";
const boolean FLAG734 = B734 > 10;
const int[] LIST734 = [A734, B734, C734];
const map<int> MAP734 = {a: A734, b: B734};
const map<map<int>> NESTED734 = {x: MAP734, y: {c: C734}};
const int PICK734 = FLAG734 ? A734 : B734;
const int NEG734 = -A734;
const int? MAYBE734 = ();
const int DEF734 = MAYBE734 ?: 0;
const string TEMPLATE734 = string `${A734}-${S734}`;
const int SHIFTED734 = A734 << 2;
const int BITS734 = SHIFTED734 | (B734 & 7) ^ 1;

function run734() returns int {
    string s = string `${F734}${D734}${S734}${LIST734.length()}${MAP734.length()}${TEMPLATE734}${NESTED734.length()}`;
    return s.length() + PICK734 + NEG734 + DEF734 + BITS734;
}

const int A735 = 3;
const int B735 = A735 * 7 + 2;
const int C735 = (B735 - A735) % 5;
const float F735 = <float>B735 / 2.0;
const decimal D735 = 1.5d * 3;
const string S735 = "prefix" + "x";
const boolean FLAG735 = B735 > 10;
const int[] LIST735 = [A735, B735, C735];
const map<int> MAP735 = {a: A735, b: B735};
const map<map<int>> NESTED735 = {x: MAP735, y: {c: C735}};
const int PICK735 = FLAG735 ? A735 : B735;
const int NEG735 = -A735;
const int? MAYBE735 = ();
const int DEF735 = MAYBE735 ?: 0;
const string TEMPLATE735 = string `${A735}-${S735}`;
const int SHIFTED735 = A735 << 2;
const int BITS735 = SHIFTED735 | (B735 & 7) ^ 1;

function run735() returns int {
    string s = string `${F735}${D735}${S735}${LIST735.length()}${MAP735.length()}${TEMPLATE735}${NESTED735.length()}`;
    return s.length() + PICK735 + NEG735 + DEF735 + BITS735;
}

const int A736 = 3;
const int B736 = A736 * 7 + 2;
const int C736 = (B736 - A736) % 5;
const float F736 = <float>B736 / 2.0;
const decimal D736 = 1.5d * 3;
const string S736 = "prefix" + "x";
const boolean FLAG736 = B736 > 10;
const int[] LIST736 = [A736, B736, C736];
const map<int> MAP736 = {a: A736, b: B736};
const map<map<int>> NESTED736 = {x: MAP736, y: {c: C736}};
const int PICK736 = FLAG736 ? A736 : B736;
const int NEG736 = -A736;
const int? MAYBE736 = ();
const int DEF736 = MAYBE736 ?: 0;
const string TEMPLATE736 = string `${A736}-${S736}`;
const int SHIFTED736 = A736 << 2;
const int BITS736 = SHIFTED736 | (B736 & 7) ^ 1;

function run736() returns int {
    string s = string `${F736}${D736}${S736}${LIST736.length()}${MAP736.length()}${TEMPLATE736}${NESTED736.length()}`;
    return s.length() + PICK736 + NEG736 + DEF736 + BITS736;
}

const int A737 = 3;
const int B737 = A737 * 7 + 2;
const int C737 = (B737 - A737) % 5;
const float F737 = <float>B737 / 2.0;
const decimal D737 = 1.5d * 3;
const string S737 = "prefix" + "x";
const boolean FLAG737 = B737 > 10;
const int[] LIST737 = [A737, B737, C737];
const map<int> MAP737 = {a: A737, b: B737};
const map<map<int>> NESTED737 = {x: MAP737, y: {c: C737}};
const int PICK737 = FLAG737 ? A737 : B737;
const int NEG737 = -A737;
const int? MAYBE737 = ();
const int DEF737 = MAYBE737 ?: 0;
const string TEMPLATE737 = string `${A737}-${S737}`;
const int SHIFTED737 = A737 << 2;
const int BITS737 = SHIFTED737 | (B737 & 7) ^ 1;

function run737() returns int {
    string s = string `${F737}${D737}${S737}${LIST737.length()}${MAP737.length()}${TEMPLATE737}${NESTED737.length()}`;
    return s.length() + PICK737 + NEG737 + DEF737 + BITS737;
}

const int A738 = 3;
const int B738 = A738 * 7 + 2;
const int C738 = (B738 - A738) % 5;
const float F738 = <float>B738 / 2.0;
const decimal D738 = 1.5d * 3;
const string S738 = "prefix" + "x";
const boolean FLAG738 = B738 > 10;
const int[] LIST738 = [A738, B738, C738];
const map<int> MAP738 = {a: A738, b: B738};
const map<map<int>> NESTED738 = {x: MAP738, y: {c: C738}};
const int PICK738 = FLAG738 ? A738 : B738;
const int NEG738 = -A738;
const int? MAYBE738 = ();
const int DEF738 = MAYBE738 ?: 0;
const string TEMPLATE738 = string `${A738}-${S738}`;
const int SHIFTED738 = A738 << 2;
const int BITS738 = SHIFTED738 | (B738 & 7) ^ 1;

function run738() returns int {
    string s = string `${F738}${D738}${S738}${LIST738.length()}${MAP738.length()}${TEMPLATE738}${NESTED738.length()}`;
    return s.length() + PICK738 + NEG738 + DEF738 + BITS738;
}

const int A739 = 3;
const int B739 = A739 * 7 + 2;
const int C739 = (B739 - A739) % 5;
const float F739 = <float>B739 / 2.0;
const decimal D739 = 1.5d * 3;
const string S739 = "prefix" + "x";
const boolean FLAG739 = B739 > 10;
const int[] LIST739 = [A739, B739, C739];
const map<int> MAP739 = {a: A739, b: B739};
const map<map<int>> NESTED739 = {x: MAP739, y: {c: C739}};
const int PICK739 = FLAG739 ? A739 : B739;
const int NEG739 = -A739;
const int? MAYBE739 = ();
const int DEF739 = MAYBE739 ?: 0;
const string TEMPLATE739 = string `${A739}-${S739}`;
const int SHIFTED739 = A739 << 2;
const int BITS739 = SHIFTED739 | (B739 & 7) ^ 1;

function run739() returns int {
    string s = string `${F739}${D739}${S739}${LIST739.length()}${MAP739.length()}${TEMPLATE739}${NESTED739.length()}`;
    return s.length() + PICK739 + NEG739 + DEF739 + BITS739;
}

const int A740 = 3;
const int B740 = A740 * 7 + 2;
const int C740 = (B740 - A740) % 5;
const float F740 = <float>B740 / 2.0;
const decimal D740 = 1.5d * 3;
const string S740 = "prefix" + "x";
const boolean FLAG740 = B740 > 10;
const int[] LIST740 = [A740, B740, C740];
const map<int> MAP740 = {a: A740, b: B740};
const map<map<int>> NESTED740 = {x: MAP740, y: {c: C740}};
const int PICK740 = FLAG740 ? A740 : B740;
const int NEG740 = -A740;
const int? MAYBE740 = ();
const int DEF740 = MAYBE740 ?: 0;
const string TEMPLATE740 = string `${A740}-${S740}`;
const int SHIFTED740 = A740 << 2;
const int BITS740 = SHIFTED740 | (B740 & 7) ^ 1;

function run740() returns int {
    string s = string `${F740}${D740}${S740}${LIST740.length()}${MAP740.length()}${TEMPLATE740}${NESTED740.length()}`;
    return s.length() + PICK740 + NEG740 + DEF740 + BITS740;
}

const int A741 = 3;
const int B741 = A741 * 7 + 2;
const int C741 = (B741 - A741) % 5;
const float F741 = <float>B741 / 2.0;
const decimal D741 = 1.5d * 3;
const string S741 = "prefix" + "x";
const boolean FLAG741 = B741 > 10;
const int[] LIST741 = [A741, B741, C741];
const map<int> MAP741 = {a: A741, b: B741};
const map<map<int>> NESTED741 = {x: MAP741, y: {c: C741}};
const int PICK741 = FLAG741 ? A741 : B741;
const int NEG741 = -A741;
const int? MAYBE741 = ();
const int DEF741 = MAYBE741 ?: 0;
const string TEMPLATE741 = string `${A741}-${S741}`;
const int SHIFTED741 = A741 << 2;
const int BITS741 = SHIFTED741 | (B741 & 7) ^ 1;

function run741() returns int {
    string s = string `${F741}${D741}${S741}${LIST741.length()}${MAP741.length()}${TEMPLATE741}${NESTED741.length()}`;
    return s.length() + PICK741 + NEG741 + DEF741 + BITS741;
}

const int A742 = 3;
const int B742 = A742 * 7 + 2;
const int C742 = (B742 - A742) % 5;
const float F742 = <float>B742 / 2.0;
const decimal D742 = 1.5d * 3;
const string S742 = "prefix" + "x";
const boolean FLAG742 = B742 > 10;
const int[] LIST742 = [A742, B742, C742];
const map<int> MAP742 = {a: A742, b: B742};
const map<map<int>> NESTED742 = {x: MAP742, y: {c: C742}};
const int PICK742 = FLAG742 ? A742 : B742;
const int NEG742 = -A742;
const int? MAYBE742 = ();
const int DEF742 = MAYBE742 ?: 0;
const string TEMPLATE742 = string `${A742}-${S742}`;
const int SHIFTED742 = A742 << 2;
const int BITS742 = SHIFTED742 | (B742 & 7) ^ 1;

function run742() returns int {
    string s = string `${F742}${D742}${S742}${LIST742.length()}${MAP742.length()}${TEMPLATE742}${NESTED742.length()}`;
    return s.length() + PICK742 + NEG742 + DEF742 + BITS742;
}

const int A743 = 3;
const int B743 = A743 * 7 + 2;
const int C743 = (B743 - A743) % 5;
const float F743 = <float>B743 / 2.0;
const decimal D743 = 1.5d * 3;
const string S743 = "prefix" + "x";
const boolean FLAG743 = B743 > 10;
const int[] LIST743 = [A743, B743, C743];
const map<int> MAP743 = {a: A743, b: B743};
const map<map<int>> NESTED743 = {x: MAP743, y: {c: C743}};
const int PICK743 = FLAG743 ? A743 : B743;
const int NEG743 = -A743;
const int? MAYBE743 = ();
const int DEF743 = MAYBE743 ?: 0;
const string TEMPLATE743 = string `${A743}-${S743}`;
const int SHIFTED743 = A743 << 2;
const int BITS743 = SHIFTED743 | (B743 & 7) ^ 1;

function run743() returns int {
    string s = string `${F743}${D743}${S743}${LIST743.length()}${MAP743.length()}${TEMPLATE743}${NESTED743.length()}`;
    return s.length() + PICK743 + NEG743 + DEF743 + BITS743;
}

const int A744 = 3;
const int B744 = A744 * 7 + 2;
const int C744 = (B744 - A744) % 5;
const float F744 = <float>B744 / 2.0;
const decimal D744 = 1.5d * 3;
const string S744 = "prefix" + "x";
const boolean FLAG744 = B744 > 10;
const int[] LIST744 = [A744, B744, C744];
const map<int> MAP744 = {a: A744, b: B744};
const map<map<int>> NESTED744 = {x: MAP744, y: {c: C744}};
const int PICK744 = FLAG744 ? A744 : B744;
const int NEG744 = -A744;
const int? MAYBE744 = ();
const int DEF744 = MAYBE744 ?: 0;
const string TEMPLATE744 = string `${A744}-${S744}`;
const int SHIFTED744 = A744 << 2;
const int BITS744 = SHIFTED744 | (B744 & 7) ^ 1;

function run744() returns int {
    string s = string `${F744}${D744}${S744}${LIST744.length()}${MAP744.length()}${TEMPLATE744}${NESTED744.length()}`;
    return s.length() + PICK744 + NEG744 + DEF744 + BITS744;
}

const int A745 = 3;
const int B745 = A745 * 7 + 2;
const int C745 = (B745 - A745) % 5;
const float F745 = <float>B745 / 2.0;
const decimal D745 = 1.5d * 3;
const string S745 = "prefix" + "x";
const boolean FLAG745 = B745 > 10;
const int[] LIST745 = [A745, B745, C745];
const map<int> MAP745 = {a: A745, b: B745};
const map<map<int>> NESTED745 = {x: MAP745, y: {c: C745}};
const int PICK745 = FLAG745 ? A745 : B745;
const int NEG745 = -A745;
const int? MAYBE745 = ();
const int DEF745 = MAYBE745 ?: 0;
const string TEMPLATE745 = string `${A745}-${S745}`;
const int SHIFTED745 = A745 << 2;
const int BITS745 = SHIFTED745 | (B745 & 7) ^ 1;

function run745() returns int {
    string s = string `${F745}${D745}${S745}${LIST745.length()}${MAP745.length()}${TEMPLATE745}${NESTED745.length()}`;
    return s.length() + PICK745 + NEG745 + DEF745 + BITS745;
}

const int A746 = 3;
const int B746 = A746 * 7 + 2;
const int C746 = (B746 - A746) % 5;
const float F746 = <float>B746 / 2.0;
const decimal D746 = 1.5d * 3;
const string S746 = "prefix" + "x";
const boolean FLAG746 = B746 > 10;
const int[] LIST746 = [A746, B746, C746];
const map<int> MAP746 = {a: A746, b: B746};
const map<map<int>> NESTED746 = {x: MAP746, y: {c: C746}};
const int PICK746 = FLAG746 ? A746 : B746;
const int NEG746 = -A746;
const int? MAYBE746 = ();
const int DEF746 = MAYBE746 ?: 0;
const string TEMPLATE746 = string `${A746}-${S746}`;
const int SHIFTED746 = A746 << 2;
const int BITS746 = SHIFTED746 | (B746 & 7) ^ 1;

function run746() returns int {
    string s = string `${F746}${D746}${S746}${LIST746.length()}${MAP746.length()}${TEMPLATE746}${NESTED746.length()}`;
    return s.length() + PICK746 + NEG746 + DEF746 + BITS746;
}

const int A747 = 3;
const int B747 = A747 * 7 + 2;
const int C747 = (B747 - A747) % 5;
const float F747 = <float>B747 / 2.0;
const decimal D747 = 1.5d * 3;
const string S747 = "prefix" + "x";
const boolean FLAG747 = B747 > 10;
const int[] LIST747 = [A747, B747, C747];
const map<int> MAP747 = {a: A747, b: B747};
const map<map<int>> NESTED747 = {x: MAP747, y: {c: C747}};
const int PICK747 = FLAG747 ? A747 : B747;
const int NEG747 = -A747;
const int? MAYBE747 = ();
const int DEF747 = MAYBE747 ?: 0;
const string TEMPLATE747 = string `${A747}-${S747}`;
const int SHIFTED747 = A747 << 2;
const int BITS747 = SHIFTED747 | (B747 & 7) ^ 1;

function run747() returns int {
    string s = string `${F747}${D747}${S747}${LIST747.length()}${MAP747.length()}${TEMPLATE747}${NESTED747.length()}`;
    return s.length() + PICK747 + NEG747 + DEF747 + BITS747;
}

const int A748 = 3;
const int B748 = A748 * 7 + 2;
const int C748 = (B748 - A748) % 5;
const float F748 = <float>B748 / 2.0;
const decimal D748 = 1.5d * 3;
const string S748 = "prefix" + "x";
const boolean FLAG748 = B748 > 10;
const int[] LIST748 = [A748, B748, C748];
const map<int> MAP748 = {a: A748, b: B748};
const map<map<int>> NESTED748 = {x: MAP748, y: {c: C748}};
const int PICK748 = FLAG748 ? A748 : B748;
const int NEG748 = -A748;
const int? MAYBE748 = ();
const int DEF748 = MAYBE748 ?: 0;
const string TEMPLATE748 = string `${A748}-${S748}`;
const int SHIFTED748 = A748 << 2;
const int BITS748 = SHIFTED748 | (B748 & 7) ^ 1;

function run748() returns int {
    string s = string `${F748}${D748}${S748}${LIST748.length()}${MAP748.length()}${TEMPLATE748}${NESTED748.length()}`;
    return s.length() + PICK748 + NEG748 + DEF748 + BITS748;
}

const int A749 = 3;
const int B749 = A749 * 7 + 2;
const int C749 = (B749 - A749) % 5;
const float F749 = <float>B749 / 2.0;
const decimal D749 = 1.5d * 3;
const string S749 = "prefix" + "x";
const boolean FLAG749 = B749 > 10;
const int[] LIST749 = [A749, B749, C749];
const map<int> MAP749 = {a: A749, b: B749};
const map<map<int>> NESTED749 = {x: MAP749, y: {c: C749}};
const int PICK749 = FLAG749 ? A749 : B749;
const int NEG749 = -A749;
const int? MAYBE749 = ();
const int DEF749 = MAYBE749 ?: 0;
const string TEMPLATE749 = string `${A749}-${S749}`;
const int SHIFTED749 = A749 << 2;
const int BITS749 = SHIFTED749 | (B749 & 7) ^ 1;

function run749() returns int {
    string s = string `${F749}${D749}${S749}${LIST749.length()}${MAP749.length()}${TEMPLATE749}${NESTED749.length()}`;
    return s.length() + PICK749 + NEG749 + DEF749 + BITS749;
}

const int A750 = 3;
const int B750 = A750 * 7 + 2;
const int C750 = (B750 - A750) % 5;
const float F750 = <float>B750 / 2.0;
const decimal D750 = 1.5d * 3;
const string S750 = "prefix" + "x";
const boolean FLAG750 = B750 > 10;
const int[] LIST750 = [A750, B750, C750];
const map<int> MAP750 = {a: A750, b: B750};
const map<map<int>> NESTED750 = {x: MAP750, y: {c: C750}};
const int PICK750 = FLAG750 ? A750 : B750;
const int NEG750 = -A750;
const int? MAYBE750 = ();
const int DEF750 = MAYBE750 ?: 0;
const string TEMPLATE750 = string `${A750}-${S750}`;
const int SHIFTED750 = A750 << 2;
const int BITS750 = SHIFTED750 | (B750 & 7) ^ 1;

function run750() returns int {
    string s = string `${F750}${D750}${S750}${LIST750.length()}${MAP750.length()}${TEMPLATE750}${NESTED750.length()}`;
    return s.length() + PICK750 + NEG750 + DEF750 + BITS750;
}

const int A751 = 3;
const int B751 = A751 * 7 + 2;
const int C751 = (B751 - A751) % 5;
const float F751 = <float>B751 / 2.0;
const decimal D751 = 1.5d * 3;
const string S751 = "prefix" + "x";
const boolean FLAG751 = B751 > 10;
const int[] LIST751 = [A751, B751, C751];
const map<int> MAP751 = {a: A751, b: B751};
const map<map<int>> NESTED751 = {x: MAP751, y: {c: C751}};
const int PICK751 = FLAG751 ? A751 : B751;
const int NEG751 = -A751;
const int? MAYBE751 = ();
const int DEF751 = MAYBE751 ?: 0;
const string TEMPLATE751 = string `${A751}-${S751}`;
const int SHIFTED751 = A751 << 2;
const int BITS751 = SHIFTED751 | (B751 & 7) ^ 1;

function run751() returns int {
    string s = string `${F751}${D751}${S751}${LIST751.length()}${MAP751.length()}${TEMPLATE751}${NESTED751.length()}`;
    return s.length() + PICK751 + NEG751 + DEF751 + BITS751;
}

const int A752 = 3;
const int B752 = A752 * 7 + 2;
const int C752 = (B752 - A752) % 5;
const float F752 = <float>B752 / 2.0;
const decimal D752 = 1.5d * 3;
const string S752 = "prefix" + "x";
const boolean FLAG752 = B752 > 10;
const int[] LIST752 = [A752, B752, C752];
const map<int> MAP752 = {a: A752, b: B752};
const map<map<int>> NESTED752 = {x: MAP752, y: {c: C752}};
const int PICK752 = FLAG752 ? A752 : B752;
const int NEG752 = -A752;
const int? MAYBE752 = ();
const int DEF752 = MAYBE752 ?: 0;
const string TEMPLATE752 = string `${A752}-${S752}`;
const int SHIFTED752 = A752 << 2;
const int BITS752 = SHIFTED752 | (B752 & 7) ^ 1;

function run752() returns int {
    string s = string `${F752}${D752}${S752}${LIST752.length()}${MAP752.length()}${TEMPLATE752}${NESTED752.length()}`;
    return s.length() + PICK752 + NEG752 + DEF752 + BITS752;
}

const int A753 = 3;
const int B753 = A753 * 7 + 2;
const int C753 = (B753 - A753) % 5;
const float F753 = <float>B753 / 2.0;
const decimal D753 = 1.5d * 3;
const string S753 = "prefix" + "x";
const boolean FLAG753 = B753 > 10;
const int[] LIST753 = [A753, B753, C753];
const map<int> MAP753 = {a: A753, b: B753};
const map<map<int>> NESTED753 = {x: MAP753, y: {c: C753}};
const int PICK753 = FLAG753 ? A753 : B753;
const int NEG753 = -A753;
const int? MAYBE753 = ();
const int DEF753 = MAYBE753 ?: 0;
const string TEMPLATE753 = string `${A753}-${S753}`;
const int SHIFTED753 = A753 << 2;
const int BITS753 = SHIFTED753 | (B753 & 7) ^ 1;

function run753() returns int {
    string s = string `${F753}${D753}${S753}${LIST753.length()}${MAP753.length()}${TEMPLATE753}${NESTED753.length()}`;
    return s.length() + PICK753 + NEG753 + DEF753 + BITS753;
}

const int A754 = 3;
const int B754 = A754 * 7 + 2;
const int C754 = (B754 - A754) % 5;
const float F754 = <float>B754 / 2.0;
const decimal D754 = 1.5d * 3;
const string S754 = "prefix" + "x";
const boolean FLAG754 = B754 > 10;
const int[] LIST754 = [A754, B754, C754];
const map<int> MAP754 = {a: A754, b: B754};
const map<map<int>> NESTED754 = {x: MAP754, y: {c: C754}};
const int PICK754 = FLAG754 ? A754 : B754;
const int NEG754 = -A754;
const int? MAYBE754 = ();
const int DEF754 = MAYBE754 ?: 0;
const string TEMPLATE754 = string `${A754}-${S754}`;
const int SHIFTED754 = A754 << 2;
const int BITS754 = SHIFTED754 | (B754 & 7) ^ 1;

function run754() returns int {
    string s = string `${F754}${D754}${S754}${LIST754.length()}${MAP754.length()}${TEMPLATE754}${NESTED754.length()}`;
    return s.length() + PICK754 + NEG754 + DEF754 + BITS754;
}

const int A755 = 3;
const int B755 = A755 * 7 + 2;
const int C755 = (B755 - A755) % 5;
const float F755 = <float>B755 / 2.0;
const decimal D755 = 1.5d * 3;
const string S755 = "prefix" + "x";
const boolean FLAG755 = B755 > 10;
const int[] LIST755 = [A755, B755, C755];
const map<int> MAP755 = {a: A755, b: B755};
const map<map<int>> NESTED755 = {x: MAP755, y: {c: C755}};
const int PICK755 = FLAG755 ? A755 : B755;
const int NEG755 = -A755;
const int? MAYBE755 = ();
const int DEF755 = MAYBE755 ?: 0;
const string TEMPLATE755 = string `${A755}-${S755}`;
const int SHIFTED755 = A755 << 2;
const int BITS755 = SHIFTED755 | (B755 & 7) ^ 1;

function run755() returns int {
    string s = string `${F755}${D755}${S755}${LIST755.length()}${MAP755.length()}${TEMPLATE755}${NESTED755.length()}`;
    return s.length() + PICK755 + NEG755 + DEF755 + BITS755;
}

const int A756 = 3;
const int B756 = A756 * 7 + 2;
const int C756 = (B756 - A756) % 5;
const float F756 = <float>B756 / 2.0;
const decimal D756 = 1.5d * 3;
const string S756 = "prefix" + "x";
const boolean FLAG756 = B756 > 10;
const int[] LIST756 = [A756, B756, C756];
const map<int> MAP756 = {a: A756, b: B756};
const map<map<int>> NESTED756 = {x: MAP756, y: {c: C756}};
const int PICK756 = FLAG756 ? A756 : B756;
const int NEG756 = -A756;
const int? MAYBE756 = ();
const int DEF756 = MAYBE756 ?: 0;
const string TEMPLATE756 = string `${A756}-${S756}`;
const int SHIFTED756 = A756 << 2;
const int BITS756 = SHIFTED756 | (B756 & 7) ^ 1;

function run756() returns int {
    string s = string `${F756}${D756}${S756}${LIST756.length()}${MAP756.length()}${TEMPLATE756}${NESTED756.length()}`;
    return s.length() + PICK756 + NEG756 + DEF756 + BITS756;
}

const int A757 = 3;
const int B757 = A757 * 7 + 2;
const int C757 = (B757 - A757) % 5;
const float F757 = <float>B757 / 2.0;
const decimal D757 = 1.5d * 3;
const string S757 = "prefix" + "x";
const boolean FLAG757 = B757 > 10;
const int[] LIST757 = [A757, B757, C757];
const map<int> MAP757 = {a: A757, b: B757};
const map<map<int>> NESTED757 = {x: MAP757, y: {c: C757}};
const int PICK757 = FLAG757 ? A757 : B757;
const int NEG757 = -A757;
const int? MAYBE757 = ();
const int DEF757 = MAYBE757 ?: 0;
const string TEMPLATE757 = string `${A757}-${S757}`;
const int SHIFTED757 = A757 << 2;
const int BITS757 = SHIFTED757 | (B757 & 7) ^ 1;

function run757() returns int {
    string s = string `${F757}${D757}${S757}${LIST757.length()}${MAP757.length()}${TEMPLATE757}${NESTED757.length()}`;
    return s.length() + PICK757 + NEG757 + DEF757 + BITS757;
}

const int A758 = 3;
const int B758 = A758 * 7 + 2;
const int C758 = (B758 - A758) % 5;
const float F758 = <float>B758 / 2.0;
const decimal D758 = 1.5d * 3;
const string S758 = "prefix" + "x";
const boolean FLAG758 = B758 > 10;
const int[] LIST758 = [A758, B758, C758];
const map<int> MAP758 = {a: A758, b: B758};
const map<map<int>> NESTED758 = {x: MAP758, y: {c: C758}};
const int PICK758 = FLAG758 ? A758 : B758;
const int NEG758 = -A758;
const int? MAYBE758 = ();
const int DEF758 = MAYBE758 ?: 0;
const string TEMPLATE758 = string `${A758}-${S758}`;
const int SHIFTED758 = A758 << 2;
const int BITS758 = SHIFTED758 | (B758 & 7) ^ 1;

function run758() returns int {
    string s = string `${F758}${D758}${S758}${LIST758.length()}${MAP758.length()}${TEMPLATE758}${NESTED758.length()}`;
    return s.length() + PICK758 + NEG758 + DEF758 + BITS758;
}

const int A759 = 3;
const int B759 = A759 * 7 + 2;
const int C759 = (B759 - A759) % 5;
const float F759 = <float>B759 / 2.0;
const decimal D759 = 1.5d * 3;
const string S759 = "prefix" + "x";
const boolean FLAG759 = B759 > 10;
const int[] LIST759 = [A759, B759, C759];
const map<int> MAP759 = {a: A759, b: B759};
const map<map<int>> NESTED759 = {x: MAP759, y: {c: C759}};
const int PICK759 = FLAG759 ? A759 : B759;
const int NEG759 = -A759;
const int? MAYBE759 = ();
const int DEF759 = MAYBE759 ?: 0;
const string TEMPLATE759 = string `${A759}-${S759}`;
const int SHIFTED759 = A759 << 2;
const int BITS759 = SHIFTED759 | (B759 & 7) ^ 1;

function run759() returns int {
    string s = string `${F759}${D759}${S759}${LIST759.length()}${MAP759.length()}${TEMPLATE759}${NESTED759.length()}`;
    return s.length() + PICK759 + NEG759 + DEF759 + BITS759;
}

const int A760 = 3;
const int B760 = A760 * 7 + 2;
const int C760 = (B760 - A760) % 5;
const float F760 = <float>B760 / 2.0;
const decimal D760 = 1.5d * 3;
const string S760 = "prefix" + "x";
const boolean FLAG760 = B760 > 10;
const int[] LIST760 = [A760, B760, C760];
const map<int> MAP760 = {a: A760, b: B760};
const map<map<int>> NESTED760 = {x: MAP760, y: {c: C760}};
const int PICK760 = FLAG760 ? A760 : B760;
const int NEG760 = -A760;
const int? MAYBE760 = ();
const int DEF760 = MAYBE760 ?: 0;
const string TEMPLATE760 = string `${A760}-${S760}`;
const int SHIFTED760 = A760 << 2;
const int BITS760 = SHIFTED760 | (B760 & 7) ^ 1;

function run760() returns int {
    string s = string `${F760}${D760}${S760}${LIST760.length()}${MAP760.length()}${TEMPLATE760}${NESTED760.length()}`;
    return s.length() + PICK760 + NEG760 + DEF760 + BITS760;
}

const int A761 = 3;
const int B761 = A761 * 7 + 2;
const int C761 = (B761 - A761) % 5;
const float F761 = <float>B761 / 2.0;
const decimal D761 = 1.5d * 3;
const string S761 = "prefix" + "x";
const boolean FLAG761 = B761 > 10;
const int[] LIST761 = [A761, B761, C761];
const map<int> MAP761 = {a: A761, b: B761};
const map<map<int>> NESTED761 = {x: MAP761, y: {c: C761}};
const int PICK761 = FLAG761 ? A761 : B761;
const int NEG761 = -A761;
const int? MAYBE761 = ();
const int DEF761 = MAYBE761 ?: 0;
const string TEMPLATE761 = string `${A761}-${S761}`;
const int SHIFTED761 = A761 << 2;
const int BITS761 = SHIFTED761 | (B761 & 7) ^ 1;

function run761() returns int {
    string s = string `${F761}${D761}${S761}${LIST761.length()}${MAP761.length()}${TEMPLATE761}${NESTED761.length()}`;
    return s.length() + PICK761 + NEG761 + DEF761 + BITS761;
}

const int A762 = 3;
const int B762 = A762 * 7 + 2;
const int C762 = (B762 - A762) % 5;
const float F762 = <float>B762 / 2.0;
const decimal D762 = 1.5d * 3;
const string S762 = "prefix" + "x";
const boolean FLAG762 = B762 > 10;
const int[] LIST762 = [A762, B762, C762];
const map<int> MAP762 = {a: A762, b: B762};
const map<map<int>> NESTED762 = {x: MAP762, y: {c: C762}};
const int PICK762 = FLAG762 ? A762 : B762;
const int NEG762 = -A762;
const int? MAYBE762 = ();
const int DEF762 = MAYBE762 ?: 0;
const string TEMPLATE762 = string `${A762}-${S762}`;
const int SHIFTED762 = A762 << 2;
const int BITS762 = SHIFTED762 | (B762 & 7) ^ 1;

function run762() returns int {
    string s = string `${F762}${D762}${S762}${LIST762.length()}${MAP762.length()}${TEMPLATE762}${NESTED762.length()}`;
    return s.length() + PICK762 + NEG762 + DEF762 + BITS762;
}

const int A763 = 3;
const int B763 = A763 * 7 + 2;
const int C763 = (B763 - A763) % 5;
const float F763 = <float>B763 / 2.0;
const decimal D763 = 1.5d * 3;
const string S763 = "prefix" + "x";
const boolean FLAG763 = B763 > 10;
const int[] LIST763 = [A763, B763, C763];
const map<int> MAP763 = {a: A763, b: B763};
const map<map<int>> NESTED763 = {x: MAP763, y: {c: C763}};
const int PICK763 = FLAG763 ? A763 : B763;
const int NEG763 = -A763;
const int? MAYBE763 = ();
const int DEF763 = MAYBE763 ?: 0;
const string TEMPLATE763 = string `${A763}-${S763}`;
const int SHIFTED763 = A763 << 2;
const int BITS763 = SHIFTED763 | (B763 & 7) ^ 1;

function run763() returns int {
    string s = string `${F763}${D763}${S763}${LIST763.length()}${MAP763.length()}${TEMPLATE763}${NESTED763.length()}`;
    return s.length() + PICK763 + NEG763 + DEF763 + BITS763;
}

const int A764 = 3;
const int B764 = A764 * 7 + 2;
const int C764 = (B764 - A764) % 5;
const float F764 = <float>B764 / 2.0;
const decimal D764 = 1.5d * 3;
const string S764 = "prefix" + "x";
const boolean FLAG764 = B764 > 10;
const int[] LIST764 = [A764, B764, C764];
const map<int> MAP764 = {a: A764, b: B764};
const map<map<int>> NESTED764 = {x: MAP764, y: {c: C764}};
const int PICK764 = FLAG764 ? A764 : B764;
const int NEG764 = -A764;
const int? MAYBE764 = ();
const int DEF764 = MAYBE764 ?: 0;
const string TEMPLATE764 = string `${A764}-${S764}`;
const int SHIFTED764 = A764 << 2;
const int BITS764 = SHIFTED764 | (B764 & 7) ^ 1;

function run764() returns int {
    string s = string `${F764}${D764}${S764}${LIST764.length()}${MAP764.length()}${TEMPLATE764}${NESTED764.length()}`;
    return s.length() + PICK764 + NEG764 + DEF764 + BITS764;
}

const int A765 = 3;
const int B765 = A765 * 7 + 2;
const int C765 = (B765 - A765) % 5;
const float F765 = <float>B765 / 2.0;
const decimal D765 = 1.5d * 3;
const string S765 = "prefix" + "x";
const boolean FLAG765 = B765 > 10;
const int[] LIST765 = [A765, B765, C765];
const map<int> MAP765 = {a: A765, b: B765};
const map<map<int>> NESTED765 = {x: MAP765, y: {c: C765}};
const int PICK765 = FLAG765 ? A765 : B765;
const int NEG765 = -A765;
const int? MAYBE765 = ();
const int DEF765 = MAYBE765 ?: 0;
const string TEMPLATE765 = string `${A765}-${S765}`;
const int SHIFTED765 = A765 << 2;
const int BITS765 = SHIFTED765 | (B765 & 7) ^ 1;

function run765() returns int {
    string s = string `${F765}${D765}${S765}${LIST765.length()}${MAP765.length()}${TEMPLATE765}${NESTED765.length()}`;
    return s.length() + PICK765 + NEG765 + DEF765 + BITS765;
}

const int A766 = 3;
const int B766 = A766 * 7 + 2;
const int C766 = (B766 - A766) % 5;
const float F766 = <float>B766 / 2.0;
const decimal D766 = 1.5d * 3;
const string S766 = "prefix" + "x";
const boolean FLAG766 = B766 > 10;
const int[] LIST766 = [A766, B766, C766];
const map<int> MAP766 = {a: A766, b: B766};
const map<map<int>> NESTED766 = {x: MAP766, y: {c: C766}};
const int PICK766 = FLAG766 ? A766 : B766;
const int NEG766 = -A766;
const int? MAYBE766 = ();
const int DEF766 = MAYBE766 ?: 0;
const string TEMPLATE766 = string `${A766}-${S766}`;
const int SHIFTED766 = A766 << 2;
const int BITS766 = SHIFTED766 | (B766 & 7) ^ 1;

function run766() returns int {
    string s = string `${F766}${D766}${S766}${LIST766.length()}${MAP766.length()}${TEMPLATE766}${NESTED766.length()}`;
    return s.length() + PICK766 + NEG766 + DEF766 + BITS766;
}

const int A767 = 3;
const int B767 = A767 * 7 + 2;
const int C767 = (B767 - A767) % 5;
const float F767 = <float>B767 / 2.0;
const decimal D767 = 1.5d * 3;
const string S767 = "prefix" + "x";
const boolean FLAG767 = B767 > 10;
const int[] LIST767 = [A767, B767, C767];
const map<int> MAP767 = {a: A767, b: B767};
const map<map<int>> NESTED767 = {x: MAP767, y: {c: C767}};
const int PICK767 = FLAG767 ? A767 : B767;
const int NEG767 = -A767;
const int? MAYBE767 = ();
const int DEF767 = MAYBE767 ?: 0;
const string TEMPLATE767 = string `${A767}-${S767}`;
const int SHIFTED767 = A767 << 2;
const int BITS767 = SHIFTED767 | (B767 & 7) ^ 1;

function run767() returns int {
    string s = string `${F767}${D767}${S767}${LIST767.length()}${MAP767.length()}${TEMPLATE767}${NESTED767.length()}`;
    return s.length() + PICK767 + NEG767 + DEF767 + BITS767;
}

const int A768 = 3;
const int B768 = A768 * 7 + 2;
const int C768 = (B768 - A768) % 5;
const float F768 = <float>B768 / 2.0;
const decimal D768 = 1.5d * 3;
const string S768 = "prefix" + "x";
const boolean FLAG768 = B768 > 10;
const int[] LIST768 = [A768, B768, C768];
const map<int> MAP768 = {a: A768, b: B768};
const map<map<int>> NESTED768 = {x: MAP768, y: {c: C768}};
const int PICK768 = FLAG768 ? A768 : B768;
const int NEG768 = -A768;
const int? MAYBE768 = ();
const int DEF768 = MAYBE768 ?: 0;
const string TEMPLATE768 = string `${A768}-${S768}`;
const int SHIFTED768 = A768 << 2;
const int BITS768 = SHIFTED768 | (B768 & 7) ^ 1;

function run768() returns int {
    string s = string `${F768}${D768}${S768}${LIST768.length()}${MAP768.length()}${TEMPLATE768}${NESTED768.length()}`;
    return s.length() + PICK768 + NEG768 + DEF768 + BITS768;
}

const int A769 = 3;
const int B769 = A769 * 7 + 2;
const int C769 = (B769 - A769) % 5;
const float F769 = <float>B769 / 2.0;
const decimal D769 = 1.5d * 3;
const string S769 = "prefix" + "x";
const boolean FLAG769 = B769 > 10;
const int[] LIST769 = [A769, B769, C769];
const map<int> MAP769 = {a: A769, b: B769};
const map<map<int>> NESTED769 = {x: MAP769, y: {c: C769}};
const int PICK769 = FLAG769 ? A769 : B769;
const int NEG769 = -A769;
const int? MAYBE769 = ();
const int DEF769 = MAYBE769 ?: 0;
const string TEMPLATE769 = string `${A769}-${S769}`;
const int SHIFTED769 = A769 << 2;
const int BITS769 = SHIFTED769 | (B769 & 7) ^ 1;

function run769() returns int {
    string s = string `${F769}${D769}${S769}${LIST769.length()}${MAP769.length()}${TEMPLATE769}${NESTED769.length()}`;
    return s.length() + PICK769 + NEG769 + DEF769 + BITS769;
}

const int A770 = 3;
const int B770 = A770 * 7 + 2;
const int C770 = (B770 - A770) % 5;
const float F770 = <float>B770 / 2.0;
const decimal D770 = 1.5d * 3;
const string S770 = "prefix" + "x";
const boolean FLAG770 = B770 > 10;
const int[] LIST770 = [A770, B770, C770];
const map<int> MAP770 = {a: A770, b: B770};
const map<map<int>> NESTED770 = {x: MAP770, y: {c: C770}};
const int PICK770 = FLAG770 ? A770 : B770;
const int NEG770 = -A770;
const int? MAYBE770 = ();
const int DEF770 = MAYBE770 ?: 0;
const string TEMPLATE770 = string `${A770}-${S770}`;
const int SHIFTED770 = A770 << 2;
const int BITS770 = SHIFTED770 | (B770 & 7) ^ 1;

function run770() returns int {
    string s = string `${F770}${D770}${S770}${LIST770.length()}${MAP770.length()}${TEMPLATE770}${NESTED770.length()}`;
    return s.length() + PICK770 + NEG770 + DEF770 + BITS770;
}

const int A771 = 3;
const int B771 = A771 * 7 + 2;
const int C771 = (B771 - A771) % 5;
const float F771 = <float>B771 / 2.0;
const decimal D771 = 1.5d * 3;
const string S771 = "prefix" + "x";
const boolean FLAG771 = B771 > 10;
const int[] LIST771 = [A771, B771, C771];
const map<int> MAP771 = {a: A771, b: B771};
const map<map<int>> NESTED771 = {x: MAP771, y: {c: C771}};
const int PICK771 = FLAG771 ? A771 : B771;
const int NEG771 = -A771;
const int? MAYBE771 = ();
const int DEF771 = MAYBE771 ?: 0;
const string TEMPLATE771 = string `${A771}-${S771}`;
const int SHIFTED771 = A771 << 2;
const int BITS771 = SHIFTED771 | (B771 & 7) ^ 1;

function run771() returns int {
    string s = string `${F771}${D771}${S771}${LIST771.length()}${MAP771.length()}${TEMPLATE771}${NESTED771.length()}`;
    return s.length() + PICK771 + NEG771 + DEF771 + BITS771;
}

const int A772 = 3;
const int B772 = A772 * 7 + 2;
const int C772 = (B772 - A772) % 5;
const float F772 = <float>B772 / 2.0;
const decimal D772 = 1.5d * 3;
const string S772 = "prefix" + "x";
const boolean FLAG772 = B772 > 10;
const int[] LIST772 = [A772, B772, C772];
const map<int> MAP772 = {a: A772, b: B772};
const map<map<int>> NESTED772 = {x: MAP772, y: {c: C772}};
const int PICK772 = FLAG772 ? A772 : B772;
const int NEG772 = -A772;
const int? MAYBE772 = ();
const int DEF772 = MAYBE772 ?: 0;
const string TEMPLATE772 = string `${A772}-${S772}`;
const int SHIFTED772 = A772 << 2;
const int BITS772 = SHIFTED772 | (B772 & 7) ^ 1;

function run772() returns int {
    string s = string `${F772}${D772}${S772}${LIST772.length()}${MAP772.length()}${TEMPLATE772}${NESTED772.length()}`;
    return s.length() + PICK772 + NEG772 + DEF772 + BITS772;
}

const int A773 = 3;
const int B773 = A773 * 7 + 2;
const int C773 = (B773 - A773) % 5;
const float F773 = <float>B773 / 2.0;
const decimal D773 = 1.5d * 3;
const string S773 = "prefix" + "x";
const boolean FLAG773 = B773 > 10;
const int[] LIST773 = [A773, B773, C773];
const map<int> MAP773 = {a: A773, b: B773};
const map<map<int>> NESTED773 = {x: MAP773, y: {c: C773}};
const int PICK773 = FLAG773 ? A773 : B773;
const int NEG773 = -A773;
const int? MAYBE773 = ();
const int DEF773 = MAYBE773 ?: 0;
const string TEMPLATE773 = string `${A773}-${S773}`;
const int SHIFTED773 = A773 << 2;
const int BITS773 = SHIFTED773 | (B773 & 7) ^ 1;

function run773() returns int {
    string s = string `${F773}${D773}${S773}${LIST773.length()}${MAP773.length()}${TEMPLATE773}${NESTED773.length()}`;
    return s.length() + PICK773 + NEG773 + DEF773 + BITS773;
}

const int A774 = 3;
const int B774 = A774 * 7 + 2;
const int C774 = (B774 - A774) % 5;
const float F774 = <float>B774 / 2.0;
const decimal D774 = 1.5d * 3;
const string S774 = "prefix" + "x";
const boolean FLAG774 = B774 > 10;
const int[] LIST774 = [A774, B774, C774];
const map<int> MAP774 = {a: A774, b: B774};
const map<map<int>> NESTED774 = {x: MAP774, y: {c: C774}};
const int PICK774 = FLAG774 ? A774 : B774;
const int NEG774 = -A774;
const int? MAYBE774 = ();
const int DEF774 = MAYBE774 ?: 0;
const string TEMPLATE774 = string `${A774}-${S774}`;
const int SHIFTED774 = A774 << 2;
const int BITS774 = SHIFTED774 | (B774 & 7) ^ 1;

function run774() returns int {
    string s = string `${F774}${D774}${S774}${LIST774.length()}${MAP774.length()}${TEMPLATE774}${NESTED774.length()}`;
    return s.length() + PICK774 + NEG774 + DEF774 + BITS774;
}

const int A775 = 3;
const int B775 = A775 * 7 + 2;
const int C775 = (B775 - A775) % 5;
const float F775 = <float>B775 / 2.0;
const decimal D775 = 1.5d * 3;
const string S775 = "prefix" + "x";
const boolean FLAG775 = B775 > 10;
const int[] LIST775 = [A775, B775, C775];
const map<int> MAP775 = {a: A775, b: B775};
const map<map<int>> NESTED775 = {x: MAP775, y: {c: C775}};
const int PICK775 = FLAG775 ? A775 : B775;
const int NEG775 = -A775;
const int? MAYBE775 = ();
const int DEF775 = MAYBE775 ?: 0;
const string TEMPLATE775 = string `${A775}-${S775}`;
const int SHIFTED775 = A775 << 2;
const int BITS775 = SHIFTED775 | (B775 & 7) ^ 1;

function run775() returns int {
    string s = string `${F775}${D775}${S775}${LIST775.length()}${MAP775.length()}${TEMPLATE775}${NESTED775.length()}`;
    return s.length() + PICK775 + NEG775 + DEF775 + BITS775;
}

const int A776 = 3;
const int B776 = A776 * 7 + 2;
const int C776 = (B776 - A776) % 5;
const float F776 = <float>B776 / 2.0;
const decimal D776 = 1.5d * 3;
const string S776 = "prefix" + "x";
const boolean FLAG776 = B776 > 10;
const int[] LIST776 = [A776, B776, C776];
const map<int> MAP776 = {a: A776, b: B776};
const map<map<int>> NESTED776 = {x: MAP776, y: {c: C776}};
const int PICK776 = FLAG776 ? A776 : B776;
const int NEG776 = -A776;
const int? MAYBE776 = ();
const int DEF776 = MAYBE776 ?: 0;
const string TEMPLATE776 = string `${A776}-${S776}`;
const int SHIFTED776 = A776 << 2;
const int BITS776 = SHIFTED776 | (B776 & 7) ^ 1;

function run776() returns int {
    string s = string `${F776}${D776}${S776}${LIST776.length()}${MAP776.length()}${TEMPLATE776}${NESTED776.length()}`;
    return s.length() + PICK776 + NEG776 + DEF776 + BITS776;
}

const int A777 = 3;
const int B777 = A777 * 7 + 2;
const int C777 = (B777 - A777) % 5;
const float F777 = <float>B777 / 2.0;
const decimal D777 = 1.5d * 3;
const string S777 = "prefix" + "x";
const boolean FLAG777 = B777 > 10;
const int[] LIST777 = [A777, B777, C777];
const map<int> MAP777 = {a: A777, b: B777};
const map<map<int>> NESTED777 = {x: MAP777, y: {c: C777}};
const int PICK777 = FLAG777 ? A777 : B777;
const int NEG777 = -A777;
const int? MAYBE777 = ();
const int DEF777 = MAYBE777 ?: 0;
const string TEMPLATE777 = string `${A777}-${S777}`;
const int SHIFTED777 = A777 << 2;
const int BITS777 = SHIFTED777 | (B777 & 7) ^ 1;

function run777() returns int {
    string s = string `${F777}${D777}${S777}${LIST777.length()}${MAP777.length()}${TEMPLATE777}${NESTED777.length()}`;
    return s.length() + PICK777 + NEG777 + DEF777 + BITS777;
}

const int A778 = 3;
const int B778 = A778 * 7 + 2;
const int C778 = (B778 - A778) % 5;
const float F778 = <float>B778 / 2.0;
const decimal D778 = 1.5d * 3;
const string S778 = "prefix" + "x";
const boolean FLAG778 = B778 > 10;
const int[] LIST778 = [A778, B778, C778];
const map<int> MAP778 = {a: A778, b: B778};
const map<map<int>> NESTED778 = {x: MAP778, y: {c: C778}};
const int PICK778 = FLAG778 ? A778 : B778;
const int NEG778 = -A778;
const int? MAYBE778 = ();
const int DEF778 = MAYBE778 ?: 0;
const string TEMPLATE778 = string `${A778}-${S778}`;
const int SHIFTED778 = A778 << 2;
const int BITS778 = SHIFTED778 | (B778 & 7) ^ 1;

function run778() returns int {
    string s = string `${F778}${D778}${S778}${LIST778.length()}${MAP778.length()}${TEMPLATE778}${NESTED778.length()}`;
    return s.length() + PICK778 + NEG778 + DEF778 + BITS778;
}

const int A779 = 3;
const int B779 = A779 * 7 + 2;
const int C779 = (B779 - A779) % 5;
const float F779 = <float>B779 / 2.0;
const decimal D779 = 1.5d * 3;
const string S779 = "prefix" + "x";
const boolean FLAG779 = B779 > 10;
const int[] LIST779 = [A779, B779, C779];
const map<int> MAP779 = {a: A779, b: B779};
const map<map<int>> NESTED779 = {x: MAP779, y: {c: C779}};
const int PICK779 = FLAG779 ? A779 : B779;
const int NEG779 = -A779;
const int? MAYBE779 = ();
const int DEF779 = MAYBE779 ?: 0;
const string TEMPLATE779 = string `${A779}-${S779}`;
const int SHIFTED779 = A779 << 2;
const int BITS779 = SHIFTED779 | (B779 & 7) ^ 1;

function run779() returns int {
    string s = string `${F779}${D779}${S779}${LIST779.length()}${MAP779.length()}${TEMPLATE779}${NESTED779.length()}`;
    return s.length() + PICK779 + NEG779 + DEF779 + BITS779;
}

const int A780 = 3;
const int B780 = A780 * 7 + 2;
const int C780 = (B780 - A780) % 5;
const float F780 = <float>B780 / 2.0;
const decimal D780 = 1.5d * 3;
const string S780 = "prefix" + "x";
const boolean FLAG780 = B780 > 10;
const int[] LIST780 = [A780, B780, C780];
const map<int> MAP780 = {a: A780, b: B780};
const map<map<int>> NESTED780 = {x: MAP780, y: {c: C780}};
const int PICK780 = FLAG780 ? A780 : B780;
const int NEG780 = -A780;
const int? MAYBE780 = ();
const int DEF780 = MAYBE780 ?: 0;
const string TEMPLATE780 = string `${A780}-${S780}`;
const int SHIFTED780 = A780 << 2;
const int BITS780 = SHIFTED780 | (B780 & 7) ^ 1;

function run780() returns int {
    string s = string `${F780}${D780}${S780}${LIST780.length()}${MAP780.length()}${TEMPLATE780}${NESTED780.length()}`;
    return s.length() + PICK780 + NEG780 + DEF780 + BITS780;
}

const int A781 = 3;
const int B781 = A781 * 7 + 2;
const int C781 = (B781 - A781) % 5;
const float F781 = <float>B781 / 2.0;
const decimal D781 = 1.5d * 3;
const string S781 = "prefix" + "x";
const boolean FLAG781 = B781 > 10;
const int[] LIST781 = [A781, B781, C781];
const map<int> MAP781 = {a: A781, b: B781};
const map<map<int>> NESTED781 = {x: MAP781, y: {c: C781}};
const int PICK781 = FLAG781 ? A781 : B781;
const int NEG781 = -A781;
const int? MAYBE781 = ();
const int DEF781 = MAYBE781 ?: 0;
const string TEMPLATE781 = string `${A781}-${S781}`;
const int SHIFTED781 = A781 << 2;
const int BITS781 = SHIFTED781 | (B781 & 7) ^ 1;

function run781() returns int {
    string s = string `${F781}${D781}${S781}${LIST781.length()}${MAP781.length()}${TEMPLATE781}${NESTED781.length()}`;
    return s.length() + PICK781 + NEG781 + DEF781 + BITS781;
}

const int A782 = 3;
const int B782 = A782 * 7 + 2;
const int C782 = (B782 - A782) % 5;
const float F782 = <float>B782 / 2.0;
const decimal D782 = 1.5d * 3;
const string S782 = "prefix" + "x";
const boolean FLAG782 = B782 > 10;
const int[] LIST782 = [A782, B782, C782];
const map<int> MAP782 = {a: A782, b: B782};
const map<map<int>> NESTED782 = {x: MAP782, y: {c: C782}};
const int PICK782 = FLAG782 ? A782 : B782;
const int NEG782 = -A782;
const int? MAYBE782 = ();
const int DEF782 = MAYBE782 ?: 0;
const string TEMPLATE782 = string `${A782}-${S782}`;
const int SHIFTED782 = A782 << 2;
const int BITS782 = SHIFTED782 | (B782 & 7) ^ 1;

function run782() returns int {
    string s = string `${F782}${D782}${S782}${LIST782.length()}${MAP782.length()}${TEMPLATE782}${NESTED782.length()}`;
    return s.length() + PICK782 + NEG782 + DEF782 + BITS782;
}

const int A783 = 3;
const int B783 = A783 * 7 + 2;
const int C783 = (B783 - A783) % 5;
const float F783 = <float>B783 / 2.0;
const decimal D783 = 1.5d * 3;
const string S783 = "prefix" + "x";
const boolean FLAG783 = B783 > 10;
const int[] LIST783 = [A783, B783, C783];
const map<int> MAP783 = {a: A783, b: B783};
const map<map<int>> NESTED783 = {x: MAP783, y: {c: C783}};
const int PICK783 = FLAG783 ? A783 : B783;
const int NEG783 = -A783;
const int? MAYBE783 = ();
const int DEF783 = MAYBE783 ?: 0;
const string TEMPLATE783 = string `${A783}-${S783}`;
const int SHIFTED783 = A783 << 2;
const int BITS783 = SHIFTED783 | (B783 & 7) ^ 1;

function run783() returns int {
    string s = string `${F783}${D783}${S783}${LIST783.length()}${MAP783.length()}${TEMPLATE783}${NESTED783.length()}`;
    return s.length() + PICK783 + NEG783 + DEF783 + BITS783;
}

const int A784 = 3;
const int B784 = A784 * 7 + 2;
const int C784 = (B784 - A784) % 5;
const float F784 = <float>B784 / 2.0;
const decimal D784 = 1.5d * 3;
const string S784 = "prefix" + "x";
const boolean FLAG784 = B784 > 10;
const int[] LIST784 = [A784, B784, C784];
const map<int> MAP784 = {a: A784, b: B784};
const map<map<int>> NESTED784 = {x: MAP784, y: {c: C784}};
const int PICK784 = FLAG784 ? A784 : B784;
const int NEG784 = -A784;
const int? MAYBE784 = ();
const int DEF784 = MAYBE784 ?: 0;
const string TEMPLATE784 = string `${A784}-${S784}`;
const int SHIFTED784 = A784 << 2;
const int BITS784 = SHIFTED784 | (B784 & 7) ^ 1;

function run784() returns int {
    string s = string `${F784}${D784}${S784}${LIST784.length()}${MAP784.length()}${TEMPLATE784}${NESTED784.length()}`;
    return s.length() + PICK784 + NEG784 + DEF784 + BITS784;
}

const int A785 = 3;
const int B785 = A785 * 7 + 2;
const int C785 = (B785 - A785) % 5;
const float F785 = <float>B785 / 2.0;
const decimal D785 = 1.5d * 3;
const string S785 = "prefix" + "x";
const boolean FLAG785 = B785 > 10;
const int[] LIST785 = [A785, B785, C785];
const map<int> MAP785 = {a: A785, b: B785};
const map<map<int>> NESTED785 = {x: MAP785, y: {c: C785}};
const int PICK785 = FLAG785 ? A785 : B785;
const int NEG785 = -A785;
const int? MAYBE785 = ();
const int DEF785 = MAYBE785 ?: 0;
const string TEMPLATE785 = string `${A785}-${S785}`;
const int SHIFTED785 = A785 << 2;
const int BITS785 = SHIFTED785 | (B785 & 7) ^ 1;

function run785() returns int {
    string s = string `${F785}${D785}${S785}${LIST785.length()}${MAP785.length()}${TEMPLATE785}${NESTED785.length()}`;
    return s.length() + PICK785 + NEG785 + DEF785 + BITS785;
}

const int A786 = 3;
const int B786 = A786 * 7 + 2;
const int C786 = (B786 - A786) % 5;
const float F786 = <float>B786 / 2.0;
const decimal D786 = 1.5d * 3;
const string S786 = "prefix" + "x";
const boolean FLAG786 = B786 > 10;
const int[] LIST786 = [A786, B786, C786];
const map<int> MAP786 = {a: A786, b: B786};
const map<map<int>> NESTED786 = {x: MAP786, y: {c: C786}};
const int PICK786 = FLAG786 ? A786 : B786;
const int NEG786 = -A786;
const int? MAYBE786 = ();
const int DEF786 = MAYBE786 ?: 0;
const string TEMPLATE786 = string `${A786}-${S786}`;
const int SHIFTED786 = A786 << 2;
const int BITS786 = SHIFTED786 | (B786 & 7) ^ 1;

function run786() returns int {
    string s = string `${F786}${D786}${S786}${LIST786.length()}${MAP786.length()}${TEMPLATE786}${NESTED786.length()}`;
    return s.length() + PICK786 + NEG786 + DEF786 + BITS786;
}

const int A787 = 3;
const int B787 = A787 * 7 + 2;
const int C787 = (B787 - A787) % 5;
const float F787 = <float>B787 / 2.0;
const decimal D787 = 1.5d * 3;
const string S787 = "prefix" + "x";
const boolean FLAG787 = B787 > 10;
const int[] LIST787 = [A787, B787, C787];
const map<int> MAP787 = {a: A787, b: B787};
const map<map<int>> NESTED787 = {x: MAP787, y: {c: C787}};
const int PICK787 = FLAG787 ? A787 : B787;
const int NEG787 = -A787;
const int? MAYBE787 = ();
const int DEF787 = MAYBE787 ?: 0;
const string TEMPLATE787 = string `${A787}-${S787}`;
const int SHIFTED787 = A787 << 2;
const int BITS787 = SHIFTED787 | (B787 & 7) ^ 1;

function run787() returns int {
    string s = string `${F787}${D787}${S787}${LIST787.length()}${MAP787.length()}${TEMPLATE787}${NESTED787.length()}`;
    return s.length() + PICK787 + NEG787 + DEF787 + BITS787;
}

const int A788 = 3;
const int B788 = A788 * 7 + 2;
const int C788 = (B788 - A788) % 5;
const float F788 = <float>B788 / 2.0;
const decimal D788 = 1.5d * 3;
const string S788 = "prefix" + "x";
const boolean FLAG788 = B788 > 10;
const int[] LIST788 = [A788, B788, C788];
const map<int> MAP788 = {a: A788, b: B788};
const map<map<int>> NESTED788 = {x: MAP788, y: {c: C788}};
const int PICK788 = FLAG788 ? A788 : B788;
const int NEG788 = -A788;
const int? MAYBE788 = ();
const int DEF788 = MAYBE788 ?: 0;
const string TEMPLATE788 = string `${A788}-${S788}`;
const int SHIFTED788 = A788 << 2;
const int BITS788 = SHIFTED788 | (B788 & 7) ^ 1;

function run788() returns int {
    string s = string `${F788}${D788}${S788}${LIST788.length()}${MAP788.length()}${TEMPLATE788}${NESTED788.length()}`;
    return s.length() + PICK788 + NEG788 + DEF788 + BITS788;
}

const int A789 = 3;
const int B789 = A789 * 7 + 2;
const int C789 = (B789 - A789) % 5;
const float F789 = <float>B789 / 2.0;
const decimal D789 = 1.5d * 3;
const string S789 = "prefix" + "x";
const boolean FLAG789 = B789 > 10;
const int[] LIST789 = [A789, B789, C789];
const map<int> MAP789 = {a: A789, b: B789};
const map<map<int>> NESTED789 = {x: MAP789, y: {c: C789}};
const int PICK789 = FLAG789 ? A789 : B789;
const int NEG789 = -A789;
const int? MAYBE789 = ();
const int DEF789 = MAYBE789 ?: 0;
const string TEMPLATE789 = string `${A789}-${S789}`;
const int SHIFTED789 = A789 << 2;
const int BITS789 = SHIFTED789 | (B789 & 7) ^ 1;

function run789() returns int {
    string s = string `${F789}${D789}${S789}${LIST789.length()}${MAP789.length()}${TEMPLATE789}${NESTED789.length()}`;
    return s.length() + PICK789 + NEG789 + DEF789 + BITS789;
}

const int A790 = 3;
const int B790 = A790 * 7 + 2;
const int C790 = (B790 - A790) % 5;
const float F790 = <float>B790 / 2.0;
const decimal D790 = 1.5d * 3;
const string S790 = "prefix" + "x";
const boolean FLAG790 = B790 > 10;
const int[] LIST790 = [A790, B790, C790];
const map<int> MAP790 = {a: A790, b: B790};
const map<map<int>> NESTED790 = {x: MAP790, y: {c: C790}};
const int PICK790 = FLAG790 ? A790 : B790;
const int NEG790 = -A790;
const int? MAYBE790 = ();
const int DEF790 = MAYBE790 ?: 0;
const string TEMPLATE790 = string `${A790}-${S790}`;
const int SHIFTED790 = A790 << 2;
const int BITS790 = SHIFTED790 | (B790 & 7) ^ 1;

function run790() returns int {
    string s = string `${F790}${D790}${S790}${LIST790.length()}${MAP790.length()}${TEMPLATE790}${NESTED790.length()}`;
    return s.length() + PICK790 + NEG790 + DEF790 + BITS790;
}

const int A791 = 3;
const int B791 = A791 * 7 + 2;
const int C791 = (B791 - A791) % 5;
const float F791 = <float>B791 / 2.0;
const decimal D791 = 1.5d * 3;
const string S791 = "prefix" + "x";
const boolean FLAG791 = B791 > 10;
const int[] LIST791 = [A791, B791, C791];
const map<int> MAP791 = {a: A791, b: B791};
const map<map<int>> NESTED791 = {x: MAP791, y: {c: C791}};
const int PICK791 = FLAG791 ? A791 : B791;
const int NEG791 = -A791;
const int? MAYBE791 = ();
const int DEF791 = MAYBE791 ?: 0;
const string TEMPLATE791 = string `${A791}-${S791}`;
const int SHIFTED791 = A791 << 2;
const int BITS791 = SHIFTED791 | (B791 & 7) ^ 1;

function run791() returns int {
    string s = string `${F791}${D791}${S791}${LIST791.length()}${MAP791.length()}${TEMPLATE791}${NESTED791.length()}`;
    return s.length() + PICK791 + NEG791 + DEF791 + BITS791;
}

const int A792 = 3;
const int B792 = A792 * 7 + 2;
const int C792 = (B792 - A792) % 5;
const float F792 = <float>B792 / 2.0;
const decimal D792 = 1.5d * 3;
const string S792 = "prefix" + "x";
const boolean FLAG792 = B792 > 10;
const int[] LIST792 = [A792, B792, C792];
const map<int> MAP792 = {a: A792, b: B792};
const map<map<int>> NESTED792 = {x: MAP792, y: {c: C792}};
const int PICK792 = FLAG792 ? A792 : B792;
const int NEG792 = -A792;
const int? MAYBE792 = ();
const int DEF792 = MAYBE792 ?: 0;
const string TEMPLATE792 = string `${A792}-${S792}`;
const int SHIFTED792 = A792 << 2;
const int BITS792 = SHIFTED792 | (B792 & 7) ^ 1;

function run792() returns int {
    string s = string `${F792}${D792}${S792}${LIST792.length()}${MAP792.length()}${TEMPLATE792}${NESTED792.length()}`;
    return s.length() + PICK792 + NEG792 + DEF792 + BITS792;
}

const int A793 = 3;
const int B793 = A793 * 7 + 2;
const int C793 = (B793 - A793) % 5;
const float F793 = <float>B793 / 2.0;
const decimal D793 = 1.5d * 3;
const string S793 = "prefix" + "x";
const boolean FLAG793 = B793 > 10;
const int[] LIST793 = [A793, B793, C793];
const map<int> MAP793 = {a: A793, b: B793};
const map<map<int>> NESTED793 = {x: MAP793, y: {c: C793}};
const int PICK793 = FLAG793 ? A793 : B793;
const int NEG793 = -A793;
const int? MAYBE793 = ();
const int DEF793 = MAYBE793 ?: 0;
const string TEMPLATE793 = string `${A793}-${S793}`;
const int SHIFTED793 = A793 << 2;
const int BITS793 = SHIFTED793 | (B793 & 7) ^ 1;

function run793() returns int {
    string s = string `${F793}${D793}${S793}${LIST793.length()}${MAP793.length()}${TEMPLATE793}${NESTED793.length()}`;
    return s.length() + PICK793 + NEG793 + DEF793 + BITS793;
}

const int A794 = 3;
const int B794 = A794 * 7 + 2;
const int C794 = (B794 - A794) % 5;
const float F794 = <float>B794 / 2.0;
const decimal D794 = 1.5d * 3;
const string S794 = "prefix" + "x";
const boolean FLAG794 = B794 > 10;
const int[] LIST794 = [A794, B794, C794];
const map<int> MAP794 = {a: A794, b: B794};
const map<map<int>> NESTED794 = {x: MAP794, y: {c: C794}};
const int PICK794 = FLAG794 ? A794 : B794;
const int NEG794 = -A794;
const int? MAYBE794 = ();
const int DEF794 = MAYBE794 ?: 0;
const string TEMPLATE794 = string `${A794}-${S794}`;
const int SHIFTED794 = A794 << 2;
const int BITS794 = SHIFTED794 | (B794 & 7) ^ 1;

function run794() returns int {
    string s = string `${F794}${D794}${S794}${LIST794.length()}${MAP794.length()}${TEMPLATE794}${NESTED794.length()}`;
    return s.length() + PICK794 + NEG794 + DEF794 + BITS794;
}

const int A795 = 3;
const int B795 = A795 * 7 + 2;
const int C795 = (B795 - A795) % 5;
const float F795 = <float>B795 / 2.0;
const decimal D795 = 1.5d * 3;
const string S795 = "prefix" + "x";
const boolean FLAG795 = B795 > 10;
const int[] LIST795 = [A795, B795, C795];
const map<int> MAP795 = {a: A795, b: B795};
const map<map<int>> NESTED795 = {x: MAP795, y: {c: C795}};
const int PICK795 = FLAG795 ? A795 : B795;
const int NEG795 = -A795;
const int? MAYBE795 = ();
const int DEF795 = MAYBE795 ?: 0;
const string TEMPLATE795 = string `${A795}-${S795}`;
const int SHIFTED795 = A795 << 2;
const int BITS795 = SHIFTED795 | (B795 & 7) ^ 1;

function run795() returns int {
    string s = string `${F795}${D795}${S795}${LIST795.length()}${MAP795.length()}${TEMPLATE795}${NESTED795.length()}`;
    return s.length() + PICK795 + NEG795 + DEF795 + BITS795;
}

const int A796 = 3;
const int B796 = A796 * 7 + 2;
const int C796 = (B796 - A796) % 5;
const float F796 = <float>B796 / 2.0;
const decimal D796 = 1.5d * 3;
const string S796 = "prefix" + "x";
const boolean FLAG796 = B796 > 10;
const int[] LIST796 = [A796, B796, C796];
const map<int> MAP796 = {a: A796, b: B796};
const map<map<int>> NESTED796 = {x: MAP796, y: {c: C796}};
const int PICK796 = FLAG796 ? A796 : B796;
const int NEG796 = -A796;
const int? MAYBE796 = ();
const int DEF796 = MAYBE796 ?: 0;
const string TEMPLATE796 = string `${A796}-${S796}`;
const int SHIFTED796 = A796 << 2;
const int BITS796 = SHIFTED796 | (B796 & 7) ^ 1;

function run796() returns int {
    string s = string `${F796}${D796}${S796}${LIST796.length()}${MAP796.length()}${TEMPLATE796}${NESTED796.length()}`;
    return s.length() + PICK796 + NEG796 + DEF796 + BITS796;
}

const int A797 = 3;
const int B797 = A797 * 7 + 2;
const int C797 = (B797 - A797) % 5;
const float F797 = <float>B797 / 2.0;
const decimal D797 = 1.5d * 3;
const string S797 = "prefix" + "x";
const boolean FLAG797 = B797 > 10;
const int[] LIST797 = [A797, B797, C797];
const map<int> MAP797 = {a: A797, b: B797};
const map<map<int>> NESTED797 = {x: MAP797, y: {c: C797}};
const int PICK797 = FLAG797 ? A797 : B797;
const int NEG797 = -A797;
const int? MAYBE797 = ();
const int DEF797 = MAYBE797 ?: 0;
const string TEMPLATE797 = string `${A797}-${S797}`;
const int SHIFTED797 = A797 << 2;
const int BITS797 = SHIFTED797 | (B797 & 7) ^ 1;

function run797() returns int {
    string s = string `${F797}${D797}${S797}${LIST797.length()}${MAP797.length()}${TEMPLATE797}${NESTED797.length()}`;
    return s.length() + PICK797 + NEG797 + DEF797 + BITS797;
}

const int A798 = 3;
const int B798 = A798 * 7 + 2;
const int C798 = (B798 - A798) % 5;
const float F798 = <float>B798 / 2.0;
const decimal D798 = 1.5d * 3;
const string S798 = "prefix" + "x";
const boolean FLAG798 = B798 > 10;
const int[] LIST798 = [A798, B798, C798];
const map<int> MAP798 = {a: A798, b: B798};
const map<map<int>> NESTED798 = {x: MAP798, y: {c: C798}};
const int PICK798 = FLAG798 ? A798 : B798;
const int NEG798 = -A798;
const int? MAYBE798 = ();
const int DEF798 = MAYBE798 ?: 0;
const string TEMPLATE798 = string `${A798}-${S798}`;
const int SHIFTED798 = A798 << 2;
const int BITS798 = SHIFTED798 | (B798 & 7) ^ 1;

function run798() returns int {
    string s = string `${F798}${D798}${S798}${LIST798.length()}${MAP798.length()}${TEMPLATE798}${NESTED798.length()}`;
    return s.length() + PICK798 + NEG798 + DEF798 + BITS798;
}

const int A799 = 3;
const int B799 = A799 * 7 + 2;
const int C799 = (B799 - A799) % 5;
const float F799 = <float>B799 / 2.0;
const decimal D799 = 1.5d * 3;
const string S799 = "prefix" + "x";
const boolean FLAG799 = B799 > 10;
const int[] LIST799 = [A799, B799, C799];
const map<int> MAP799 = {a: A799, b: B799};
const map<map<int>> NESTED799 = {x: MAP799, y: {c: C799}};
const int PICK799 = FLAG799 ? A799 : B799;
const int NEG799 = -A799;
const int? MAYBE799 = ();
const int DEF799 = MAYBE799 ?: 0;
const string TEMPLATE799 = string `${A799}-${S799}`;
const int SHIFTED799 = A799 << 2;
const int BITS799 = SHIFTED799 | (B799 & 7) ^ 1;

function run799() returns int {
    string s = string `${F799}${D799}${S799}${LIST799.length()}${MAP799.length()}${TEMPLATE799}${NESTED799.length()}`;
    return s.length() + PICK799 + NEG799 + DEF799 + BITS799;
}

const int A800 = 3;
const int B800 = A800 * 7 + 2;
const int C800 = (B800 - A800) % 5;
const float F800 = <float>B800 / 2.0;
const decimal D800 = 1.5d * 3;
const string S800 = "prefix" + "x";
const boolean FLAG800 = B800 > 10;
const int[] LIST800 = [A800, B800, C800];
const map<int> MAP800 = {a: A800, b: B800};
const map<map<int>> NESTED800 = {x: MAP800, y: {c: C800}};
const int PICK800 = FLAG800 ? A800 : B800;
const int NEG800 = -A800;
const int? MAYBE800 = ();
const int DEF800 = MAYBE800 ?: 0;
const string TEMPLATE800 = string `${A800}-${S800}`;
const int SHIFTED800 = A800 << 2;
const int BITS800 = SHIFTED800 | (B800 & 7) ^ 1;

function run800() returns int {
    string s = string `${F800}${D800}${S800}${LIST800.length()}${MAP800.length()}${TEMPLATE800}${NESTED800.length()}`;
    return s.length() + PICK800 + NEG800 + DEF800 + BITS800;
}

const int A801 = 3;
const int B801 = A801 * 7 + 2;
const int C801 = (B801 - A801) % 5;
const float F801 = <float>B801 / 2.0;
const decimal D801 = 1.5d * 3;
const string S801 = "prefix" + "x";
const boolean FLAG801 = B801 > 10;
const int[] LIST801 = [A801, B801, C801];
const map<int> MAP801 = {a: A801, b: B801};
const map<map<int>> NESTED801 = {x: MAP801, y: {c: C801}};
const int PICK801 = FLAG801 ? A801 : B801;
const int NEG801 = -A801;
const int? MAYBE801 = ();
const int DEF801 = MAYBE801 ?: 0;
const string TEMPLATE801 = string `${A801}-${S801}`;
const int SHIFTED801 = A801 << 2;
const int BITS801 = SHIFTED801 | (B801 & 7) ^ 1;

function run801() returns int {
    string s = string `${F801}${D801}${S801}${LIST801.length()}${MAP801.length()}${TEMPLATE801}${NESTED801.length()}`;
    return s.length() + PICK801 + NEG801 + DEF801 + BITS801;
}

const int A802 = 3;
const int B802 = A802 * 7 + 2;
const int C802 = (B802 - A802) % 5;
const float F802 = <float>B802 / 2.0;
const decimal D802 = 1.5d * 3;
const string S802 = "prefix" + "x";
const boolean FLAG802 = B802 > 10;
const int[] LIST802 = [A802, B802, C802];
const map<int> MAP802 = {a: A802, b: B802};
const map<map<int>> NESTED802 = {x: MAP802, y: {c: C802}};
const int PICK802 = FLAG802 ? A802 : B802;
const int NEG802 = -A802;
const int? MAYBE802 = ();
const int DEF802 = MAYBE802 ?: 0;
const string TEMPLATE802 = string `${A802}-${S802}`;
const int SHIFTED802 = A802 << 2;
const int BITS802 = SHIFTED802 | (B802 & 7) ^ 1;

function run802() returns int {
    string s = string `${F802}${D802}${S802}${LIST802.length()}${MAP802.length()}${TEMPLATE802}${NESTED802.length()}`;
    return s.length() + PICK802 + NEG802 + DEF802 + BITS802;
}

const int A803 = 3;
const int B803 = A803 * 7 + 2;
const int C803 = (B803 - A803) % 5;
const float F803 = <float>B803 / 2.0;
const decimal D803 = 1.5d * 3;
const string S803 = "prefix" + "x";
const boolean FLAG803 = B803 > 10;
const int[] LIST803 = [A803, B803, C803];
const map<int> MAP803 = {a: A803, b: B803};
const map<map<int>> NESTED803 = {x: MAP803, y: {c: C803}};
const int PICK803 = FLAG803 ? A803 : B803;
const int NEG803 = -A803;
const int? MAYBE803 = ();
const int DEF803 = MAYBE803 ?: 0;
const string TEMPLATE803 = string `${A803}-${S803}`;
const int SHIFTED803 = A803 << 2;
const int BITS803 = SHIFTED803 | (B803 & 7) ^ 1;

function run803() returns int {
    string s = string `${F803}${D803}${S803}${LIST803.length()}${MAP803.length()}${TEMPLATE803}${NESTED803.length()}`;
    return s.length() + PICK803 + NEG803 + DEF803 + BITS803;
}

const int A804 = 3;
const int B804 = A804 * 7 + 2;
const int C804 = (B804 - A804) % 5;
const float F804 = <float>B804 / 2.0;
const decimal D804 = 1.5d * 3;
const string S804 = "prefix" + "x";
const boolean FLAG804 = B804 > 10;
const int[] LIST804 = [A804, B804, C804];
const map<int> MAP804 = {a: A804, b: B804};
const map<map<int>> NESTED804 = {x: MAP804, y: {c: C804}};
const int PICK804 = FLAG804 ? A804 : B804;
const int NEG804 = -A804;
const int? MAYBE804 = ();
const int DEF804 = MAYBE804 ?: 0;
const string TEMPLATE804 = string `${A804}-${S804}`;
const int SHIFTED804 = A804 << 2;
const int BITS804 = SHIFTED804 | (B804 & 7) ^ 1;

function run804() returns int {
    string s = string `${F804}${D804}${S804}${LIST804.length()}${MAP804.length()}${TEMPLATE804}${NESTED804.length()}`;
    return s.length() + PICK804 + NEG804 + DEF804 + BITS804;
}

const int A805 = 3;
const int B805 = A805 * 7 + 2;
const int C805 = (B805 - A805) % 5;
const float F805 = <float>B805 / 2.0;
const decimal D805 = 1.5d * 3;
const string S805 = "prefix" + "x";
const boolean FLAG805 = B805 > 10;
const int[] LIST805 = [A805, B805, C805];
const map<int> MAP805 = {a: A805, b: B805};
const map<map<int>> NESTED805 = {x: MAP805, y: {c: C805}};
const int PICK805 = FLAG805 ? A805 : B805;
const int NEG805 = -A805;
const int? MAYBE805 = ();
const int DEF805 = MAYBE805 ?: 0;
const string TEMPLATE805 = string `${A805}-${S805}`;
const int SHIFTED805 = A805 << 2;
const int BITS805 = SHIFTED805 | (B805 & 7) ^ 1;

function run805() returns int {
    string s = string `${F805}${D805}${S805}${LIST805.length()}${MAP805.length()}${TEMPLATE805}${NESTED805.length()}`;
    return s.length() + PICK805 + NEG805 + DEF805 + BITS805;
}

const int A806 = 3;
const int B806 = A806 * 7 + 2;
const int C806 = (B806 - A806) % 5;
const float F806 = <float>B806 / 2.0;
const decimal D806 = 1.5d * 3;
const string S806 = "prefix" + "x";
const boolean FLAG806 = B806 > 10;
const int[] LIST806 = [A806, B806, C806];
const map<int> MAP806 = {a: A806, b: B806};
const map<map<int>> NESTED806 = {x: MAP806, y: {c: C806}};
const int PICK806 = FLAG806 ? A806 : B806;
const int NEG806 = -A806;
const int? MAYBE806 = ();
const int DEF806 = MAYBE806 ?: 0;
const string TEMPLATE806 = string `${A806}-${S806}`;
const int SHIFTED806 = A806 << 2;
const int BITS806 = SHIFTED806 | (B806 & 7) ^ 1;

function run806() returns int {
    string s = string `${F806}${D806}${S806}${LIST806.length()}${MAP806.length()}${TEMPLATE806}${NESTED806.length()}`;
    return s.length() + PICK806 + NEG806 + DEF806 + BITS806;
}

const int A807 = 3;
const int B807 = A807 * 7 + 2;
const int C807 = (B807 - A807) % 5;
const float F807 = <float>B807 / 2.0;
const decimal D807 = 1.5d * 3;
const string S807 = "prefix" + "x";
const boolean FLAG807 = B807 > 10;
const int[] LIST807 = [A807, B807, C807];
const map<int> MAP807 = {a: A807, b: B807};
const map<map<int>> NESTED807 = {x: MAP807, y: {c: C807}};
const int PICK807 = FLAG807 ? A807 : B807;
const int NEG807 = -A807;
const int? MAYBE807 = ();
const int DEF807 = MAYBE807 ?: 0;
const string TEMPLATE807 = string `${A807}-${S807}`;
const int SHIFTED807 = A807 << 2;
const int BITS807 = SHIFTED807 | (B807 & 7) ^ 1;

function run807() returns int {
    string s = string `${F807}${D807}${S807}${LIST807.length()}${MAP807.length()}${TEMPLATE807}${NESTED807.length()}`;
    return s.length() + PICK807 + NEG807 + DEF807 + BITS807;
}

const int A808 = 3;
const int B808 = A808 * 7 + 2;
const int C808 = (B808 - A808) % 5;
const float F808 = <float>B808 / 2.0;
const decimal D808 = 1.5d * 3;
const string S808 = "prefix" + "x";
const boolean FLAG808 = B808 > 10;
const int[] LIST808 = [A808, B808, C808];
const map<int> MAP808 = {a: A808, b: B808};
const map<map<int>> NESTED808 = {x: MAP808, y: {c: C808}};
const int PICK808 = FLAG808 ? A808 : B808;
const int NEG808 = -A808;
const int? MAYBE808 = ();
const int DEF808 = MAYBE808 ?: 0;
const string TEMPLATE808 = string `${A808}-${S808}`;
const int SHIFTED808 = A808 << 2;
const int BITS808 = SHIFTED808 | (B808 & 7) ^ 1;

function run808() returns int {
    string s = string `${F808}${D808}${S808}${LIST808.length()}${MAP808.length()}${TEMPLATE808}${NESTED808.length()}`;
    return s.length() + PICK808 + NEG808 + DEF808 + BITS808;
}

const int A809 = 3;
const int B809 = A809 * 7 + 2;
const int C809 = (B809 - A809) % 5;
const float F809 = <float>B809 / 2.0;
const decimal D809 = 1.5d * 3;
const string S809 = "prefix" + "x";
const boolean FLAG809 = B809 > 10;
const int[] LIST809 = [A809, B809, C809];
const map<int> MAP809 = {a: A809, b: B809};
const map<map<int>> NESTED809 = {x: MAP809, y: {c: C809}};
const int PICK809 = FLAG809 ? A809 : B809;
const int NEG809 = -A809;
const int? MAYBE809 = ();
const int DEF809 = MAYBE809 ?: 0;
const string TEMPLATE809 = string `${A809}-${S809}`;
const int SHIFTED809 = A809 << 2;
const int BITS809 = SHIFTED809 | (B809 & 7) ^ 1;

function run809() returns int {
    string s = string `${F809}${D809}${S809}${LIST809.length()}${MAP809.length()}${TEMPLATE809}${NESTED809.length()}`;
    return s.length() + PICK809 + NEG809 + DEF809 + BITS809;
}

const int A810 = 3;
const int B810 = A810 * 7 + 2;
const int C810 = (B810 - A810) % 5;
const float F810 = <float>B810 / 2.0;
const decimal D810 = 1.5d * 3;
const string S810 = "prefix" + "x";
const boolean FLAG810 = B810 > 10;
const int[] LIST810 = [A810, B810, C810];
const map<int> MAP810 = {a: A810, b: B810};
const map<map<int>> NESTED810 = {x: MAP810, y: {c: C810}};
const int PICK810 = FLAG810 ? A810 : B810;
const int NEG810 = -A810;
const int? MAYBE810 = ();
const int DEF810 = MAYBE810 ?: 0;
const string TEMPLATE810 = string `${A810}-${S810}`;
const int SHIFTED810 = A810 << 2;
const int BITS810 = SHIFTED810 | (B810 & 7) ^ 1;

function run810() returns int {
    string s = string `${F810}${D810}${S810}${LIST810.length()}${MAP810.length()}${TEMPLATE810}${NESTED810.length()}`;
    return s.length() + PICK810 + NEG810 + DEF810 + BITS810;
}

const int A811 = 3;
const int B811 = A811 * 7 + 2;
const int C811 = (B811 - A811) % 5;
const float F811 = <float>B811 / 2.0;
const decimal D811 = 1.5d * 3;
const string S811 = "prefix" + "x";
const boolean FLAG811 = B811 > 10;
const int[] LIST811 = [A811, B811, C811];
const map<int> MAP811 = {a: A811, b: B811};
const map<map<int>> NESTED811 = {x: MAP811, y: {c: C811}};
const int PICK811 = FLAG811 ? A811 : B811;
const int NEG811 = -A811;
const int? MAYBE811 = ();
const int DEF811 = MAYBE811 ?: 0;
const string TEMPLATE811 = string `${A811}-${S811}`;
const int SHIFTED811 = A811 << 2;
const int BITS811 = SHIFTED811 | (B811 & 7) ^ 1;

function run811() returns int {
    string s = string `${F811}${D811}${S811}${LIST811.length()}${MAP811.length()}${TEMPLATE811}${NESTED811.length()}`;
    return s.length() + PICK811 + NEG811 + DEF811 + BITS811;
}

const int A812 = 3;
const int B812 = A812 * 7 + 2;
const int C812 = (B812 - A812) % 5;
const float F812 = <float>B812 / 2.0;
const decimal D812 = 1.5d * 3;
const string S812 = "prefix" + "x";
const boolean FLAG812 = B812 > 10;
const int[] LIST812 = [A812, B812, C812];
const map<int> MAP812 = {a: A812, b: B812};
const map<map<int>> NESTED812 = {x: MAP812, y: {c: C812}};
const int PICK812 = FLAG812 ? A812 : B812;
const int NEG812 = -A812;
const int? MAYBE812 = ();
const int DEF812 = MAYBE812 ?: 0;
const string TEMPLATE812 = string `${A812}-${S812}`;
const int SHIFTED812 = A812 << 2;
const int BITS812 = SHIFTED812 | (B812 & 7) ^ 1;

function run812() returns int {
    string s = string `${F812}${D812}${S812}${LIST812.length()}${MAP812.length()}${TEMPLATE812}${NESTED812.length()}`;
    return s.length() + PICK812 + NEG812 + DEF812 + BITS812;
}

const int A813 = 3;
const int B813 = A813 * 7 + 2;
const int C813 = (B813 - A813) % 5;
const float F813 = <float>B813 / 2.0;
const decimal D813 = 1.5d * 3;
const string S813 = "prefix" + "x";
const boolean FLAG813 = B813 > 10;
const int[] LIST813 = [A813, B813, C813];
const map<int> MAP813 = {a: A813, b: B813};
const map<map<int>> NESTED813 = {x: MAP813, y: {c: C813}};
const int PICK813 = FLAG813 ? A813 : B813;
const int NEG813 = -A813;
const int? MAYBE813 = ();
const int DEF813 = MAYBE813 ?: 0;
const string TEMPLATE813 = string `${A813}-${S813}`;
const int SHIFTED813 = A813 << 2;
const int BITS813 = SHIFTED813 | (B813 & 7) ^ 1;

function run813() returns int {
    string s = string `${F813}${D813}${S813}${LIST813.length()}${MAP813.length()}${TEMPLATE813}${NESTED813.length()}`;
    return s.length() + PICK813 + NEG813 + DEF813 + BITS813;
}

const int A814 = 3;
const int B814 = A814 * 7 + 2;
const int C814 = (B814 - A814) % 5;
const float F814 = <float>B814 / 2.0;
const decimal D814 = 1.5d * 3;
const string S814 = "prefix" + "x";
const boolean FLAG814 = B814 > 10;
const int[] LIST814 = [A814, B814, C814];
const map<int> MAP814 = {a: A814, b: B814};
const map<map<int>> NESTED814 = {x: MAP814, y: {c: C814}};
const int PICK814 = FLAG814 ? A814 : B814;
const int NEG814 = -A814;
const int? MAYBE814 = ();
const int DEF814 = MAYBE814 ?: 0;
const string TEMPLATE814 = string `${A814}-${S814}`;
const int SHIFTED814 = A814 << 2;
const int BITS814 = SHIFTED814 | (B814 & 7) ^ 1;

function run814() returns int {
    string s = string `${F814}${D814}${S814}${LIST814.length()}${MAP814.length()}${TEMPLATE814}${NESTED814.length()}`;
    return s.length() + PICK814 + NEG814 + DEF814 + BITS814;
}

const int A815 = 3;
const int B815 = A815 * 7 + 2;
const int C815 = (B815 - A815) % 5;
const float F815 = <float>B815 / 2.0;
const decimal D815 = 1.5d * 3;
const string S815 = "prefix" + "x";
const boolean FLAG815 = B815 > 10;
const int[] LIST815 = [A815, B815, C815];
const map<int> MAP815 = {a: A815, b: B815};
const map<map<int>> NESTED815 = {x: MAP815, y: {c: C815}};
const int PICK815 = FLAG815 ? A815 : B815;
const int NEG815 = -A815;
const int? MAYBE815 = ();
const int DEF815 = MAYBE815 ?: 0;
const string TEMPLATE815 = string `${A815}-${S815}`;
const int SHIFTED815 = A815 << 2;
const int BITS815 = SHIFTED815 | (B815 & 7) ^ 1;

function run815() returns int {
    string s = string `${F815}${D815}${S815}${LIST815.length()}${MAP815.length()}${TEMPLATE815}${NESTED815.length()}`;
    return s.length() + PICK815 + NEG815 + DEF815 + BITS815;
}

const int A816 = 3;
const int B816 = A816 * 7 + 2;
const int C816 = (B816 - A816) % 5;
const float F816 = <float>B816 / 2.0;
const decimal D816 = 1.5d * 3;
const string S816 = "prefix" + "x";
const boolean FLAG816 = B816 > 10;
const int[] LIST816 = [A816, B816, C816];
const map<int> MAP816 = {a: A816, b: B816};
const map<map<int>> NESTED816 = {x: MAP816, y: {c: C816}};
const int PICK816 = FLAG816 ? A816 : B816;
const int NEG816 = -A816;
const int? MAYBE816 = ();
const int DEF816 = MAYBE816 ?: 0;
const string TEMPLATE816 = string `${A816}-${S816}`;
const int SHIFTED816 = A816 << 2;
const int BITS816 = SHIFTED816 | (B816 & 7) ^ 1;

function run816() returns int {
    string s = string `${F816}${D816}${S816}${LIST816.length()}${MAP816.length()}${TEMPLATE816}${NESTED816.length()}`;
    return s.length() + PICK816 + NEG816 + DEF816 + BITS816;
}

const int A817 = 3;
const int B817 = A817 * 7 + 2;
const int C817 = (B817 - A817) % 5;
const float F817 = <float>B817 / 2.0;
const decimal D817 = 1.5d * 3;
const string S817 = "prefix" + "x";
const boolean FLAG817 = B817 > 10;
const int[] LIST817 = [A817, B817, C817];
const map<int> MAP817 = {a: A817, b: B817};
const map<map<int>> NESTED817 = {x: MAP817, y: {c: C817}};
const int PICK817 = FLAG817 ? A817 : B817;
const int NEG817 = -A817;
const int? MAYBE817 = ();
const int DEF817 = MAYBE817 ?: 0;
const string TEMPLATE817 = string `${A817}-${S817}`;
const int SHIFTED817 = A817 << 2;
const int BITS817 = SHIFTED817 | (B817 & 7) ^ 1;

function run817() returns int {
    string s = string `${F817}${D817}${S817}${LIST817.length()}${MAP817.length()}${TEMPLATE817}${NESTED817.length()}`;
    return s.length() + PICK817 + NEG817 + DEF817 + BITS817;
}

const int A818 = 3;
const int B818 = A818 * 7 + 2;
const int C818 = (B818 - A818) % 5;
const float F818 = <float>B818 / 2.0;
const decimal D818 = 1.5d * 3;
const string S818 = "prefix" + "x";
const boolean FLAG818 = B818 > 10;
const int[] LIST818 = [A818, B818, C818];
const map<int> MAP818 = {a: A818, b: B818};
const map<map<int>> NESTED818 = {x: MAP818, y: {c: C818}};
const int PICK818 = FLAG818 ? A818 : B818;
const int NEG818 = -A818;
const int? MAYBE818 = ();
const int DEF818 = MAYBE818 ?: 0;
const string TEMPLATE818 = string `${A818}-${S818}`;
const int SHIFTED818 = A818 << 2;
const int BITS818 = SHIFTED818 | (B818 & 7) ^ 1;

function run818() returns int {
    string s = string `${F818}${D818}${S818}${LIST818.length()}${MAP818.length()}${TEMPLATE818}${NESTED818.length()}`;
    return s.length() + PICK818 + NEG818 + DEF818 + BITS818;
}

const int A819 = 3;
const int B819 = A819 * 7 + 2;
const int C819 = (B819 - A819) % 5;
const float F819 = <float>B819 / 2.0;
const decimal D819 = 1.5d * 3;
const string S819 = "prefix" + "x";
const boolean FLAG819 = B819 > 10;
const int[] LIST819 = [A819, B819, C819];
const map<int> MAP819 = {a: A819, b: B819};
const map<map<int>> NESTED819 = {x: MAP819, y: {c: C819}};
const int PICK819 = FLAG819 ? A819 : B819;
const int NEG819 = -A819;
const int? MAYBE819 = ();
const int DEF819 = MAYBE819 ?: 0;
const string TEMPLATE819 = string `${A819}-${S819}`;
const int SHIFTED819 = A819 << 2;
const int BITS819 = SHIFTED819 | (B819 & 7) ^ 1;

function run819() returns int {
    string s = string `${F819}${D819}${S819}${LIST819.length()}${MAP819.length()}${TEMPLATE819}${NESTED819.length()}`;
    return s.length() + PICK819 + NEG819 + DEF819 + BITS819;
}

const int A820 = 3;
const int B820 = A820 * 7 + 2;
const int C820 = (B820 - A820) % 5;
const float F820 = <float>B820 / 2.0;
const decimal D820 = 1.5d * 3;
const string S820 = "prefix" + "x";
const boolean FLAG820 = B820 > 10;
const int[] LIST820 = [A820, B820, C820];
const map<int> MAP820 = {a: A820, b: B820};
const map<map<int>> NESTED820 = {x: MAP820, y: {c: C820}};
const int PICK820 = FLAG820 ? A820 : B820;
const int NEG820 = -A820;
const int? MAYBE820 = ();
const int DEF820 = MAYBE820 ?: 0;
const string TEMPLATE820 = string `${A820}-${S820}`;
const int SHIFTED820 = A820 << 2;
const int BITS820 = SHIFTED820 | (B820 & 7) ^ 1;

function run820() returns int {
    string s = string `${F820}${D820}${S820}${LIST820.length()}${MAP820.length()}${TEMPLATE820}${NESTED820.length()}`;
    return s.length() + PICK820 + NEG820 + DEF820 + BITS820;
}

const int A821 = 3;
const int B821 = A821 * 7 + 2;
const int C821 = (B821 - A821) % 5;
const float F821 = <float>B821 / 2.0;
const decimal D821 = 1.5d * 3;
const string S821 = "prefix" + "x";
const boolean FLAG821 = B821 > 10;
const int[] LIST821 = [A821, B821, C821];
const map<int> MAP821 = {a: A821, b: B821};
const map<map<int>> NESTED821 = {x: MAP821, y: {c: C821}};
const int PICK821 = FLAG821 ? A821 : B821;
const int NEG821 = -A821;
const int? MAYBE821 = ();
const int DEF821 = MAYBE821 ?: 0;
const string TEMPLATE821 = string `${A821}-${S821}`;
const int SHIFTED821 = A821 << 2;
const int BITS821 = SHIFTED821 | (B821 & 7) ^ 1;

function run821() returns int {
    string s = string `${F821}${D821}${S821}${LIST821.length()}${MAP821.length()}${TEMPLATE821}${NESTED821.length()}`;
    return s.length() + PICK821 + NEG821 + DEF821 + BITS821;
}

const int A822 = 3;
const int B822 = A822 * 7 + 2;
const int C822 = (B822 - A822) % 5;
const float F822 = <float>B822 / 2.0;
const decimal D822 = 1.5d * 3;
const string S822 = "prefix" + "x";
const boolean FLAG822 = B822 > 10;
const int[] LIST822 = [A822, B822, C822];
const map<int> MAP822 = {a: A822, b: B822};
const map<map<int>> NESTED822 = {x: MAP822, y: {c: C822}};
const int PICK822 = FLAG822 ? A822 : B822;
const int NEG822 = -A822;
const int? MAYBE822 = ();
const int DEF822 = MAYBE822 ?: 0;
const string TEMPLATE822 = string `${A822}-${S822}`;
const int SHIFTED822 = A822 << 2;
const int BITS822 = SHIFTED822 | (B822 & 7) ^ 1;

function run822() returns int {
    string s = string `${F822}${D822}${S822}${LIST822.length()}${MAP822.length()}${TEMPLATE822}${NESTED822.length()}`;
    return s.length() + PICK822 + NEG822 + DEF822 + BITS822;
}

const int A823 = 3;
const int B823 = A823 * 7 + 2;
const int C823 = (B823 - A823) % 5;
const float F823 = <float>B823 / 2.0;
const decimal D823 = 1.5d * 3;
const string S823 = "prefix" + "x";
const boolean FLAG823 = B823 > 10;
const int[] LIST823 = [A823, B823, C823];
const map<int> MAP823 = {a: A823, b: B823};
const map<map<int>> NESTED823 = {x: MAP823, y: {c: C823}};
const int PICK823 = FLAG823 ? A823 : B823;
const int NEG823 = -A823;
const int? MAYBE823 = ();
const int DEF823 = MAYBE823 ?: 0;
const string TEMPLATE823 = string `${A823}-${S823}`;
const int SHIFTED823 = A823 << 2;
const int BITS823 = SHIFTED823 | (B823 & 7) ^ 1;

function run823() returns int {
    string s = string `${F823}${D823}${S823}${LIST823.length()}${MAP823.length()}${TEMPLATE823}${NESTED823.length()}`;
    return s.length() + PICK823 + NEG823 + DEF823 + BITS823;
}

const int A824 = 3;
const int B824 = A824 * 7 + 2;
const int C824 = (B824 - A824) % 5;
const float F824 = <float>B824 / 2.0;
const decimal D824 = 1.5d * 3;
const string S824 = "prefix" + "x";
const boolean FLAG824 = B824 > 10;
const int[] LIST824 = [A824, B824, C824];
const map<int> MAP824 = {a: A824, b: B824};
const map<map<int>> NESTED824 = {x: MAP824, y: {c: C824}};
const int PICK824 = FLAG824 ? A824 : B824;
const int NEG824 = -A824;
const int? MAYBE824 = ();
const int DEF824 = MAYBE824 ?: 0;
const string TEMPLATE824 = string `${A824}-${S824}`;
const int SHIFTED824 = A824 << 2;
const int BITS824 = SHIFTED824 | (B824 & 7) ^ 1;

function run824() returns int {
    string s = string `${F824}${D824}${S824}${LIST824.length()}${MAP824.length()}${TEMPLATE824}${NESTED824.length()}`;
    return s.length() + PICK824 + NEG824 + DEF824 + BITS824;
}

const int A825 = 3;
const int B825 = A825 * 7 + 2;
const int C825 = (B825 - A825) % 5;
const float F825 = <float>B825 / 2.0;
const decimal D825 = 1.5d * 3;
const string S825 = "prefix" + "x";
const boolean FLAG825 = B825 > 10;
const int[] LIST825 = [A825, B825, C825];
const map<int> MAP825 = {a: A825, b: B825};
const map<map<int>> NESTED825 = {x: MAP825, y: {c: C825}};
const int PICK825 = FLAG825 ? A825 : B825;
const int NEG825 = -A825;
const int? MAYBE825 = ();
const int DEF825 = MAYBE825 ?: 0;
const string TEMPLATE825 = string `${A825}-${S825}`;
const int SHIFTED825 = A825 << 2;
const int BITS825 = SHIFTED825 | (B825 & 7) ^ 1;

function run825() returns int {
    string s = string `${F825}${D825}${S825}${LIST825.length()}${MAP825.length()}${TEMPLATE825}${NESTED825.length()}`;
    return s.length() + PICK825 + NEG825 + DEF825 + BITS825;
}

const int A826 = 3;
const int B826 = A826 * 7 + 2;
const int C826 = (B826 - A826) % 5;
const float F826 = <float>B826 / 2.0;
const decimal D826 = 1.5d * 3;
const string S826 = "prefix" + "x";
const boolean FLAG826 = B826 > 10;
const int[] LIST826 = [A826, B826, C826];
const map<int> MAP826 = {a: A826, b: B826};
const map<map<int>> NESTED826 = {x: MAP826, y: {c: C826}};
const int PICK826 = FLAG826 ? A826 : B826;
const int NEG826 = -A826;
const int? MAYBE826 = ();
const int DEF826 = MAYBE826 ?: 0;
const string TEMPLATE826 = string `${A826}-${S826}`;
const int SHIFTED826 = A826 << 2;
const int BITS826 = SHIFTED826 | (B826 & 7) ^ 1;

function run826() returns int {
    string s = string `${F826}${D826}${S826}${LIST826.length()}${MAP826.length()}${TEMPLATE826}${NESTED826.length()}`;
    return s.length() + PICK826 + NEG826 + DEF826 + BITS826;
}

const int A827 = 3;
const int B827 = A827 * 7 + 2;
const int C827 = (B827 - A827) % 5;
const float F827 = <float>B827 / 2.0;
const decimal D827 = 1.5d * 3;
const string S827 = "prefix" + "x";
const boolean FLAG827 = B827 > 10;
const int[] LIST827 = [A827, B827, C827];
const map<int> MAP827 = {a: A827, b: B827};
const map<map<int>> NESTED827 = {x: MAP827, y: {c: C827}};
const int PICK827 = FLAG827 ? A827 : B827;
const int NEG827 = -A827;
const int? MAYBE827 = ();
const int DEF827 = MAYBE827 ?: 0;
const string TEMPLATE827 = string `${A827}-${S827}`;
const int SHIFTED827 = A827 << 2;
const int BITS827 = SHIFTED827 | (B827 & 7) ^ 1;

function run827() returns int {
    string s = string `${F827}${D827}${S827}${LIST827.length()}${MAP827.length()}${TEMPLATE827}${NESTED827.length()}`;
    return s.length() + PICK827 + NEG827 + DEF827 + BITS827;
}

const int A828 = 3;
const int B828 = A828 * 7 + 2;
const int C828 = (B828 - A828) % 5;
const float F828 = <float>B828 / 2.0;
const decimal D828 = 1.5d * 3;
const string S828 = "prefix" + "x";
const boolean FLAG828 = B828 > 10;
const int[] LIST828 = [A828, B828, C828];
const map<int> MAP828 = {a: A828, b: B828};
const map<map<int>> NESTED828 = {x: MAP828, y: {c: C828}};
const int PICK828 = FLAG828 ? A828 : B828;
const int NEG828 = -A828;
const int? MAYBE828 = ();
const int DEF828 = MAYBE828 ?: 0;
const string TEMPLATE828 = string `${A828}-${S828}`;
const int SHIFTED828 = A828 << 2;
const int BITS828 = SHIFTED828 | (B828 & 7) ^ 1;

function run828() returns int {
    string s = string `${F828}${D828}${S828}${LIST828.length()}${MAP828.length()}${TEMPLATE828}${NESTED828.length()}`;
    return s.length() + PICK828 + NEG828 + DEF828 + BITS828;
}

const int A829 = 3;
const int B829 = A829 * 7 + 2;
const int C829 = (B829 - A829) % 5;
const float F829 = <float>B829 / 2.0;
const decimal D829 = 1.5d * 3;
const string S829 = "prefix" + "x";
const boolean FLAG829 = B829 > 10;
const int[] LIST829 = [A829, B829, C829];
const map<int> MAP829 = {a: A829, b: B829};
const map<map<int>> NESTED829 = {x: MAP829, y: {c: C829}};
const int PICK829 = FLAG829 ? A829 : B829;
const int NEG829 = -A829;
const int? MAYBE829 = ();
const int DEF829 = MAYBE829 ?: 0;
const string TEMPLATE829 = string `${A829}-${S829}`;
const int SHIFTED829 = A829 << 2;
const int BITS829 = SHIFTED829 | (B829 & 7) ^ 1;

function run829() returns int {
    string s = string `${F829}${D829}${S829}${LIST829.length()}${MAP829.length()}${TEMPLATE829}${NESTED829.length()}`;
    return s.length() + PICK829 + NEG829 + DEF829 + BITS829;
}

const int A830 = 3;
const int B830 = A830 * 7 + 2;
const int C830 = (B830 - A830) % 5;
const float F830 = <float>B830 / 2.0;
const decimal D830 = 1.5d * 3;
const string S830 = "prefix" + "x";
const boolean FLAG830 = B830 > 10;
const int[] LIST830 = [A830, B830, C830];
const map<int> MAP830 = {a: A830, b: B830};
const map<map<int>> NESTED830 = {x: MAP830, y: {c: C830}};
const int PICK830 = FLAG830 ? A830 : B830;
const int NEG830 = -A830;
const int? MAYBE830 = ();
const int DEF830 = MAYBE830 ?: 0;
const string TEMPLATE830 = string `${A830}-${S830}`;
const int SHIFTED830 = A830 << 2;
const int BITS830 = SHIFTED830 | (B830 & 7) ^ 1;

function run830() returns int {
    string s = string `${F830}${D830}${S830}${LIST830.length()}${MAP830.length()}${TEMPLATE830}${NESTED830.length()}`;
    return s.length() + PICK830 + NEG830 + DEF830 + BITS830;
}

const int A831 = 3;
const int B831 = A831 * 7 + 2;
const int C831 = (B831 - A831) % 5;
const float F831 = <float>B831 / 2.0;
const decimal D831 = 1.5d * 3;
const string S831 = "prefix" + "x";
const boolean FLAG831 = B831 > 10;
const int[] LIST831 = [A831, B831, C831];
const map<int> MAP831 = {a: A831, b: B831};
const map<map<int>> NESTED831 = {x: MAP831, y: {c: C831}};
const int PICK831 = FLAG831 ? A831 : B831;
const int NEG831 = -A831;
const int? MAYBE831 = ();
const int DEF831 = MAYBE831 ?: 0;
const string TEMPLATE831 = string `${A831}-${S831}`;
const int SHIFTED831 = A831 << 2;
const int BITS831 = SHIFTED831 | (B831 & 7) ^ 1;

function run831() returns int {
    string s = string `${F831}${D831}${S831}${LIST831.length()}${MAP831.length()}${TEMPLATE831}${NESTED831.length()}`;
    return s.length() + PICK831 + NEG831 + DEF831 + BITS831;
}

const int A832 = 3;
const int B832 = A832 * 7 + 2;
const int C832 = (B832 - A832) % 5;
const float F832 = <float>B832 / 2.0;
const decimal D832 = 1.5d * 3;
const string S832 = "prefix" + "x";
const boolean FLAG832 = B832 > 10;
const int[] LIST832 = [A832, B832, C832];
const map<int> MAP832 = {a: A832, b: B832};
const map<map<int>> NESTED832 = {x: MAP832, y: {c: C832}};
const int PICK832 = FLAG832 ? A832 : B832;
const int NEG832 = -A832;
const int? MAYBE832 = ();
const int DEF832 = MAYBE832 ?: 0;
const string TEMPLATE832 = string `${A832}-${S832}`;
const int SHIFTED832 = A832 << 2;
const int BITS832 = SHIFTED832 | (B832 & 7) ^ 1;

function run832() returns int {
    string s = string `${F832}${D832}${S832}${LIST832.length()}${MAP832.length()}${TEMPLATE832}${NESTED832.length()}`;
    return s.length() + PICK832 + NEG832 + DEF832 + BITS832;
}

const int A833 = 3;
const int B833 = A833 * 7 + 2;
const int C833 = (B833 - A833) % 5;
const float F833 = <float>B833 / 2.0;
const decimal D833 = 1.5d * 3;
const string S833 = "prefix" + "x";
const boolean FLAG833 = B833 > 10;
const int[] LIST833 = [A833, B833, C833];
const map<int> MAP833 = {a: A833, b: B833};
const map<map<int>> NESTED833 = {x: MAP833, y: {c: C833}};
const int PICK833 = FLAG833 ? A833 : B833;
const int NEG833 = -A833;
const int? MAYBE833 = ();
const int DEF833 = MAYBE833 ?: 0;
const string TEMPLATE833 = string `${A833}-${S833}`;
const int SHIFTED833 = A833 << 2;
const int BITS833 = SHIFTED833 | (B833 & 7) ^ 1;

function run833() returns int {
    string s = string `${F833}${D833}${S833}${LIST833.length()}${MAP833.length()}${TEMPLATE833}${NESTED833.length()}`;
    return s.length() + PICK833 + NEG833 + DEF833 + BITS833;
}

const int A834 = 3;
const int B834 = A834 * 7 + 2;
const int C834 = (B834 - A834) % 5;
const float F834 = <float>B834 / 2.0;
const decimal D834 = 1.5d * 3;
const string S834 = "prefix" + "x";
const boolean FLAG834 = B834 > 10;
const int[] LIST834 = [A834, B834, C834];
const map<int> MAP834 = {a: A834, b: B834};
const map<map<int>> NESTED834 = {x: MAP834, y: {c: C834}};
const int PICK834 = FLAG834 ? A834 : B834;
const int NEG834 = -A834;
const int? MAYBE834 = ();
const int DEF834 = MAYBE834 ?: 0;
const string TEMPLATE834 = string `${A834}-${S834}`;
const int SHIFTED834 = A834 << 2;
const int BITS834 = SHIFTED834 | (B834 & 7) ^ 1;

function run834() returns int {
    string s = string `${F834}${D834}${S834}${LIST834.length()}${MAP834.length()}${TEMPLATE834}${NESTED834.length()}`;
    return s.length() + PICK834 + NEG834 + DEF834 + BITS834;
}

const int A835 = 3;
const int B835 = A835 * 7 + 2;
const int C835 = (B835 - A835) % 5;
const float F835 = <float>B835 / 2.0;
const decimal D835 = 1.5d * 3;
const string S835 = "prefix" + "x";
const boolean FLAG835 = B835 > 10;
const int[] LIST835 = [A835, B835, C835];
const map<int> MAP835 = {a: A835, b: B835};
const map<map<int>> NESTED835 = {x: MAP835, y: {c: C835}};
const int PICK835 = FLAG835 ? A835 : B835;
const int NEG835 = -A835;
const int? MAYBE835 = ();
const int DEF835 = MAYBE835 ?: 0;
const string TEMPLATE835 = string `${A835}-${S835}`;
const int SHIFTED835 = A835 << 2;
const int BITS835 = SHIFTED835 | (B835 & 7) ^ 1;

function run835() returns int {
    string s = string `${F835}${D835}${S835}${LIST835.length()}${MAP835.length()}${TEMPLATE835}${NESTED835.length()}`;
    return s.length() + PICK835 + NEG835 + DEF835 + BITS835;
}

const int A836 = 3;
const int B836 = A836 * 7 + 2;
const int C836 = (B836 - A836) % 5;
const float F836 = <float>B836 / 2.0;
const decimal D836 = 1.5d * 3;
const string S836 = "prefix" + "x";
const boolean FLAG836 = B836 > 10;
const int[] LIST836 = [A836, B836, C836];
const map<int> MAP836 = {a: A836, b: B836};
const map<map<int>> NESTED836 = {x: MAP836, y: {c: C836}};
const int PICK836 = FLAG836 ? A836 : B836;
const int NEG836 = -A836;
const int? MAYBE836 = ();
const int DEF836 = MAYBE836 ?: 0;
const string TEMPLATE836 = string `${A836}-${S836}`;
const int SHIFTED836 = A836 << 2;
const int BITS836 = SHIFTED836 | (B836 & 7) ^ 1;

function run836() returns int {
    string s = string `${F836}${D836}${S836}${LIST836.length()}${MAP836.length()}${TEMPLATE836}${NESTED836.length()}`;
    return s.length() + PICK836 + NEG836 + DEF836 + BITS836;
}

const int A837 = 3;
const int B837 = A837 * 7 + 2;
const int C837 = (B837 - A837) % 5;
const float F837 = <float>B837 / 2.0;
const decimal D837 = 1.5d * 3;
const string S837 = "prefix" + "x";
const boolean FLAG837 = B837 > 10;
const int[] LIST837 = [A837, B837, C837];
const map<int> MAP837 = {a: A837, b: B837};
const map<map<int>> NESTED837 = {x: MAP837, y: {c: C837}};
const int PICK837 = FLAG837 ? A837 : B837;
const int NEG837 = -A837;
const int? MAYBE837 = ();
const int DEF837 = MAYBE837 ?: 0;
const string TEMPLATE837 = string `${A837}-${S837}`;
const int SHIFTED837 = A837 << 2;
const int BITS837 = SHIFTED837 | (B837 & 7) ^ 1;

function run837() returns int {
    string s = string `${F837}${D837}${S837}${LIST837.length()}${MAP837.length()}${TEMPLATE837}${NESTED837.length()}`;
    return s.length() + PICK837 + NEG837 + DEF837 + BITS837;
}

const int A838 = 3;
const int B838 = A838 * 7 + 2;
const int C838 = (B838 - A838) % 5;
const float F838 = <float>B838 / 2.0;
const decimal D838 = 1.5d * 3;
const string S838 = "prefix" + "x";
const boolean FLAG838 = B838 > 10;
const int[] LIST838 = [A838, B838, C838];
const map<int> MAP838 = {a: A838, b: B838};
const map<map<int>> NESTED838 = {x: MAP838, y: {c: C838}};
const int PICK838 = FLAG838 ? A838 : B838;
const int NEG838 = -A838;
const int? MAYBE838 = ();
const int DEF838 = MAYBE838 ?: 0;
const string TEMPLATE838 = string `${A838}-${S838}`;
const int SHIFTED838 = A838 << 2;
const int BITS838 = SHIFTED838 | (B838 & 7) ^ 1;

function run838() returns int {
    string s = string `${F838}${D838}${S838}${LIST838.length()}${MAP838.length()}${TEMPLATE838}${NESTED838.length()}`;
    return s.length() + PICK838 + NEG838 + DEF838 + BITS838;
}

const int A839 = 3;
const int B839 = A839 * 7 + 2;
const int C839 = (B839 - A839) % 5;
const float F839 = <float>B839 / 2.0;
const decimal D839 = 1.5d * 3;
const string S839 = "prefix" + "x";
const boolean FLAG839 = B839 > 10;
const int[] LIST839 = [A839, B839, C839];
const map<int> MAP839 = {a: A839, b: B839};
const map<map<int>> NESTED839 = {x: MAP839, y: {c: C839}};
const int PICK839 = FLAG839 ? A839 : B839;
const int NEG839 = -A839;
const int? MAYBE839 = ();
const int DEF839 = MAYBE839 ?: 0;
const string TEMPLATE839 = string `${A839}-${S839}`;
const int SHIFTED839 = A839 << 2;
const int BITS839 = SHIFTED839 | (B839 & 7) ^ 1;

function run839() returns int {
    string s = string `${F839}${D839}${S839}${LIST839.length()}${MAP839.length()}${TEMPLATE839}${NESTED839.length()}`;
    return s.length() + PICK839 + NEG839 + DEF839 + BITS839;
}

const int A840 = 3;
const int B840 = A840 * 7 + 2;
const int C840 = (B840 - A840) % 5;
const float F840 = <float>B840 / 2.0;
const decimal D840 = 1.5d * 3;
const string S840 = "prefix" + "x";
const boolean FLAG840 = B840 > 10;
const int[] LIST840 = [A840, B840, C840];
const map<int> MAP840 = {a: A840, b: B840};
const map<map<int>> NESTED840 = {x: MAP840, y: {c: C840}};
const int PICK840 = FLAG840 ? A840 : B840;
const int NEG840 = -A840;
const int? MAYBE840 = ();
const int DEF840 = MAYBE840 ?: 0;
const string TEMPLATE840 = string `${A840}-${S840}`;
const int SHIFTED840 = A840 << 2;
const int BITS840 = SHIFTED840 | (B840 & 7) ^ 1;

function run840() returns int {
    string s = string `${F840}${D840}${S840}${LIST840.length()}${MAP840.length()}${TEMPLATE840}${NESTED840.length()}`;
    return s.length() + PICK840 + NEG840 + DEF840 + BITS840;
}

const int A841 = 3;
const int B841 = A841 * 7 + 2;
const int C841 = (B841 - A841) % 5;
const float F841 = <float>B841 / 2.0;
const decimal D841 = 1.5d * 3;
const string S841 = "prefix" + "x";
const boolean FLAG841 = B841 > 10;
const int[] LIST841 = [A841, B841, C841];
const map<int> MAP841 = {a: A841, b: B841};
const map<map<int>> NESTED841 = {x: MAP841, y: {c: C841}};
const int PICK841 = FLAG841 ? A841 : B841;
const int NEG841 = -A841;
const int? MAYBE841 = ();
const int DEF841 = MAYBE841 ?: 0;
const string TEMPLATE841 = string `${A841}-${S841}`;
const int SHIFTED841 = A841 << 2;
const int BITS841 = SHIFTED841 | (B841 & 7) ^ 1;

function run841() returns int {
    string s = string `${F841}${D841}${S841}${LIST841.length()}${MAP841.length()}${TEMPLATE841}${NESTED841.length()}`;
    return s.length() + PICK841 + NEG841 + DEF841 + BITS841;
}

const int A842 = 3;
const int B842 = A842 * 7 + 2;
const int C842 = (B842 - A842) % 5;
const float F842 = <float>B842 / 2.0;
const decimal D842 = 1.5d * 3;
const string S842 = "prefix" + "x";
const boolean FLAG842 = B842 > 10;
const int[] LIST842 = [A842, B842, C842];
const map<int> MAP842 = {a: A842, b: B842};
const map<map<int>> NESTED842 = {x: MAP842, y: {c: C842}};
const int PICK842 = FLAG842 ? A842 : B842;
const int NEG842 = -A842;
const int? MAYBE842 = ();
const int DEF842 = MAYBE842 ?: 0;
const string TEMPLATE842 = string `${A842}-${S842}`;
const int SHIFTED842 = A842 << 2;
const int BITS842 = SHIFTED842 | (B842 & 7) ^ 1;

function run842() returns int {
    string s = string `${F842}${D842}${S842}${LIST842.length()}${MAP842.length()}${TEMPLATE842}${NESTED842.length()}`;
    return s.length() + PICK842 + NEG842 + DEF842 + BITS842;
}

const int A843 = 3;
const int B843 = A843 * 7 + 2;
const int C843 = (B843 - A843) % 5;
const float F843 = <float>B843 / 2.0;
const decimal D843 = 1.5d * 3;
const string S843 = "prefix" + "x";
const boolean FLAG843 = B843 > 10;
const int[] LIST843 = [A843, B843, C843];
const map<int> MAP843 = {a: A843, b: B843};
const map<map<int>> NESTED843 = {x: MAP843, y: {c: C843}};
const int PICK843 = FLAG843 ? A843 : B843;
const int NEG843 = -A843;
const int? MAYBE843 = ();
const int DEF843 = MAYBE843 ?: 0;
const string TEMPLATE843 = string `${A843}-${S843}`;
const int SHIFTED843 = A843 << 2;
const int BITS843 = SHIFTED843 | (B843 & 7) ^ 1;

function run843() returns int {
    string s = string `${F843}${D843}${S843}${LIST843.length()}${MAP843.length()}${TEMPLATE843}${NESTED843.length()}`;
    return s.length() + PICK843 + NEG843 + DEF843 + BITS843;
}

const int A844 = 3;
const int B844 = A844 * 7 + 2;
const int C844 = (B844 - A844) % 5;
const float F844 = <float>B844 / 2.0;
const decimal D844 = 1.5d * 3;
const string S844 = "prefix" + "x";
const boolean FLAG844 = B844 > 10;
const int[] LIST844 = [A844, B844, C844];
const map<int> MAP844 = {a: A844, b: B844};
const map<map<int>> NESTED844 = {x: MAP844, y: {c: C844}};
const int PICK844 = FLAG844 ? A844 : B844;
const int NEG844 = -A844;
const int? MAYBE844 = ();
const int DEF844 = MAYBE844 ?: 0;
const string TEMPLATE844 = string `${A844}-${S844}`;
const int SHIFTED844 = A844 << 2;
const int BITS844 = SHIFTED844 | (B844 & 7) ^ 1;

function run844() returns int {
    string s = string `${F844}${D844}${S844}${LIST844.length()}${MAP844.length()}${TEMPLATE844}${NESTED844.length()}`;
    return s.length() + PICK844 + NEG844 + DEF844 + BITS844;
}

const int A845 = 3;
const int B845 = A845 * 7 + 2;
const int C845 = (B845 - A845) % 5;
const float F845 = <float>B845 / 2.0;
const decimal D845 = 1.5d * 3;
const string S845 = "prefix" + "x";
const boolean FLAG845 = B845 > 10;
const int[] LIST845 = [A845, B845, C845];
const map<int> MAP845 = {a: A845, b: B845};
const map<map<int>> NESTED845 = {x: MAP845, y: {c: C845}};
const int PICK845 = FLAG845 ? A845 : B845;
const int NEG845 = -A845;
const int? MAYBE845 = ();
const int DEF845 = MAYBE845 ?: 0;
const string TEMPLATE845 = string `${A845}-${S845}`;
const int SHIFTED845 = A845 << 2;
const int BITS845 = SHIFTED845 | (B845 & 7) ^ 1;

function run845() returns int {
    string s = string `${F845}${D845}${S845}${LIST845.length()}${MAP845.length()}${TEMPLATE845}${NESTED845.length()}`;
    return s.length() + PICK845 + NEG845 + DEF845 + BITS845;
}

const int A846 = 3;
const int B846 = A846 * 7 + 2;
const int C846 = (B846 - A846) % 5;
const float F846 = <float>B846 / 2.0;
const decimal D846 = 1.5d * 3;
const string S846 = "prefix" + "x";
const boolean FLAG846 = B846 > 10;
const int[] LIST846 = [A846, B846, C846];
const map<int> MAP846 = {a: A846, b: B846};
const map<map<int>> NESTED846 = {x: MAP846, y: {c: C846}};
const int PICK846 = FLAG846 ? A846 : B846;
const int NEG846 = -A846;
const int? MAYBE846 = ();
const int DEF846 = MAYBE846 ?: 0;
const string TEMPLATE846 = string `${A846}-${S846}`;
const int SHIFTED846 = A846 << 2;
const int BITS846 = SHIFTED846 | (B846 & 7) ^ 1;

function run846() returns int {
    string s = string `${F846}${D846}${S846}${LIST846.length()}${MAP846.length()}${TEMPLATE846}${NESTED846.length()}`;
    return s.length() + PICK846 + NEG846 + DEF846 + BITS846;
}

const int A847 = 3;
const int B847 = A847 * 7 + 2;
const int C847 = (B847 - A847) % 5;
const float F847 = <float>B847 / 2.0;
const decimal D847 = 1.5d * 3;
const string S847 = "prefix" + "x";
const boolean FLAG847 = B847 > 10;
const int[] LIST847 = [A847, B847, C847];
const map<int> MAP847 = {a: A847, b: B847};
const map<map<int>> NESTED847 = {x: MAP847, y: {c: C847}};
const int PICK847 = FLAG847 ? A847 : B847;
const int NEG847 = -A847;
const int? MAYBE847 = ();
const int DEF847 = MAYBE847 ?: 0;
const string TEMPLATE847 = string `${A847}-${S847}`;
const int SHIFTED847 = A847 << 2;
const int BITS847 = SHIFTED847 | (B847 & 7) ^ 1;

function run847() returns int {
    string s = string `${F847}${D847}${S847}${LIST847.length()}${MAP847.length()}${TEMPLATE847}${NESTED847.length()}`;
    return s.length() + PICK847 + NEG847 + DEF847 + BITS847;
}

const int A848 = 3;
const int B848 = A848 * 7 + 2;
const int C848 = (B848 - A848) % 5;
const float F848 = <float>B848 / 2.0;
const decimal D848 = 1.5d * 3;
const string S848 = "prefix" + "x";
const boolean FLAG848 = B848 > 10;
const int[] LIST848 = [A848, B848, C848];
const map<int> MAP848 = {a: A848, b: B848};
const map<map<int>> NESTED848 = {x: MAP848, y: {c: C848}};
const int PICK848 = FLAG848 ? A848 : B848;
const int NEG848 = -A848;
const int? MAYBE848 = ();
const int DEF848 = MAYBE848 ?: 0;
const string TEMPLATE848 = string `${A848}-${S848}`;
const int SHIFTED848 = A848 << 2;
const int BITS848 = SHIFTED848 | (B848 & 7) ^ 1;

function run848() returns int {
    string s = string `${F848}${D848}${S848}${LIST848.length()}${MAP848.length()}${TEMPLATE848}${NESTED848.length()}`;
    return s.length() + PICK848 + NEG848 + DEF848 + BITS848;
}

const int A849 = 3;
const int B849 = A849 * 7 + 2;
const int C849 = (B849 - A849) % 5;
const float F849 = <float>B849 / 2.0;
const decimal D849 = 1.5d * 3;
const string S849 = "prefix" + "x";
const boolean FLAG849 = B849 > 10;
const int[] LIST849 = [A849, B849, C849];
const map<int> MAP849 = {a: A849, b: B849};
const map<map<int>> NESTED849 = {x: MAP849, y: {c: C849}};
const int PICK849 = FLAG849 ? A849 : B849;
const int NEG849 = -A849;
const int? MAYBE849 = ();
const int DEF849 = MAYBE849 ?: 0;
const string TEMPLATE849 = string `${A849}-${S849}`;
const int SHIFTED849 = A849 << 2;
const int BITS849 = SHIFTED849 | (B849 & 7) ^ 1;

function run849() returns int {
    string s = string `${F849}${D849}${S849}${LIST849.length()}${MAP849.length()}${TEMPLATE849}${NESTED849.length()}`;
    return s.length() + PICK849 + NEG849 + DEF849 + BITS849;
}

const int A850 = 3;
const int B850 = A850 * 7 + 2;
const int C850 = (B850 - A850) % 5;
const float F850 = <float>B850 / 2.0;
const decimal D850 = 1.5d * 3;
const string S850 = "prefix" + "x";
const boolean FLAG850 = B850 > 10;
const int[] LIST850 = [A850, B850, C850];
const map<int> MAP850 = {a: A850, b: B850};
const map<map<int>> NESTED850 = {x: MAP850, y: {c: C850}};
const int PICK850 = FLAG850 ? A850 : B850;
const int NEG850 = -A850;
const int? MAYBE850 = ();
const int DEF850 = MAYBE850 ?: 0;
const string TEMPLATE850 = string `${A850}-${S850}`;
const int SHIFTED850 = A850 << 2;
const int BITS850 = SHIFTED850 | (B850 & 7) ^ 1;

function run850() returns int {
    string s = string `${F850}${D850}${S850}${LIST850.length()}${MAP850.length()}${TEMPLATE850}${NESTED850.length()}`;
    return s.length() + PICK850 + NEG850 + DEF850 + BITS850;
}

const int A851 = 3;
const int B851 = A851 * 7 + 2;
const int C851 = (B851 - A851) % 5;
const float F851 = <float>B851 / 2.0;
const decimal D851 = 1.5d * 3;
const string S851 = "prefix" + "x";
const boolean FLAG851 = B851 > 10;
const int[] LIST851 = [A851, B851, C851];
const map<int> MAP851 = {a: A851, b: B851};
const map<map<int>> NESTED851 = {x: MAP851, y: {c: C851}};
const int PICK851 = FLAG851 ? A851 : B851;
const int NEG851 = -A851;
const int? MAYBE851 = ();
const int DEF851 = MAYBE851 ?: 0;
const string TEMPLATE851 = string `${A851}-${S851}`;
const int SHIFTED851 = A851 << 2;
const int BITS851 = SHIFTED851 | (B851 & 7) ^ 1;

function run851() returns int {
    string s = string `${F851}${D851}${S851}${LIST851.length()}${MAP851.length()}${TEMPLATE851}${NESTED851.length()}`;
    return s.length() + PICK851 + NEG851 + DEF851 + BITS851;
}

const int A852 = 3;
const int B852 = A852 * 7 + 2;
const int C852 = (B852 - A852) % 5;
const float F852 = <float>B852 / 2.0;
const decimal D852 = 1.5d * 3;
const string S852 = "prefix" + "x";
const boolean FLAG852 = B852 > 10;
const int[] LIST852 = [A852, B852, C852];
const map<int> MAP852 = {a: A852, b: B852};
const map<map<int>> NESTED852 = {x: MAP852, y: {c: C852}};
const int PICK852 = FLAG852 ? A852 : B852;
const int NEG852 = -A852;
const int? MAYBE852 = ();
const int DEF852 = MAYBE852 ?: 0;
const string TEMPLATE852 = string `${A852}-${S852}`;
const int SHIFTED852 = A852 << 2;
const int BITS852 = SHIFTED852 | (B852 & 7) ^ 1;

function run852() returns int {
    string s = string `${F852}${D852}${S852}${LIST852.length()}${MAP852.length()}${TEMPLATE852}${NESTED852.length()}`;
    return s.length() + PICK852 + NEG852 + DEF852 + BITS852;
}

const int A853 = 3;
const int B853 = A853 * 7 + 2;
const int C853 = (B853 - A853) % 5;
const float F853 = <float>B853 / 2.0;
const decimal D853 = 1.5d * 3;
const string S853 = "prefix" + "x";
const boolean FLAG853 = B853 > 10;
const int[] LIST853 = [A853, B853, C853];
const map<int> MAP853 = {a: A853, b: B853};
const map<map<int>> NESTED853 = {x: MAP853, y: {c: C853}};
const int PICK853 = FLAG853 ? A853 : B853;
const int NEG853 = -A853;
const int? MAYBE853 = ();
const int DEF853 = MAYBE853 ?: 0;
const string TEMPLATE853 = string `${A853}-${S853}`;
const int SHIFTED853 = A853 << 2;
const int BITS853 = SHIFTED853 | (B853 & 7) ^ 1;

function run853() returns int {
    string s = string `${F853}${D853}${S853}${LIST853.length()}${MAP853.length()}${TEMPLATE853}${NESTED853.length()}`;
    return s.length() + PICK853 + NEG853 + DEF853 + BITS853;
}

const int A854 = 3;
const int B854 = A854 * 7 + 2;
const int C854 = (B854 - A854) % 5;
const float F854 = <float>B854 / 2.0;
const decimal D854 = 1.5d * 3;
const string S854 = "prefix" + "x";
const boolean FLAG854 = B854 > 10;
const int[] LIST854 = [A854, B854, C854];
const map<int> MAP854 = {a: A854, b: B854};
const map<map<int>> NESTED854 = {x: MAP854, y: {c: C854}};
const int PICK854 = FLAG854 ? A854 : B854;
const int NEG854 = -A854;
const int? MAYBE854 = ();
const int DEF854 = MAYBE854 ?: 0;
const string TEMPLATE854 = string `${A854}-${S854}`;
const int SHIFTED854 = A854 << 2;
const int BITS854 = SHIFTED854 | (B854 & 7) ^ 1;

function run854() returns int {
    string s = string `${F854}${D854}${S854}${LIST854.length()}${MAP854.length()}${TEMPLATE854}${NESTED854.length()}`;
    return s.length() + PICK854 + NEG854 + DEF854 + BITS854;
}

const int A855 = 3;
const int B855 = A855 * 7 + 2;
const int C855 = (B855 - A855) % 5;
const float F855 = <float>B855 / 2.0;
const decimal D855 = 1.5d * 3;
const string S855 = "prefix" + "x";
const boolean FLAG855 = B855 > 10;
const int[] LIST855 = [A855, B855, C855];
const map<int> MAP855 = {a: A855, b: B855};
const map<map<int>> NESTED855 = {x: MAP855, y: {c: C855}};
const int PICK855 = FLAG855 ? A855 : B855;
const int NEG855 = -A855;
const int? MAYBE855 = ();
const int DEF855 = MAYBE855 ?: 0;
const string TEMPLATE855 = string `${A855}-${S855}`;
const int SHIFTED855 = A855 << 2;
const int BITS855 = SHIFTED855 | (B855 & 7) ^ 1;

function run855() returns int {
    string s = string `${F855}${D855}${S855}${LIST855.length()}${MAP855.length()}${TEMPLATE855}${NESTED855.length()}`;
    return s.length() + PICK855 + NEG855 + DEF855 + BITS855;
}

const int A856 = 3;
const int B856 = A856 * 7 + 2;
const int C856 = (B856 - A856) % 5;
const float F856 = <float>B856 / 2.0;
const decimal D856 = 1.5d * 3;
const string S856 = "prefix" + "x";
const boolean FLAG856 = B856 > 10;
const int[] LIST856 = [A856, B856, C856];
const map<int> MAP856 = {a: A856, b: B856};
const map<map<int>> NESTED856 = {x: MAP856, y: {c: C856}};
const int PICK856 = FLAG856 ? A856 : B856;
const int NEG856 = -A856;
const int? MAYBE856 = ();
const int DEF856 = MAYBE856 ?: 0;
const string TEMPLATE856 = string `${A856}-${S856}`;
const int SHIFTED856 = A856 << 2;
const int BITS856 = SHIFTED856 | (B856 & 7) ^ 1;

function run856() returns int {
    string s = string `${F856}${D856}${S856}${LIST856.length()}${MAP856.length()}${TEMPLATE856}${NESTED856.length()}`;
    return s.length() + PICK856 + NEG856 + DEF856 + BITS856;
}

const int A857 = 3;
const int B857 = A857 * 7 + 2;
const int C857 = (B857 - A857) % 5;
const float F857 = <float>B857 / 2.0;
const decimal D857 = 1.5d * 3;
const string S857 = "prefix" + "x";
const boolean FLAG857 = B857 > 10;
const int[] LIST857 = [A857, B857, C857];
const map<int> MAP857 = {a: A857, b: B857};
const map<map<int>> NESTED857 = {x: MAP857, y: {c: C857}};
const int PICK857 = FLAG857 ? A857 : B857;
const int NEG857 = -A857;
const int? MAYBE857 = ();
const int DEF857 = MAYBE857 ?: 0;
const string TEMPLATE857 = string `${A857}-${S857}`;
const int SHIFTED857 = A857 << 2;
const int BITS857 = SHIFTED857 | (B857 & 7) ^ 1;

function run857() returns int {
    string s = string `${F857}${D857}${S857}${LIST857.length()}${MAP857.length()}${TEMPLATE857}${NESTED857.length()}`;
    return s.length() + PICK857 + NEG857 + DEF857 + BITS857;
}

const int A858 = 3;
const int B858 = A858 * 7 + 2;
const int C858 = (B858 - A858) % 5;
const float F858 = <float>B858 / 2.0;
const decimal D858 = 1.5d * 3;
const string S858 = "prefix" + "x";
const boolean FLAG858 = B858 > 10;
const int[] LIST858 = [A858, B858, C858];
const map<int> MAP858 = {a: A858, b: B858};
const map<map<int>> NESTED858 = {x: MAP858, y: {c: C858}};
const int PICK858 = FLAG858 ? A858 : B858;
const int NEG858 = -A858;
const int? MAYBE858 = ();
const int DEF858 = MAYBE858 ?: 0;
const string TEMPLATE858 = string `${A858}-${S858}`;
const int SHIFTED858 = A858 << 2;
const int BITS858 = SHIFTED858 | (B858 & 7) ^ 1;

function run858() returns int {
    string s = string `${F858}${D858}${S858}${LIST858.length()}${MAP858.length()}${TEMPLATE858}${NESTED858.length()}`;
    return s.length() + PICK858 + NEG858 + DEF858 + BITS858;
}

const int A859 = 3;
const int B859 = A859 * 7 + 2;
const int C859 = (B859 - A859) % 5;
const float F859 = <float>B859 / 2.0;
const decimal D859 = 1.5d * 3;
const string S859 = "prefix" + "x";
const boolean FLAG859 = B859 > 10;
const int[] LIST859 = [A859, B859, C859];
const map<int> MAP859 = {a: A859, b: B859};
const map<map<int>> NESTED859 = {x: MAP859, y: {c: C859}};
const int PICK859 = FLAG859 ? A859 : B859;
const int NEG859 = -A859;
const int? MAYBE859 = ();
const int DEF859 = MAYBE859 ?: 0;
const string TEMPLATE859 = string `${A859}-${S859}`;
const int SHIFTED859 = A859 << 2;
const int BITS859 = SHIFTED859 | (B859 & 7) ^ 1;

function run859() returns int {
    string s = string `${F859}${D859}${S859}${LIST859.length()}${MAP859.length()}${TEMPLATE859}${NESTED859.length()}`;
    return s.length() + PICK859 + NEG859 + DEF859 + BITS859;
}

const int A860 = 3;
const int B860 = A860 * 7 + 2;
const int C860 = (B860 - A860) % 5;
const float F860 = <float>B860 / 2.0;
const decimal D860 = 1.5d * 3;
const string S860 = "prefix" + "x";
const boolean FLAG860 = B860 > 10;
const int[] LIST860 = [A860, B860, C860];
const map<int> MAP860 = {a: A860, b: B860};
const map<map<int>> NESTED860 = {x: MAP860, y: {c: C860}};
const int PICK860 = FLAG860 ? A860 : B860;
const int NEG860 = -A860;
const int? MAYBE860 = ();
const int DEF860 = MAYBE860 ?: 0;
const string TEMPLATE860 = string `${A860}-${S860}`;
const int SHIFTED860 = A860 << 2;
const int BITS860 = SHIFTED860 | (B860 & 7) ^ 1;

function run860() returns int {
    string s = string `${F860}${D860}${S860}${LIST860.length()}${MAP860.length()}${TEMPLATE860}${NESTED860.length()}`;
    return s.length() + PICK860 + NEG860 + DEF860 + BITS860;
}

const int A861 = 3;
const int B861 = A861 * 7 + 2;
const int C861 = (B861 - A861) % 5;
const float F861 = <float>B861 / 2.0;
const decimal D861 = 1.5d * 3;
const string S861 = "prefix" + "x";
const boolean FLAG861 = B861 > 10;
const int[] LIST861 = [A861, B861, C861];
const map<int> MAP861 = {a: A861, b: B861};
const map<map<int>> NESTED861 = {x: MAP861, y: {c: C861}};
const int PICK861 = FLAG861 ? A861 : B861;
const int NEG861 = -A861;
const int? MAYBE861 = ();
const int DEF861 = MAYBE861 ?: 0;
const string TEMPLATE861 = string `${A861}-${S861}`;
const int SHIFTED861 = A861 << 2;
const int BITS861 = SHIFTED861 | (B861 & 7) ^ 1;

function run861() returns int {
    string s = string `${F861}${D861}${S861}${LIST861.length()}${MAP861.length()}${TEMPLATE861}${NESTED861.length()}`;
    return s.length() + PICK861 + NEG861 + DEF861 + BITS861;
}

const int A862 = 3;
const int B862 = A862 * 7 + 2;
const int C862 = (B862 - A862) % 5;
const float F862 = <float>B862 / 2.0;
const decimal D862 = 1.5d * 3;
const string S862 = "prefix" + "x";
const boolean FLAG862 = B862 > 10;
const int[] LIST862 = [A862, B862, C862];
const map<int> MAP862 = {a: A862, b: B862};
const map<map<int>> NESTED862 = {x: MAP862, y: {c: C862}};
const int PICK862 = FLAG862 ? A862 : B862;
const int NEG862 = -A862;
const int? MAYBE862 = ();
const int DEF862 = MAYBE862 ?: 0;
const string TEMPLATE862 = string `${A862}-${S862}`;
const int SHIFTED862 = A862 << 2;
const int BITS862 = SHIFTED862 | (B862 & 7) ^ 1;

function run862() returns int {
    string s = string `${F862}${D862}${S862}${LIST862.length()}${MAP862.length()}${TEMPLATE862}${NESTED862.length()}`;
    return s.length() + PICK862 + NEG862 + DEF862 + BITS862;
}

const int A863 = 3;
const int B863 = A863 * 7 + 2;
const int C863 = (B863 - A863) % 5;
const float F863 = <float>B863 / 2.0;
const decimal D863 = 1.5d * 3;
const string S863 = "prefix" + "x";
const boolean FLAG863 = B863 > 10;
const int[] LIST863 = [A863, B863, C863];
const map<int> MAP863 = {a: A863, b: B863};
const map<map<int>> NESTED863 = {x: MAP863, y: {c: C863}};
const int PICK863 = FLAG863 ? A863 : B863;
const int NEG863 = -A863;
const int? MAYBE863 = ();
const int DEF863 = MAYBE863 ?: 0;
const string TEMPLATE863 = string `${A863}-${S863}`;
const int SHIFTED863 = A863 << 2;
const int BITS863 = SHIFTED863 | (B863 & 7) ^ 1;

function run863() returns int {
    string s = string `${F863}${D863}${S863}${LIST863.length()}${MAP863.length()}${TEMPLATE863}${NESTED863.length()}`;
    return s.length() + PICK863 + NEG863 + DEF863 + BITS863;
}

const int A864 = 3;
const int B864 = A864 * 7 + 2;
const int C864 = (B864 - A864) % 5;
const float F864 = <float>B864 / 2.0;
const decimal D864 = 1.5d * 3;
const string S864 = "prefix" + "x";
const boolean FLAG864 = B864 > 10;
const int[] LIST864 = [A864, B864, C864];
const map<int> MAP864 = {a: A864, b: B864};
const map<map<int>> NESTED864 = {x: MAP864, y: {c: C864}};
const int PICK864 = FLAG864 ? A864 : B864;
const int NEG864 = -A864;
const int? MAYBE864 = ();
const int DEF864 = MAYBE864 ?: 0;
const string TEMPLATE864 = string `${A864}-${S864}`;
const int SHIFTED864 = A864 << 2;
const int BITS864 = SHIFTED864 | (B864 & 7) ^ 1;

function run864() returns int {
    string s = string `${F864}${D864}${S864}${LIST864.length()}${MAP864.length()}${TEMPLATE864}${NESTED864.length()}`;
    return s.length() + PICK864 + NEG864 + DEF864 + BITS864;
}

const int A865 = 3;
const int B865 = A865 * 7 + 2;
const int C865 = (B865 - A865) % 5;
const float F865 = <float>B865 / 2.0;
const decimal D865 = 1.5d * 3;
const string S865 = "prefix" + "x";
const boolean FLAG865 = B865 > 10;
const int[] LIST865 = [A865, B865, C865];
const map<int> MAP865 = {a: A865, b: B865};
const map<map<int>> NESTED865 = {x: MAP865, y: {c: C865}};
const int PICK865 = FLAG865 ? A865 : B865;
const int NEG865 = -A865;
const int? MAYBE865 = ();
const int DEF865 = MAYBE865 ?: 0;
const string TEMPLATE865 = string `${A865}-${S865}`;
const int SHIFTED865 = A865 << 2;
const int BITS865 = SHIFTED865 | (B865 & 7) ^ 1;

function run865() returns int {
    string s = string `${F865}${D865}${S865}${LIST865.length()}${MAP865.length()}${TEMPLATE865}${NESTED865.length()}`;
    return s.length() + PICK865 + NEG865 + DEF865 + BITS865;
}

const int A866 = 3;
const int B866 = A866 * 7 + 2;
const int C866 = (B866 - A866) % 5;
const float F866 = <float>B866 / 2.0;
const decimal D866 = 1.5d * 3;
const string S866 = "prefix" + "x";
const boolean FLAG866 = B866 > 10;
const int[] LIST866 = [A866, B866, C866];
const map<int> MAP866 = {a: A866, b: B866};
const map<map<int>> NESTED866 = {x: MAP866, y: {c: C866}};
const int PICK866 = FLAG866 ? A866 : B866;
const int NEG866 = -A866;
const int? MAYBE866 = ();
const int DEF866 = MAYBE866 ?: 0;
const string TEMPLATE866 = string `${A866}-${S866}`;
const int SHIFTED866 = A866 << 2;
const int BITS866 = SHIFTED866 | (B866 & 7) ^ 1;

function run866() returns int {
    string s = string `${F866}${D866}${S866}${LIST866.length()}${MAP866.length()}${TEMPLATE866}${NESTED866.length()}`;
    return s.length() + PICK866 + NEG866 + DEF866 + BITS866;
}

const int A867 = 3;
const int B867 = A867 * 7 + 2;
const int C867 = (B867 - A867) % 5;
const float F867 = <float>B867 / 2.0;
const decimal D867 = 1.5d * 3;
const string S867 = "prefix" + "x";
const boolean FLAG867 = B867 > 10;
const int[] LIST867 = [A867, B867, C867];
const map<int> MAP867 = {a: A867, b: B867};
const map<map<int>> NESTED867 = {x: MAP867, y: {c: C867}};
const int PICK867 = FLAG867 ? A867 : B867;
const int NEG867 = -A867;
const int? MAYBE867 = ();
const int DEF867 = MAYBE867 ?: 0;
const string TEMPLATE867 = string `${A867}-${S867}`;
const int SHIFTED867 = A867 << 2;
const int BITS867 = SHIFTED867 | (B867 & 7) ^ 1;

function run867() returns int {
    string s = string `${F867}${D867}${S867}${LIST867.length()}${MAP867.length()}${TEMPLATE867}${NESTED867.length()}`;
    return s.length() + PICK867 + NEG867 + DEF867 + BITS867;
}

const int A868 = 3;
const int B868 = A868 * 7 + 2;
const int C868 = (B868 - A868) % 5;
const float F868 = <float>B868 / 2.0;
const decimal D868 = 1.5d * 3;
const string S868 = "prefix" + "x";
const boolean FLAG868 = B868 > 10;
const int[] LIST868 = [A868, B868, C868];
const map<int> MAP868 = {a: A868, b: B868};
const map<map<int>> NESTED868 = {x: MAP868, y: {c: C868}};
const int PICK868 = FLAG868 ? A868 : B868;
const int NEG868 = -A868;
const int? MAYBE868 = ();
const int DEF868 = MAYBE868 ?: 0;
const string TEMPLATE868 = string `${A868}-${S868}`;
const int SHIFTED868 = A868 << 2;
const int BITS868 = SHIFTED868 | (B868 & 7) ^ 1;

function run868() returns int {
    string s = string `${F868}${D868}${S868}${LIST868.length()}${MAP868.length()}${TEMPLATE868}${NESTED868.length()}`;
    return s.length() + PICK868 + NEG868 + DEF868 + BITS868;
}

const int A869 = 3;
const int B869 = A869 * 7 + 2;
const int C869 = (B869 - A869) % 5;
const float F869 = <float>B869 / 2.0;
const decimal D869 = 1.5d * 3;
const string S869 = "prefix" + "x";
const boolean FLAG869 = B869 > 10;
const int[] LIST869 = [A869, B869, C869];
const map<int> MAP869 = {a: A869, b: B869};
const map<map<int>> NESTED869 = {x: MAP869, y: {c: C869}};
const int PICK869 = FLAG869 ? A869 : B869;
const int NEG869 = -A869;
const int? MAYBE869 = ();
const int DEF869 = MAYBE869 ?: 0;
const string TEMPLATE869 = string `${A869}-${S869}`;
const int SHIFTED869 = A869 << 2;
const int BITS869 = SHIFTED869 | (B869 & 7) ^ 1;

function run869() returns int {
    string s = string `${F869}${D869}${S869}${LIST869.length()}${MAP869.length()}${TEMPLATE869}${NESTED869.length()}`;
    return s.length() + PICK869 + NEG869 + DEF869 + BITS869;
}

const int A870 = 3;
const int B870 = A870 * 7 + 2;
const int C870 = (B870 - A870) % 5;
const float F870 = <float>B870 / 2.0;
const decimal D870 = 1.5d * 3;
const string S870 = "prefix" + "x";
const boolean FLAG870 = B870 > 10;
const int[] LIST870 = [A870, B870, C870];
const map<int> MAP870 = {a: A870, b: B870};
const map<map<int>> NESTED870 = {x: MAP870, y: {c: C870}};
const int PICK870 = FLAG870 ? A870 : B870;
const int NEG870 = -A870;
const int? MAYBE870 = ();
const int DEF870 = MAYBE870 ?: 0;
const string TEMPLATE870 = string `${A870}-${S870}`;
const int SHIFTED870 = A870 << 2;
const int BITS870 = SHIFTED870 | (B870 & 7) ^ 1;

function run870() returns int {
    string s = string `${F870}${D870}${S870}${LIST870.length()}${MAP870.length()}${TEMPLATE870}${NESTED870.length()}`;
    return s.length() + PICK870 + NEG870 + DEF870 + BITS870;
}

const int A871 = 3;
const int B871 = A871 * 7 + 2;
const int C871 = (B871 - A871) % 5;
const float F871 = <float>B871 / 2.0;
const decimal D871 = 1.5d * 3;
const string S871 = "prefix" + "x";
const boolean FLAG871 = B871 > 10;
const int[] LIST871 = [A871, B871, C871];
const map<int> MAP871 = {a: A871, b: B871};
const map<map<int>> NESTED871 = {x: MAP871, y: {c: C871}};
const int PICK871 = FLAG871 ? A871 : B871;
const int NEG871 = -A871;
const int? MAYBE871 = ();
const int DEF871 = MAYBE871 ?: 0;
const string TEMPLATE871 = string `${A871}-${S871}`;
const int SHIFTED871 = A871 << 2;
const int BITS871 = SHIFTED871 | (B871 & 7) ^ 1;

function run871() returns int {
    string s = string `${F871}${D871}${S871}${LIST871.length()}${MAP871.length()}${TEMPLATE871}${NESTED871.length()}`;
    return s.length() + PICK871 + NEG871 + DEF871 + BITS871;
}

const int A872 = 3;
const int B872 = A872 * 7 + 2;
const int C872 = (B872 - A872) % 5;
const float F872 = <float>B872 / 2.0;
const decimal D872 = 1.5d * 3;
const string S872 = "prefix" + "x";
const boolean FLAG872 = B872 > 10;
const int[] LIST872 = [A872, B872, C872];
const map<int> MAP872 = {a: A872, b: B872};
const map<map<int>> NESTED872 = {x: MAP872, y: {c: C872}};
const int PICK872 = FLAG872 ? A872 : B872;
const int NEG872 = -A872;
const int? MAYBE872 = ();
const int DEF872 = MAYBE872 ?: 0;
const string TEMPLATE872 = string `${A872}-${S872}`;
const int SHIFTED872 = A872 << 2;
const int BITS872 = SHIFTED872 | (B872 & 7) ^ 1;

function run872() returns int {
    string s = string `${F872}${D872}${S872}${LIST872.length()}${MAP872.length()}${TEMPLATE872}${NESTED872.length()}`;
    return s.length() + PICK872 + NEG872 + DEF872 + BITS872;
}

const int A873 = 3;
const int B873 = A873 * 7 + 2;
const int C873 = (B873 - A873) % 5;
const float F873 = <float>B873 / 2.0;
const decimal D873 = 1.5d * 3;
const string S873 = "prefix" + "x";
const boolean FLAG873 = B873 > 10;
const int[] LIST873 = [A873, B873, C873];
const map<int> MAP873 = {a: A873, b: B873};
const map<map<int>> NESTED873 = {x: MAP873, y: {c: C873}};
const int PICK873 = FLAG873 ? A873 : B873;
const int NEG873 = -A873;
const int? MAYBE873 = ();
const int DEF873 = MAYBE873 ?: 0;
const string TEMPLATE873 = string `${A873}-${S873}`;
const int SHIFTED873 = A873 << 2;
const int BITS873 = SHIFTED873 | (B873 & 7) ^ 1;

function run873() returns int {
    string s = string `${F873}${D873}${S873}${LIST873.length()}${MAP873.length()}${TEMPLATE873}${NESTED873.length()}`;
    return s.length() + PICK873 + NEG873 + DEF873 + BITS873;
}

const int A874 = 3;
const int B874 = A874 * 7 + 2;
const int C874 = (B874 - A874) % 5;
const float F874 = <float>B874 / 2.0;
const decimal D874 = 1.5d * 3;
const string S874 = "prefix" + "x";
const boolean FLAG874 = B874 > 10;
const int[] LIST874 = [A874, B874, C874];
const map<int> MAP874 = {a: A874, b: B874};
const map<map<int>> NESTED874 = {x: MAP874, y: {c: C874}};
const int PICK874 = FLAG874 ? A874 : B874;
const int NEG874 = -A874;
const int? MAYBE874 = ();
const int DEF874 = MAYBE874 ?: 0;
const string TEMPLATE874 = string `${A874}-${S874}`;
const int SHIFTED874 = A874 << 2;
const int BITS874 = SHIFTED874 | (B874 & 7) ^ 1;

function run874() returns int {
    string s = string `${F874}${D874}${S874}${LIST874.length()}${MAP874.length()}${TEMPLATE874}${NESTED874.length()}`;
    return s.length() + PICK874 + NEG874 + DEF874 + BITS874;
}

const int A875 = 3;
const int B875 = A875 * 7 + 2;
const int C875 = (B875 - A875) % 5;
const float F875 = <float>B875 / 2.0;
const decimal D875 = 1.5d * 3;
const string S875 = "prefix" + "x";
const boolean FLAG875 = B875 > 10;
const int[] LIST875 = [A875, B875, C875];
const map<int> MAP875 = {a: A875, b: B875};
const map<map<int>> NESTED875 = {x: MAP875, y: {c: C875}};
const int PICK875 = FLAG875 ? A875 : B875;
const int NEG875 = -A875;
const int? MAYBE875 = ();
const int DEF875 = MAYBE875 ?: 0;
const string TEMPLATE875 = string `${A875}-${S875}`;
const int SHIFTED875 = A875 << 2;
const int BITS875 = SHIFTED875 | (B875 & 7) ^ 1;

function run875() returns int {
    string s = string `${F875}${D875}${S875}${LIST875.length()}${MAP875.length()}${TEMPLATE875}${NESTED875.length()}`;
    return s.length() + PICK875 + NEG875 + DEF875 + BITS875;
}

const int A876 = 3;
const int B876 = A876 * 7 + 2;
const int C876 = (B876 - A876) % 5;
const float F876 = <float>B876 / 2.0;
const decimal D876 = 1.5d * 3;
const string S876 = "prefix" + "x";
const boolean FLAG876 = B876 > 10;
const int[] LIST876 = [A876, B876, C876];
const map<int> MAP876 = {a: A876, b: B876};
const map<map<int>> NESTED876 = {x: MAP876, y: {c: C876}};
const int PICK876 = FLAG876 ? A876 : B876;
const int NEG876 = -A876;
const int? MAYBE876 = ();
const int DEF876 = MAYBE876 ?: 0;
const string TEMPLATE876 = string `${A876}-${S876}`;
const int SHIFTED876 = A876 << 2;
const int BITS876 = SHIFTED876 | (B876 & 7) ^ 1;

function run876() returns int {
    string s = string `${F876}${D876}${S876}${LIST876.length()}${MAP876.length()}${TEMPLATE876}${NESTED876.length()}`;
    return s.length() + PICK876 + NEG876 + DEF876 + BITS876;
}

const int A877 = 3;
const int B877 = A877 * 7 + 2;
const int C877 = (B877 - A877) % 5;
const float F877 = <float>B877 / 2.0;
const decimal D877 = 1.5d * 3;
const string S877 = "prefix" + "x";
const boolean FLAG877 = B877 > 10;
const int[] LIST877 = [A877, B877, C877];
const map<int> MAP877 = {a: A877, b: B877};
const map<map<int>> NESTED877 = {x: MAP877, y: {c: C877}};
const int PICK877 = FLAG877 ? A877 : B877;
const int NEG877 = -A877;
const int? MAYBE877 = ();
const int DEF877 = MAYBE877 ?: 0;
const string TEMPLATE877 = string `${A877}-${S877}`;
const int SHIFTED877 = A877 << 2;
const int BITS877 = SHIFTED877 | (B877 & 7) ^ 1;

function run877() returns int {
    string s = string `${F877}${D877}${S877}${LIST877.length()}${MAP877.length()}${TEMPLATE877}${NESTED877.length()}`;
    return s.length() + PICK877 + NEG877 + DEF877 + BITS877;
}

const int A878 = 3;
const int B878 = A878 * 7 + 2;
const int C878 = (B878 - A878) % 5;
const float F878 = <float>B878 / 2.0;
const decimal D878 = 1.5d * 3;
const string S878 = "prefix" + "x";
const boolean FLAG878 = B878 > 10;
const int[] LIST878 = [A878, B878, C878];
const map<int> MAP878 = {a: A878, b: B878};
const map<map<int>> NESTED878 = {x: MAP878, y: {c: C878}};
const int PICK878 = FLAG878 ? A878 : B878;
const int NEG878 = -A878;
const int? MAYBE878 = ();
const int DEF878 = MAYBE878 ?: 0;
const string TEMPLATE878 = string `${A878}-${S878}`;
const int SHIFTED878 = A878 << 2;
const int BITS878 = SHIFTED878 | (B878 & 7) ^ 1;

function run878() returns int {
    string s = string `${F878}${D878}${S878}${LIST878.length()}${MAP878.length()}${TEMPLATE878}${NESTED878.length()}`;
    return s.length() + PICK878 + NEG878 + DEF878 + BITS878;
}

const int A879 = 3;
const int B879 = A879 * 7 + 2;
const int C879 = (B879 - A879) % 5;
const float F879 = <float>B879 / 2.0;
const decimal D879 = 1.5d * 3;
const string S879 = "prefix" + "x";
const boolean FLAG879 = B879 > 10;
const int[] LIST879 = [A879, B879, C879];
const map<int> MAP879 = {a: A879, b: B879};
const map<map<int>> NESTED879 = {x: MAP879, y: {c: C879}};
const int PICK879 = FLAG879 ? A879 : B879;
const int NEG879 = -A879;
const int? MAYBE879 = ();
const int DEF879 = MAYBE879 ?: 0;
const string TEMPLATE879 = string `${A879}-${S879}`;
const int SHIFTED879 = A879 << 2;
const int BITS879 = SHIFTED879 | (B879 & 7) ^ 1;

function run879() returns int {
    string s = string `${F879}${D879}${S879}${LIST879.length()}${MAP879.length()}${TEMPLATE879}${NESTED879.length()}`;
    return s.length() + PICK879 + NEG879 + DEF879 + BITS879;
}

const int A880 = 3;
const int B880 = A880 * 7 + 2;
const int C880 = (B880 - A880) % 5;
const float F880 = <float>B880 / 2.0;
const decimal D880 = 1.5d * 3;
const string S880 = "prefix" + "x";
const boolean FLAG880 = B880 > 10;
const int[] LIST880 = [A880, B880, C880];
const map<int> MAP880 = {a: A880, b: B880};
const map<map<int>> NESTED880 = {x: MAP880, y: {c: C880}};
const int PICK880 = FLAG880 ? A880 : B880;
const int NEG880 = -A880;
const int? MAYBE880 = ();
const int DEF880 = MAYBE880 ?: 0;
const string TEMPLATE880 = string `${A880}-${S880}`;
const int SHIFTED880 = A880 << 2;
const int BITS880 = SHIFTED880 | (B880 & 7) ^ 1;

function run880() returns int {
    string s = string `${F880}${D880}${S880}${LIST880.length()}${MAP880.length()}${TEMPLATE880}${NESTED880.length()}`;
    return s.length() + PICK880 + NEG880 + DEF880 + BITS880;
}

const int A881 = 3;
const int B881 = A881 * 7 + 2;
const int C881 = (B881 - A881) % 5;
const float F881 = <float>B881 / 2.0;
const decimal D881 = 1.5d * 3;
const string S881 = "prefix" + "x";
const boolean FLAG881 = B881 > 10;
const int[] LIST881 = [A881, B881, C881];
const map<int> MAP881 = {a: A881, b: B881};
const map<map<int>> NESTED881 = {x: MAP881, y: {c: C881}};
const int PICK881 = FLAG881 ? A881 : B881;
const int NEG881 = -A881;
const int? MAYBE881 = ();
const int DEF881 = MAYBE881 ?: 0;
const string TEMPLATE881 = string `${A881}-${S881}`;
const int SHIFTED881 = A881 << 2;
const int BITS881 = SHIFTED881 | (B881 & 7) ^ 1;

function run881() returns int {
    string s = string `${F881}${D881}${S881}${LIST881.length()}${MAP881.length()}${TEMPLATE881}${NESTED881.length()}`;
    return s.length() + PICK881 + NEG881 + DEF881 + BITS881;
}

const int A882 = 3;
const int B882 = A882 * 7 + 2;
const int C882 = (B882 - A882) % 5;
const float F882 = <float>B882 / 2.0;
const decimal D882 = 1.5d * 3;
const string S882 = "prefix" + "x";
const boolean FLAG882 = B882 > 10;
const int[] LIST882 = [A882, B882, C882];
const map<int> MAP882 = {a: A882, b: B882};
const map<map<int>> NESTED882 = {x: MAP882, y: {c: C882}};
const int PICK882 = FLAG882 ? A882 : B882;
const int NEG882 = -A882;
const int? MAYBE882 = ();
const int DEF882 = MAYBE882 ?: 0;
const string TEMPLATE882 = string `${A882}-${S882}`;
const int SHIFTED882 = A882 << 2;
const int BITS882 = SHIFTED882 | (B882 & 7) ^ 1;

function run882() returns int {
    string s = string `${F882}${D882}${S882}${LIST882.length()}${MAP882.length()}${TEMPLATE882}${NESTED882.length()}`;
    return s.length() + PICK882 + NEG882 + DEF882 + BITS882;
}

const int A883 = 3;
const int B883 = A883 * 7 + 2;
const int C883 = (B883 - A883) % 5;
const float F883 = <float>B883 / 2.0;
const decimal D883 = 1.5d * 3;
const string S883 = "prefix" + "x";
const boolean FLAG883 = B883 > 10;
const int[] LIST883 = [A883, B883, C883];
const map<int> MAP883 = {a: A883, b: B883};
const map<map<int>> NESTED883 = {x: MAP883, y: {c: C883}};
const int PICK883 = FLAG883 ? A883 : B883;
const int NEG883 = -A883;
const int? MAYBE883 = ();
const int DEF883 = MAYBE883 ?: 0;
const string TEMPLATE883 = string `${A883}-${S883}`;
const int SHIFTED883 = A883 << 2;
const int BITS883 = SHIFTED883 | (B883 & 7) ^ 1;

function run883() returns int {
    string s = string `${F883}${D883}${S883}${LIST883.length()}${MAP883.length()}${TEMPLATE883}${NESTED883.length()}`;
    return s.length() + PICK883 + NEG883 + DEF883 + BITS883;
}

const int A884 = 3;
const int B884 = A884 * 7 + 2;
const int C884 = (B884 - A884) % 5;
const float F884 = <float>B884 / 2.0;
const decimal D884 = 1.5d * 3;
const string S884 = "prefix" + "x";
const boolean FLAG884 = B884 > 10;
const int[] LIST884 = [A884, B884, C884];
const map<int> MAP884 = {a: A884, b: B884};
const map<map<int>> NESTED884 = {x: MAP884, y: {c: C884}};
const int PICK884 = FLAG884 ? A884 : B884;
const int NEG884 = -A884;
const int? MAYBE884 = ();
const int DEF884 = MAYBE884 ?: 0;
const string TEMPLATE884 = string `${A884}-${S884}`;
const int SHIFTED884 = A884 << 2;
const int BITS884 = SHIFTED884 | (B884 & 7) ^ 1;

function run884() returns int {
    string s = string `${F884}${D884}${S884}${LIST884.length()}${MAP884.length()}${TEMPLATE884}${NESTED884.length()}`;
    return s.length() + PICK884 + NEG884 + DEF884 + BITS884;
}

const int A885 = 3;
const int B885 = A885 * 7 + 2;
const int C885 = (B885 - A885) % 5;
const float F885 = <float>B885 / 2.0;
const decimal D885 = 1.5d * 3;
const string S885 = "prefix" + "x";
const boolean FLAG885 = B885 > 10;
const int[] LIST885 = [A885, B885, C885];
const map<int> MAP885 = {a: A885, b: B885};
const map<map<int>> NESTED885 = {x: MAP885, y: {c: C885}};
const int PICK885 = FLAG885 ? A885 : B885;
const int NEG885 = -A885;
const int? MAYBE885 = ();
const int DEF885 = MAYBE885 ?: 0;
const string TEMPLATE885 = string `${A885}-${S885}`;
const int SHIFTED885 = A885 << 2;
const int BITS885 = SHIFTED885 | (B885 & 7) ^ 1;

function run885() returns int {
    string s = string `${F885}${D885}${S885}${LIST885.length()}${MAP885.length()}${TEMPLATE885}${NESTED885.length()}`;
    return s.length() + PICK885 + NEG885 + DEF885 + BITS885;
}

const int A886 = 3;
const int B886 = A886 * 7 + 2;
const int C886 = (B886 - A886) % 5;
const float F886 = <float>B886 / 2.0;
const decimal D886 = 1.5d * 3;
const string S886 = "prefix" + "x";
const boolean FLAG886 = B886 > 10;
const int[] LIST886 = [A886, B886, C886];
const map<int> MAP886 = {a: A886, b: B886};
const map<map<int>> NESTED886 = {x: MAP886, y: {c: C886}};
const int PICK886 = FLAG886 ? A886 : B886;
const int NEG886 = -A886;
const int? MAYBE886 = ();
const int DEF886 = MAYBE886 ?: 0;
const string TEMPLATE886 = string `${A886}-${S886}`;
const int SHIFTED886 = A886 << 2;
const int BITS886 = SHIFTED886 | (B886 & 7) ^ 1;

function run886() returns int {
    string s = string `${F886}${D886}${S886}${LIST886.length()}${MAP886.length()}${TEMPLATE886}${NESTED886.length()}`;
    return s.length() + PICK886 + NEG886 + DEF886 + BITS886;
}

const int A887 = 3;
const int B887 = A887 * 7 + 2;
const int C887 = (B887 - A887) % 5;
const float F887 = <float>B887 / 2.0;
const decimal D887 = 1.5d * 3;
const string S887 = "prefix" + "x";
const boolean FLAG887 = B887 > 10;
const int[] LIST887 = [A887, B887, C887];
const map<int> MAP887 = {a: A887, b: B887};
const map<map<int>> NESTED887 = {x: MAP887, y: {c: C887}};
const int PICK887 = FLAG887 ? A887 : B887;
const int NEG887 = -A887;
const int? MAYBE887 = ();
const int DEF887 = MAYBE887 ?: 0;
const string TEMPLATE887 = string `${A887}-${S887}`;
const int SHIFTED887 = A887 << 2;
const int BITS887 = SHIFTED887 | (B887 & 7) ^ 1;

function run887() returns int {
    string s = string `${F887}${D887}${S887}${LIST887.length()}${MAP887.length()}${TEMPLATE887}${NESTED887.length()}`;
    return s.length() + PICK887 + NEG887 + DEF887 + BITS887;
}

const int A888 = 3;
const int B888 = A888 * 7 + 2;
const int C888 = (B888 - A888) % 5;
const float F888 = <float>B888 / 2.0;
const decimal D888 = 1.5d * 3;
const string S888 = "prefix" + "x";
const boolean FLAG888 = B888 > 10;
const int[] LIST888 = [A888, B888, C888];
const map<int> MAP888 = {a: A888, b: B888};
const map<map<int>> NESTED888 = {x: MAP888, y: {c: C888}};
const int PICK888 = FLAG888 ? A888 : B888;
const int NEG888 = -A888;
const int? MAYBE888 = ();
const int DEF888 = MAYBE888 ?: 0;
const string TEMPLATE888 = string `${A888}-${S888}`;
const int SHIFTED888 = A888 << 2;
const int BITS888 = SHIFTED888 | (B888 & 7) ^ 1;

function run888() returns int {
    string s = string `${F888}${D888}${S888}${LIST888.length()}${MAP888.length()}${TEMPLATE888}${NESTED888.length()}`;
    return s.length() + PICK888 + NEG888 + DEF888 + BITS888;
}

const int A889 = 3;
const int B889 = A889 * 7 + 2;
const int C889 = (B889 - A889) % 5;
const float F889 = <float>B889 / 2.0;
const decimal D889 = 1.5d * 3;
const string S889 = "prefix" + "x";
const boolean FLAG889 = B889 > 10;
const int[] LIST889 = [A889, B889, C889];
const map<int> MAP889 = {a: A889, b: B889};
const map<map<int>> NESTED889 = {x: MAP889, y: {c: C889}};
const int PICK889 = FLAG889 ? A889 : B889;
const int NEG889 = -A889;
const int? MAYBE889 = ();
const int DEF889 = MAYBE889 ?: 0;
const string TEMPLATE889 = string `${A889}-${S889}`;
const int SHIFTED889 = A889 << 2;
const int BITS889 = SHIFTED889 | (B889 & 7) ^ 1;

function run889() returns int {
    string s = string `${F889}${D889}${S889}${LIST889.length()}${MAP889.length()}${TEMPLATE889}${NESTED889.length()}`;
    return s.length() + PICK889 + NEG889 + DEF889 + BITS889;
}

const int A890 = 3;
const int B890 = A890 * 7 + 2;
const int C890 = (B890 - A890) % 5;
const float F890 = <float>B890 / 2.0;
const decimal D890 = 1.5d * 3;
const string S890 = "prefix" + "x";
const boolean FLAG890 = B890 > 10;
const int[] LIST890 = [A890, B890, C890];
const map<int> MAP890 = {a: A890, b: B890};
const map<map<int>> NESTED890 = {x: MAP890, y: {c: C890}};
const int PICK890 = FLAG890 ? A890 : B890;
const int NEG890 = -A890;
const int? MAYBE890 = ();
const int DEF890 = MAYBE890 ?: 0;
const string TEMPLATE890 = string `${A890}-${S890}`;
const int SHIFTED890 = A890 << 2;
const int BITS890 = SHIFTED890 | (B890 & 7) ^ 1;

function run890() returns int {
    string s = string `${F890}${D890}${S890}${LIST890.length()}${MAP890.length()}${TEMPLATE890}${NESTED890.length()}`;
    return s.length() + PICK890 + NEG890 + DEF890 + BITS890;
}

const int A891 = 3;
const int B891 = A891 * 7 + 2;
const int C891 = (B891 - A891) % 5;
const float F891 = <float>B891 / 2.0;
const decimal D891 = 1.5d * 3;
const string S891 = "prefix" + "x";
const boolean FLAG891 = B891 > 10;
const int[] LIST891 = [A891, B891, C891];
const map<int> MAP891 = {a: A891, b: B891};
const map<map<int>> NESTED891 = {x: MAP891, y: {c: C891}};
const int PICK891 = FLAG891 ? A891 : B891;
const int NEG891 = -A891;
const int? MAYBE891 = ();
const int DEF891 = MAYBE891 ?: 0;
const string TEMPLATE891 = string `${A891}-${S891}`;
const int SHIFTED891 = A891 << 2;
const int BITS891 = SHIFTED891 | (B891 & 7) ^ 1;

function run891() returns int {
    string s = string `${F891}${D891}${S891}${LIST891.length()}${MAP891.length()}${TEMPLATE891}${NESTED891.length()}`;
    return s.length() + PICK891 + NEG891 + DEF891 + BITS891;
}

const int A892 = 3;
const int B892 = A892 * 7 + 2;
const int C892 = (B892 - A892) % 5;
const float F892 = <float>B892 / 2.0;
const decimal D892 = 1.5d * 3;
const string S892 = "prefix" + "x";
const boolean FLAG892 = B892 > 10;
const int[] LIST892 = [A892, B892, C892];
const map<int> MAP892 = {a: A892, b: B892};
const map<map<int>> NESTED892 = {x: MAP892, y: {c: C892}};
const int PICK892 = FLAG892 ? A892 : B892;
const int NEG892 = -A892;
const int? MAYBE892 = ();
const int DEF892 = MAYBE892 ?: 0;
const string TEMPLATE892 = string `${A892}-${S892}`;
const int SHIFTED892 = A892 << 2;
const int BITS892 = SHIFTED892 | (B892 & 7) ^ 1;

function run892() returns int {
    string s = string `${F892}${D892}${S892}${LIST892.length()}${MAP892.length()}${TEMPLATE892}${NESTED892.length()}`;
    return s.length() + PICK892 + NEG892 + DEF892 + BITS892;
}

const int A893 = 3;
const int B893 = A893 * 7 + 2;
const int C893 = (B893 - A893) % 5;
const float F893 = <float>B893 / 2.0;
const decimal D893 = 1.5d * 3;
const string S893 = "prefix" + "x";
const boolean FLAG893 = B893 > 10;
const int[] LIST893 = [A893, B893, C893];
const map<int> MAP893 = {a: A893, b: B893};
const map<map<int>> NESTED893 = {x: MAP893, y: {c: C893}};
const int PICK893 = FLAG893 ? A893 : B893;
const int NEG893 = -A893;
const int? MAYBE893 = ();
const int DEF893 = MAYBE893 ?: 0;
const string TEMPLATE893 = string `${A893}-${S893}`;
const int SHIFTED893 = A893 << 2;
const int BITS893 = SHIFTED893 | (B893 & 7) ^ 1;

function run893() returns int {
    string s = string `${F893}${D893}${S893}${LIST893.length()}${MAP893.length()}${TEMPLATE893}${NESTED893.length()}`;
    return s.length() + PICK893 + NEG893 + DEF893 + BITS893;
}

const int A894 = 3;
const int B894 = A894 * 7 + 2;
const int C894 = (B894 - A894) % 5;
const float F894 = <float>B894 / 2.0;
const decimal D894 = 1.5d * 3;
const string S894 = "prefix" + "x";
const boolean FLAG894 = B894 > 10;
const int[] LIST894 = [A894, B894, C894];
const map<int> MAP894 = {a: A894, b: B894};
const map<map<int>> NESTED894 = {x: MAP894, y: {c: C894}};
const int PICK894 = FLAG894 ? A894 : B894;
const int NEG894 = -A894;
const int? MAYBE894 = ();
const int DEF894 = MAYBE894 ?: 0;
const string TEMPLATE894 = string `${A894}-${S894}`;
const int SHIFTED894 = A894 << 2;
const int BITS894 = SHIFTED894 | (B894 & 7) ^ 1;

function run894() returns int {
    string s = string `${F894}${D894}${S894}${LIST894.length()}${MAP894.length()}${TEMPLATE894}${NESTED894.length()}`;
    return s.length() + PICK894 + NEG894 + DEF894 + BITS894;
}

const int A895 = 3;
const int B895 = A895 * 7 + 2;
const int C895 = (B895 - A895) % 5;
const float F895 = <float>B895 / 2.0;
const decimal D895 = 1.5d * 3;
const string S895 = "prefix" + "x";
const boolean FLAG895 = B895 > 10;
const int[] LIST895 = [A895, B895, C895];
const map<int> MAP895 = {a: A895, b: B895};
const map<map<int>> NESTED895 = {x: MAP895, y: {c: C895}};
const int PICK895 = FLAG895 ? A895 : B895;
const int NEG895 = -A895;
const int? MAYBE895 = ();
const int DEF895 = MAYBE895 ?: 0;
const string TEMPLATE895 = string `${A895}-${S895}`;
const int SHIFTED895 = A895 << 2;
const int BITS895 = SHIFTED895 | (B895 & 7) ^ 1;

function run895() returns int {
    string s = string `${F895}${D895}${S895}${LIST895.length()}${MAP895.length()}${TEMPLATE895}${NESTED895.length()}`;
    return s.length() + PICK895 + NEG895 + DEF895 + BITS895;
}

const int A896 = 3;
const int B896 = A896 * 7 + 2;
const int C896 = (B896 - A896) % 5;
const float F896 = <float>B896 / 2.0;
const decimal D896 = 1.5d * 3;
const string S896 = "prefix" + "x";
const boolean FLAG896 = B896 > 10;
const int[] LIST896 = [A896, B896, C896];
const map<int> MAP896 = {a: A896, b: B896};
const map<map<int>> NESTED896 = {x: MAP896, y: {c: C896}};
const int PICK896 = FLAG896 ? A896 : B896;
const int NEG896 = -A896;
const int? MAYBE896 = ();
const int DEF896 = MAYBE896 ?: 0;
const string TEMPLATE896 = string `${A896}-${S896}`;
const int SHIFTED896 = A896 << 2;
const int BITS896 = SHIFTED896 | (B896 & 7) ^ 1;

function run896() returns int {
    string s = string `${F896}${D896}${S896}${LIST896.length()}${MAP896.length()}${TEMPLATE896}${NESTED896.length()}`;
    return s.length() + PICK896 + NEG896 + DEF896 + BITS896;
}

const int A897 = 3;
const int B897 = A897 * 7 + 2;
const int C897 = (B897 - A897) % 5;
const float F897 = <float>B897 / 2.0;
const decimal D897 = 1.5d * 3;
const string S897 = "prefix" + "x";
const boolean FLAG897 = B897 > 10;
const int[] LIST897 = [A897, B897, C897];
const map<int> MAP897 = {a: A897, b: B897};
const map<map<int>> NESTED897 = {x: MAP897, y: {c: C897}};
const int PICK897 = FLAG897 ? A897 : B897;
const int NEG897 = -A897;
const int? MAYBE897 = ();
const int DEF897 = MAYBE897 ?: 0;
const string TEMPLATE897 = string `${A897}-${S897}`;
const int SHIFTED897 = A897 << 2;
const int BITS897 = SHIFTED897 | (B897 & 7) ^ 1;

function run897() returns int {
    string s = string `${F897}${D897}${S897}${LIST897.length()}${MAP897.length()}${TEMPLATE897}${NESTED897.length()}`;
    return s.length() + PICK897 + NEG897 + DEF897 + BITS897;
}

const int A898 = 3;
const int B898 = A898 * 7 + 2;
const int C898 = (B898 - A898) % 5;
const float F898 = <float>B898 / 2.0;
const decimal D898 = 1.5d * 3;
const string S898 = "prefix" + "x";
const boolean FLAG898 = B898 > 10;
const int[] LIST898 = [A898, B898, C898];
const map<int> MAP898 = {a: A898, b: B898};
const map<map<int>> NESTED898 = {x: MAP898, y: {c: C898}};
const int PICK898 = FLAG898 ? A898 : B898;
const int NEG898 = -A898;
const int? MAYBE898 = ();
const int DEF898 = MAYBE898 ?: 0;
const string TEMPLATE898 = string `${A898}-${S898}`;
const int SHIFTED898 = A898 << 2;
const int BITS898 = SHIFTED898 | (B898 & 7) ^ 1;

function run898() returns int {
    string s = string `${F898}${D898}${S898}${LIST898.length()}${MAP898.length()}${TEMPLATE898}${NESTED898.length()}`;
    return s.length() + PICK898 + NEG898 + DEF898 + BITS898;
}

const int A899 = 3;
const int B899 = A899 * 7 + 2;
const int C899 = (B899 - A899) % 5;
const float F899 = <float>B899 / 2.0;
const decimal D899 = 1.5d * 3;
const string S899 = "prefix" + "x";
const boolean FLAG899 = B899 > 10;
const int[] LIST899 = [A899, B899, C899];
const map<int> MAP899 = {a: A899, b: B899};
const map<map<int>> NESTED899 = {x: MAP899, y: {c: C899}};
const int PICK899 = FLAG899 ? A899 : B899;
const int NEG899 = -A899;
const int? MAYBE899 = ();
const int DEF899 = MAYBE899 ?: 0;
const string TEMPLATE899 = string `${A899}-${S899}`;
const int SHIFTED899 = A899 << 2;
const int BITS899 = SHIFTED899 | (B899 & 7) ^ 1;

function run899() returns int {
    string s = string `${F899}${D899}${S899}${LIST899.length()}${MAP899.length()}${TEMPLATE899}${NESTED899.length()}`;
    return s.length() + PICK899 + NEG899 + DEF899 + BITS899;
}

const int A900 = 3;
const int B900 = A900 * 7 + 2;
const int C900 = (B900 - A900) % 5;
const float F900 = <float>B900 / 2.0;
const decimal D900 = 1.5d * 3;
const string S900 = "prefix" + "x";
const boolean FLAG900 = B900 > 10;
const int[] LIST900 = [A900, B900, C900];
const map<int> MAP900 = {a: A900, b: B900};
const map<map<int>> NESTED900 = {x: MAP900, y: {c: C900}};
const int PICK900 = FLAG900 ? A900 : B900;
const int NEG900 = -A900;
const int? MAYBE900 = ();
const int DEF900 = MAYBE900 ?: 0;
const string TEMPLATE900 = string `${A900}-${S900}`;
const int SHIFTED900 = A900 << 2;
const int BITS900 = SHIFTED900 | (B900 & 7) ^ 1;

function run900() returns int {
    string s = string `${F900}${D900}${S900}${LIST900.length()}${MAP900.length()}${TEMPLATE900}${NESTED900.length()}`;
    return s.length() + PICK900 + NEG900 + DEF900 + BITS900;
}

const int A901 = 3;
const int B901 = A901 * 7 + 2;
const int C901 = (B901 - A901) % 5;
const float F901 = <float>B901 / 2.0;
const decimal D901 = 1.5d * 3;
const string S901 = "prefix" + "x";
const boolean FLAG901 = B901 > 10;
const int[] LIST901 = [A901, B901, C901];
const map<int> MAP901 = {a: A901, b: B901};
const map<map<int>> NESTED901 = {x: MAP901, y: {c: C901}};
const int PICK901 = FLAG901 ? A901 : B901;
const int NEG901 = -A901;
const int? MAYBE901 = ();
const int DEF901 = MAYBE901 ?: 0;
const string TEMPLATE901 = string `${A901}-${S901}`;
const int SHIFTED901 = A901 << 2;
const int BITS901 = SHIFTED901 | (B901 & 7) ^ 1;

function run901() returns int {
    string s = string `${F901}${D901}${S901}${LIST901.length()}${MAP901.length()}${TEMPLATE901}${NESTED901.length()}`;
    return s.length() + PICK901 + NEG901 + DEF901 + BITS901;
}

const int A902 = 3;
const int B902 = A902 * 7 + 2;
const int C902 = (B902 - A902) % 5;
const float F902 = <float>B902 / 2.0;
const decimal D902 = 1.5d * 3;
const string S902 = "prefix" + "x";
const boolean FLAG902 = B902 > 10;
const int[] LIST902 = [A902, B902, C902];
const map<int> MAP902 = {a: A902, b: B902};
const map<map<int>> NESTED902 = {x: MAP902, y: {c: C902}};
const int PICK902 = FLAG902 ? A902 : B902;
const int NEG902 = -A902;
const int? MAYBE902 = ();
const int DEF902 = MAYBE902 ?: 0;
const string TEMPLATE902 = string `${A902}-${S902}`;
const int SHIFTED902 = A902 << 2;
const int BITS902 = SHIFTED902 | (B902 & 7) ^ 1;

function run902() returns int {
    string s = string `${F902}${D902}${S902}${LIST902.length()}${MAP902.length()}${TEMPLATE902}${NESTED902.length()}`;
    return s.length() + PICK902 + NEG902 + DEF902 + BITS902;
}

const int A903 = 3;
const int B903 = A903 * 7 + 2;
const int C903 = (B903 - A903) % 5;
const float F903 = <float>B903 / 2.0;
const decimal D903 = 1.5d * 3;
const string S903 = "prefix" + "x";
const boolean FLAG903 = B903 > 10;
const int[] LIST903 = [A903, B903, C903];
const map<int> MAP903 = {a: A903, b: B903};
const map<map<int>> NESTED903 = {x: MAP903, y: {c: C903}};
const int PICK903 = FLAG903 ? A903 : B903;
const int NEG903 = -A903;
const int? MAYBE903 = ();
const int DEF903 = MAYBE903 ?: 0;
const string TEMPLATE903 = string `${A903}-${S903}`;
const int SHIFTED903 = A903 << 2;
const int BITS903 = SHIFTED903 | (B903 & 7) ^ 1;

function run903() returns int {
    string s = string `${F903}${D903}${S903}${LIST903.length()}${MAP903.length()}${TEMPLATE903}${NESTED903.length()}`;
    return s.length() + PICK903 + NEG903 + DEF903 + BITS903;
}

const int A904 = 3;
const int B904 = A904 * 7 + 2;
const int C904 = (B904 - A904) % 5;
const float F904 = <float>B904 / 2.0;
const decimal D904 = 1.5d * 3;
const string S904 = "prefix" + "x";
const boolean FLAG904 = B904 > 10;
const int[] LIST904 = [A904, B904, C904];
const map<int> MAP904 = {a: A904, b: B904};
const map<map<int>> NESTED904 = {x: MAP904, y: {c: C904}};
const int PICK904 = FLAG904 ? A904 : B904;
const int NEG904 = -A904;
const int? MAYBE904 = ();
const int DEF904 = MAYBE904 ?: 0;
const string TEMPLATE904 = string `${A904}-${S904}`;
const int SHIFTED904 = A904 << 2;
const int BITS904 = SHIFTED904 | (B904 & 7) ^ 1;

function run904() returns int {
    string s = string `${F904}${D904}${S904}${LIST904.length()}${MAP904.length()}${TEMPLATE904}${NESTED904.length()}`;
    return s.length() + PICK904 + NEG904 + DEF904 + BITS904;
}

const int A905 = 3;
const int B905 = A905 * 7 + 2;
const int C905 = (B905 - A905) % 5;
const float F905 = <float>B905 / 2.0;
const decimal D905 = 1.5d * 3;
const string S905 = "prefix" + "x";
const boolean FLAG905 = B905 > 10;
const int[] LIST905 = [A905, B905, C905];
const map<int> MAP905 = {a: A905, b: B905};
const map<map<int>> NESTED905 = {x: MAP905, y: {c: C905}};
const int PICK905 = FLAG905 ? A905 : B905;
const int NEG905 = -A905;
const int? MAYBE905 = ();
const int DEF905 = MAYBE905 ?: 0;
const string TEMPLATE905 = string `${A905}-${S905}`;
const int SHIFTED905 = A905 << 2;
const int BITS905 = SHIFTED905 | (B905 & 7) ^ 1;

function run905() returns int {
    string s = string `${F905}${D905}${S905}${LIST905.length()}${MAP905.length()}${TEMPLATE905}${NESTED905.length()}`;
    return s.length() + PICK905 + NEG905 + DEF905 + BITS905;
}

const int A906 = 3;
const int B906 = A906 * 7 + 2;
const int C906 = (B906 - A906) % 5;
const float F906 = <float>B906 / 2.0;
const decimal D906 = 1.5d * 3;
const string S906 = "prefix" + "x";
const boolean FLAG906 = B906 > 10;
const int[] LIST906 = [A906, B906, C906];
const map<int> MAP906 = {a: A906, b: B906};
const map<map<int>> NESTED906 = {x: MAP906, y: {c: C906}};
const int PICK906 = FLAG906 ? A906 : B906;
const int NEG906 = -A906;
const int? MAYBE906 = ();
const int DEF906 = MAYBE906 ?: 0;
const string TEMPLATE906 = string `${A906}-${S906}`;
const int SHIFTED906 = A906 << 2;
const int BITS906 = SHIFTED906 | (B906 & 7) ^ 1;

function run906() returns int {
    string s = string `${F906}${D906}${S906}${LIST906.length()}${MAP906.length()}${TEMPLATE906}${NESTED906.length()}`;
    return s.length() + PICK906 + NEG906 + DEF906 + BITS906;
}

const int A907 = 3;
const int B907 = A907 * 7 + 2;
const int C907 = (B907 - A907) % 5;
const float F907 = <float>B907 / 2.0;
const decimal D907 = 1.5d * 3;
const string S907 = "prefix" + "x";
const boolean FLAG907 = B907 > 10;
const int[] LIST907 = [A907, B907, C907];
const map<int> MAP907 = {a: A907, b: B907};
const map<map<int>> NESTED907 = {x: MAP907, y: {c: C907}};
const int PICK907 = FLAG907 ? A907 : B907;
const int NEG907 = -A907;
const int? MAYBE907 = ();
const int DEF907 = MAYBE907 ?: 0;
const string TEMPLATE907 = string `${A907}-${S907}`;
const int SHIFTED907 = A907 << 2;
const int BITS907 = SHIFTED907 | (B907 & 7) ^ 1;

function run907() returns int {
    string s = string `${F907}${D907}${S907}${LIST907.length()}${MAP907.length()}${TEMPLATE907}${NESTED907.length()}`;
    return s.length() + PICK907 + NEG907 + DEF907 + BITS907;
}

const int A908 = 3;
const int B908 = A908 * 7 + 2;
const int C908 = (B908 - A908) % 5;
const float F908 = <float>B908 / 2.0;
const decimal D908 = 1.5d * 3;
const string S908 = "prefix" + "x";
const boolean FLAG908 = B908 > 10;
const int[] LIST908 = [A908, B908, C908];
const map<int> MAP908 = {a: A908, b: B908};
const map<map<int>> NESTED908 = {x: MAP908, y: {c: C908}};
const int PICK908 = FLAG908 ? A908 : B908;
const int NEG908 = -A908;
const int? MAYBE908 = ();
const int DEF908 = MAYBE908 ?: 0;
const string TEMPLATE908 = string `${A908}-${S908}`;
const int SHIFTED908 = A908 << 2;
const int BITS908 = SHIFTED908 | (B908 & 7) ^ 1;

function run908() returns int {
    string s = string `${F908}${D908}${S908}${LIST908.length()}${MAP908.length()}${TEMPLATE908}${NESTED908.length()}`;
    return s.length() + PICK908 + NEG908 + DEF908 + BITS908;
}

const int A909 = 3;
const int B909 = A909 * 7 + 2;
const int C909 = (B909 - A909) % 5;
const float F909 = <float>B909 / 2.0;
const decimal D909 = 1.5d * 3;
const string S909 = "prefix" + "x";
const boolean FLAG909 = B909 > 10;
const int[] LIST909 = [A909, B909, C909];
const map<int> MAP909 = {a: A909, b: B909};
const map<map<int>> NESTED909 = {x: MAP909, y: {c: C909}};
const int PICK909 = FLAG909 ? A909 : B909;
const int NEG909 = -A909;
const int? MAYBE909 = ();
const int DEF909 = MAYBE909 ?: 0;
const string TEMPLATE909 = string `${A909}-${S909}`;
const int SHIFTED909 = A909 << 2;
const int BITS909 = SHIFTED909 | (B909 & 7) ^ 1;

function run909() returns int {
    string s = string `${F909}${D909}${S909}${LIST909.length()}${MAP909.length()}${TEMPLATE909}${NESTED909.length()}`;
    return s.length() + PICK909 + NEG909 + DEF909 + BITS909;
}

const int A910 = 3;
const int B910 = A910 * 7 + 2;
const int C910 = (B910 - A910) % 5;
const float F910 = <float>B910 / 2.0;
const decimal D910 = 1.5d * 3;
const string S910 = "prefix" + "x";
const boolean FLAG910 = B910 > 10;
const int[] LIST910 = [A910, B910, C910];
const map<int> MAP910 = {a: A910, b: B910};
const map<map<int>> NESTED910 = {x: MAP910, y: {c: C910}};
const int PICK910 = FLAG910 ? A910 : B910;
const int NEG910 = -A910;
const int? MAYBE910 = ();
const int DEF910 = MAYBE910 ?: 0;
const string TEMPLATE910 = string `${A910}-${S910}`;
const int SHIFTED910 = A910 << 2;
const int BITS910 = SHIFTED910 | (B910 & 7) ^ 1;

function run910() returns int {
    string s = string `${F910}${D910}${S910}${LIST910.length()}${MAP910.length()}${TEMPLATE910}${NESTED910.length()}`;
    return s.length() + PICK910 + NEG910 + DEF910 + BITS910;
}

const int A911 = 3;
const int B911 = A911 * 7 + 2;
const int C911 = (B911 - A911) % 5;
const float F911 = <float>B911 / 2.0;
const decimal D911 = 1.5d * 3;
const string S911 = "prefix" + "x";
const boolean FLAG911 = B911 > 10;
const int[] LIST911 = [A911, B911, C911];
const map<int> MAP911 = {a: A911, b: B911};
const map<map<int>> NESTED911 = {x: MAP911, y: {c: C911}};
const int PICK911 = FLAG911 ? A911 : B911;
const int NEG911 = -A911;
const int? MAYBE911 = ();
const int DEF911 = MAYBE911 ?: 0;
const string TEMPLATE911 = string `${A911}-${S911}`;
const int SHIFTED911 = A911 << 2;
const int BITS911 = SHIFTED911 | (B911 & 7) ^ 1;

function run911() returns int {
    string s = string `${F911}${D911}${S911}${LIST911.length()}${MAP911.length()}${TEMPLATE911}${NESTED911.length()}`;
    return s.length() + PICK911 + NEG911 + DEF911 + BITS911;
}

const int A912 = 3;
const int B912 = A912 * 7 + 2;
const int C912 = (B912 - A912) % 5;
const float F912 = <float>B912 / 2.0;
const decimal D912 = 1.5d * 3;
const string S912 = "prefix" + "x";
const boolean FLAG912 = B912 > 10;
const int[] LIST912 = [A912, B912, C912];
const map<int> MAP912 = {a: A912, b: B912};
const map<map<int>> NESTED912 = {x: MAP912, y: {c: C912}};
const int PICK912 = FLAG912 ? A912 : B912;
const int NEG912 = -A912;
const int? MAYBE912 = ();
const int DEF912 = MAYBE912 ?: 0;
const string TEMPLATE912 = string `${A912}-${S912}`;
const int SHIFTED912 = A912 << 2;
const int BITS912 = SHIFTED912 | (B912 & 7) ^ 1;

function run912() returns int {
    string s = string `${F912}${D912}${S912}${LIST912.length()}${MAP912.length()}${TEMPLATE912}${NESTED912.length()}`;
    return s.length() + PICK912 + NEG912 + DEF912 + BITS912;
}

const int A913 = 3;
const int B913 = A913 * 7 + 2;
const int C913 = (B913 - A913) % 5;
const float F913 = <float>B913 / 2.0;
const decimal D913 = 1.5d * 3;
const string S913 = "prefix" + "x";
const boolean FLAG913 = B913 > 10;
const int[] LIST913 = [A913, B913, C913];
const map<int> MAP913 = {a: A913, b: B913};
const map<map<int>> NESTED913 = {x: MAP913, y: {c: C913}};
const int PICK913 = FLAG913 ? A913 : B913;
const int NEG913 = -A913;
const int? MAYBE913 = ();
const int DEF913 = MAYBE913 ?: 0;
const string TEMPLATE913 = string `${A913}-${S913}`;
const int SHIFTED913 = A913 << 2;
const int BITS913 = SHIFTED913 | (B913 & 7) ^ 1;

function run913() returns int {
    string s = string `${F913}${D913}${S913}${LIST913.length()}${MAP913.length()}${TEMPLATE913}${NESTED913.length()}`;
    return s.length() + PICK913 + NEG913 + DEF913 + BITS913;
}

const int A914 = 3;
const int B914 = A914 * 7 + 2;
const int C914 = (B914 - A914) % 5;
const float F914 = <float>B914 / 2.0;
const decimal D914 = 1.5d * 3;
const string S914 = "prefix" + "x";
const boolean FLAG914 = B914 > 10;
const int[] LIST914 = [A914, B914, C914];
const map<int> MAP914 = {a: A914, b: B914};
const map<map<int>> NESTED914 = {x: MAP914, y: {c: C914}};
const int PICK914 = FLAG914 ? A914 : B914;
const int NEG914 = -A914;
const int? MAYBE914 = ();
const int DEF914 = MAYBE914 ?: 0;
const string TEMPLATE914 = string `${A914}-${S914}`;
const int SHIFTED914 = A914 << 2;
const int BITS914 = SHIFTED914 | (B914 & 7) ^ 1;

function run914() returns int {
    string s = string `${F914}${D914}${S914}${LIST914.length()}${MAP914.length()}${TEMPLATE914}${NESTED914.length()}`;
    return s.length() + PICK914 + NEG914 + DEF914 + BITS914;
}

const int A915 = 3;
const int B915 = A915 * 7 + 2;
const int C915 = (B915 - A915) % 5;
const float F915 = <float>B915 / 2.0;
const decimal D915 = 1.5d * 3;
const string S915 = "prefix" + "x";
const boolean FLAG915 = B915 > 10;
const int[] LIST915 = [A915, B915, C915];
const map<int> MAP915 = {a: A915, b: B915};
const map<map<int>> NESTED915 = {x: MAP915, y: {c: C915}};
const int PICK915 = FLAG915 ? A915 : B915;
const int NEG915 = -A915;
const int? MAYBE915 = ();
const int DEF915 = MAYBE915 ?: 0;
const string TEMPLATE915 = string `${A915}-${S915}`;
const int SHIFTED915 = A915 << 2;
const int BITS915 = SHIFTED915 | (B915 & 7) ^ 1;

function run915() returns int {
    string s = string `${F915}${D915}${S915}${LIST915.length()}${MAP915.length()}${TEMPLATE915}${NESTED915.length()}`;
    return s.length() + PICK915 + NEG915 + DEF915 + BITS915;
}

const int A916 = 3;
const int B916 = A916 * 7 + 2;
const int C916 = (B916 - A916) % 5;
const float F916 = <float>B916 / 2.0;
const decimal D916 = 1.5d * 3;
const string S916 = "prefix" + "x";
const boolean FLAG916 = B916 > 10;
const int[] LIST916 = [A916, B916, C916];
const map<int> MAP916 = {a: A916, b: B916};
const map<map<int>> NESTED916 = {x: MAP916, y: {c: C916}};
const int PICK916 = FLAG916 ? A916 : B916;
const int NEG916 = -A916;
const int? MAYBE916 = ();
const int DEF916 = MAYBE916 ?: 0;
const string TEMPLATE916 = string `${A916}-${S916}`;
const int SHIFTED916 = A916 << 2;
const int BITS916 = SHIFTED916 | (B916 & 7) ^ 1;

function run916() returns int {
    string s = string `${F916}${D916}${S916}${LIST916.length()}${MAP916.length()}${TEMPLATE916}${NESTED916.length()}`;
    return s.length() + PICK916 + NEG916 + DEF916 + BITS916;
}

const int A917 = 3;
const int B917 = A917 * 7 + 2;
const int C917 = (B917 - A917) % 5;
const float F917 = <float>B917 / 2.0;
const decimal D917 = 1.5d * 3;
const string S917 = "prefix" + "x";
const boolean FLAG917 = B917 > 10;
const int[] LIST917 = [A917, B917, C917];
const map<int> MAP917 = {a: A917, b: B917};
const map<map<int>> NESTED917 = {x: MAP917, y: {c: C917}};
const int PICK917 = FLAG917 ? A917 : B917;
const int NEG917 = -A917;
const int? MAYBE917 = ();
const int DEF917 = MAYBE917 ?: 0;
const string TEMPLATE917 = string `${A917}-${S917}`;
const int SHIFTED917 = A917 << 2;
const int BITS917 = SHIFTED917 | (B917 & 7) ^ 1;

function run917() returns int {
    string s = string `${F917}${D917}${S917}${LIST917.length()}${MAP917.length()}${TEMPLATE917}${NESTED917.length()}`;
    return s.length() + PICK917 + NEG917 + DEF917 + BITS917;
}

const int A918 = 3;
const int B918 = A918 * 7 + 2;
const int C918 = (B918 - A918) % 5;
const float F918 = <float>B918 / 2.0;
const decimal D918 = 1.5d * 3;
const string S918 = "prefix" + "x";
const boolean FLAG918 = B918 > 10;
const int[] LIST918 = [A918, B918, C918];
const map<int> MAP918 = {a: A918, b: B918};
const map<map<int>> NESTED918 = {x: MAP918, y: {c: C918}};
const int PICK918 = FLAG918 ? A918 : B918;
const int NEG918 = -A918;
const int? MAYBE918 = ();
const int DEF918 = MAYBE918 ?: 0;
const string TEMPLATE918 = string `${A918}-${S918}`;
const int SHIFTED918 = A918 << 2;
const int BITS918 = SHIFTED918 | (B918 & 7) ^ 1;

function run918() returns int {
    string s = string `${F918}${D918}${S918}${LIST918.length()}${MAP918.length()}${TEMPLATE918}${NESTED918.length()}`;
    return s.length() + PICK918 + NEG918 + DEF918 + BITS918;
}

const int A919 = 3;
const int B919 = A919 * 7 + 2;
const int C919 = (B919 - A919) % 5;
const float F919 = <float>B919 / 2.0;
const decimal D919 = 1.5d * 3;
const string S919 = "prefix" + "x";
const boolean FLAG919 = B919 > 10;
const int[] LIST919 = [A919, B919, C919];
const map<int> MAP919 = {a: A919, b: B919};
const map<map<int>> NESTED919 = {x: MAP919, y: {c: C919}};
const int PICK919 = FLAG919 ? A919 : B919;
const int NEG919 = -A919;
const int? MAYBE919 = ();
const int DEF919 = MAYBE919 ?: 0;
const string TEMPLATE919 = string `${A919}-${S919}`;
const int SHIFTED919 = A919 << 2;
const int BITS919 = SHIFTED919 | (B919 & 7) ^ 1;

function run919() returns int {
    string s = string `${F919}${D919}${S919}${LIST919.length()}${MAP919.length()}${TEMPLATE919}${NESTED919.length()}`;
    return s.length() + PICK919 + NEG919 + DEF919 + BITS919;
}

const int A920 = 3;
const int B920 = A920 * 7 + 2;
const int C920 = (B920 - A920) % 5;
const float F920 = <float>B920 / 2.0;
const decimal D920 = 1.5d * 3;
const string S920 = "prefix" + "x";
const boolean FLAG920 = B920 > 10;
const int[] LIST920 = [A920, B920, C920];
const map<int> MAP920 = {a: A920, b: B920};
const map<map<int>> NESTED920 = {x: MAP920, y: {c: C920}};
const int PICK920 = FLAG920 ? A920 : B920;
const int NEG920 = -A920;
const int? MAYBE920 = ();
const int DEF920 = MAYBE920 ?: 0;
const string TEMPLATE920 = string `${A920}-${S920}`;
const int SHIFTED920 = A920 << 2;
const int BITS920 = SHIFTED920 | (B920 & 7) ^ 1;

function run920() returns int {
    string s = string `${F920}${D920}${S920}${LIST920.length()}${MAP920.length()}${TEMPLATE920}${NESTED920.length()}`;
    return s.length() + PICK920 + NEG920 + DEF920 + BITS920;
}

const int A921 = 3;
const int B921 = A921 * 7 + 2;
const int C921 = (B921 - A921) % 5;
const float F921 = <float>B921 / 2.0;
const decimal D921 = 1.5d * 3;
const string S921 = "prefix" + "x";
const boolean FLAG921 = B921 > 10;
const int[] LIST921 = [A921, B921, C921];
const map<int> MAP921 = {a: A921, b: B921};
const map<map<int>> NESTED921 = {x: MAP921, y: {c: C921}};
const int PICK921 = FLAG921 ? A921 : B921;
const int NEG921 = -A921;
const int? MAYBE921 = ();
const int DEF921 = MAYBE921 ?: 0;
const string TEMPLATE921 = string `${A921}-${S921}`;
const int SHIFTED921 = A921 << 2;
const int BITS921 = SHIFTED921 | (B921 & 7) ^ 1;

function run921() returns int {
    string s = string `${F921}${D921}${S921}${LIST921.length()}${MAP921.length()}${TEMPLATE921}${NESTED921.length()}`;
    return s.length() + PICK921 + NEG921 + DEF921 + BITS921;
}

const int A922 = 3;
const int B922 = A922 * 7 + 2;
const int C922 = (B922 - A922) % 5;
const float F922 = <float>B922 / 2.0;
const decimal D922 = 1.5d * 3;
const string S922 = "prefix" + "x";
const boolean FLAG922 = B922 > 10;
const int[] LIST922 = [A922, B922, C922];
const map<int> MAP922 = {a: A922, b: B922};
const map<map<int>> NESTED922 = {x: MAP922, y: {c: C922}};
const int PICK922 = FLAG922 ? A922 : B922;
const int NEG922 = -A922;
const int? MAYBE922 = ();
const int DEF922 = MAYBE922 ?: 0;
const string TEMPLATE922 = string `${A922}-${S922}`;
const int SHIFTED922 = A922 << 2;
const int BITS922 = SHIFTED922 | (B922 & 7) ^ 1;

function run922() returns int {
    string s = string `${F922}${D922}${S922}${LIST922.length()}${MAP922.length()}${TEMPLATE922}${NESTED922.length()}`;
    return s.length() + PICK922 + NEG922 + DEF922 + BITS922;
}

const int A923 = 3;
const int B923 = A923 * 7 + 2;
const int C923 = (B923 - A923) % 5;
const float F923 = <float>B923 / 2.0;
const decimal D923 = 1.5d * 3;
const string S923 = "prefix" + "x";
const boolean FLAG923 = B923 > 10;
const int[] LIST923 = [A923, B923, C923];
const map<int> MAP923 = {a: A923, b: B923};
const map<map<int>> NESTED923 = {x: MAP923, y: {c: C923}};
const int PICK923 = FLAG923 ? A923 : B923;
const int NEG923 = -A923;
const int? MAYBE923 = ();
const int DEF923 = MAYBE923 ?: 0;
const string TEMPLATE923 = string `${A923}-${S923}`;
const int SHIFTED923 = A923 << 2;
const int BITS923 = SHIFTED923 | (B923 & 7) ^ 1;

function run923() returns int {
    string s = string `${F923}${D923}${S923}${LIST923.length()}${MAP923.length()}${TEMPLATE923}${NESTED923.length()}`;
    return s.length() + PICK923 + NEG923 + DEF923 + BITS923;
}

const int A924 = 3;
const int B924 = A924 * 7 + 2;
const int C924 = (B924 - A924) % 5;
const float F924 = <float>B924 / 2.0;
const decimal D924 = 1.5d * 3;
const string S924 = "prefix" + "x";
const boolean FLAG924 = B924 > 10;
const int[] LIST924 = [A924, B924, C924];
const map<int> MAP924 = {a: A924, b: B924};
const map<map<int>> NESTED924 = {x: MAP924, y: {c: C924}};
const int PICK924 = FLAG924 ? A924 : B924;
const int NEG924 = -A924;
const int? MAYBE924 = ();
const int DEF924 = MAYBE924 ?: 0;
const string TEMPLATE924 = string `${A924}-${S924}`;
const int SHIFTED924 = A924 << 2;
const int BITS924 = SHIFTED924 | (B924 & 7) ^ 1;

function run924() returns int {
    string s = string `${F924}${D924}${S924}${LIST924.length()}${MAP924.length()}${TEMPLATE924}${NESTED924.length()}`;
    return s.length() + PICK924 + NEG924 + DEF924 + BITS924;
}

const int A925 = 3;
const int B925 = A925 * 7 + 2;
const int C925 = (B925 - A925) % 5;
const float F925 = <float>B925 / 2.0;
const decimal D925 = 1.5d * 3;
const string S925 = "prefix" + "x";
const boolean FLAG925 = B925 > 10;
const int[] LIST925 = [A925, B925, C925];
const map<int> MAP925 = {a: A925, b: B925};
const map<map<int>> NESTED925 = {x: MAP925, y: {c: C925}};
const int PICK925 = FLAG925 ? A925 : B925;
const int NEG925 = -A925;
const int? MAYBE925 = ();
const int DEF925 = MAYBE925 ?: 0;
const string TEMPLATE925 = string `${A925}-${S925}`;
const int SHIFTED925 = A925 << 2;
const int BITS925 = SHIFTED925 | (B925 & 7) ^ 1;

function run925() returns int {
    string s = string `${F925}${D925}${S925}${LIST925.length()}${MAP925.length()}${TEMPLATE925}${NESTED925.length()}`;
    return s.length() + PICK925 + NEG925 + DEF925 + BITS925;
}

const int A926 = 3;
const int B926 = A926 * 7 + 2;
const int C926 = (B926 - A926) % 5;
const float F926 = <float>B926 / 2.0;
const decimal D926 = 1.5d * 3;
const string S926 = "prefix" + "x";
const boolean FLAG926 = B926 > 10;
const int[] LIST926 = [A926, B926, C926];
const map<int> MAP926 = {a: A926, b: B926};
const map<map<int>> NESTED926 = {x: MAP926, y: {c: C926}};
const int PICK926 = FLAG926 ? A926 : B926;
const int NEG926 = -A926;
const int? MAYBE926 = ();
const int DEF926 = MAYBE926 ?: 0;
const string TEMPLATE926 = string `${A926}-${S926}`;
const int SHIFTED926 = A926 << 2;
const int BITS926 = SHIFTED926 | (B926 & 7) ^ 1;

function run926() returns int {
    string s = string `${F926}${D926}${S926}${LIST926.length()}${MAP926.length()}${TEMPLATE926}${NESTED926.length()}`;
    return s.length() + PICK926 + NEG926 + DEF926 + BITS926;
}

const int A927 = 3;
const int B927 = A927 * 7 + 2;
const int C927 = (B927 - A927) % 5;
const float F927 = <float>B927 / 2.0;
const decimal D927 = 1.5d * 3;
const string S927 = "prefix" + "x";
const boolean FLAG927 = B927 > 10;
const int[] LIST927 = [A927, B927, C927];
const map<int> MAP927 = {a: A927, b: B927};
const map<map<int>> NESTED927 = {x: MAP927, y: {c: C927}};
const int PICK927 = FLAG927 ? A927 : B927;
const int NEG927 = -A927;
const int? MAYBE927 = ();
const int DEF927 = MAYBE927 ?: 0;
const string TEMPLATE927 = string `${A927}-${S927}`;
const int SHIFTED927 = A927 << 2;
const int BITS927 = SHIFTED927 | (B927 & 7) ^ 1;

function run927() returns int {
    string s = string `${F927}${D927}${S927}${LIST927.length()}${MAP927.length()}${TEMPLATE927}${NESTED927.length()}`;
    return s.length() + PICK927 + NEG927 + DEF927 + BITS927;
}

const int A928 = 3;
const int B928 = A928 * 7 + 2;
const int C928 = (B928 - A928) % 5;
const float F928 = <float>B928 / 2.0;
const decimal D928 = 1.5d * 3;
const string S928 = "prefix" + "x";
const boolean FLAG928 = B928 > 10;
const int[] LIST928 = [A928, B928, C928];
const map<int> MAP928 = {a: A928, b: B928};
const map<map<int>> NESTED928 = {x: MAP928, y: {c: C928}};
const int PICK928 = FLAG928 ? A928 : B928;
const int NEG928 = -A928;
const int? MAYBE928 = ();
const int DEF928 = MAYBE928 ?: 0;
const string TEMPLATE928 = string `${A928}-${S928}`;
const int SHIFTED928 = A928 << 2;
const int BITS928 = SHIFTED928 | (B928 & 7) ^ 1;

function run928() returns int {
    string s = string `${F928}${D928}${S928}${LIST928.length()}${MAP928.length()}${TEMPLATE928}${NESTED928.length()}`;
    return s.length() + PICK928 + NEG928 + DEF928 + BITS928;
}

const int A929 = 3;
const int B929 = A929 * 7 + 2;
const int C929 = (B929 - A929) % 5;
const float F929 = <float>B929 / 2.0;
const decimal D929 = 1.5d * 3;
const string S929 = "prefix" + "x";
const boolean FLAG929 = B929 > 10;
const int[] LIST929 = [A929, B929, C929];
const map<int> MAP929 = {a: A929, b: B929};
const map<map<int>> NESTED929 = {x: MAP929, y: {c: C929}};
const int PICK929 = FLAG929 ? A929 : B929;
const int NEG929 = -A929;
const int? MAYBE929 = ();
const int DEF929 = MAYBE929 ?: 0;
const string TEMPLATE929 = string `${A929}-${S929}`;
const int SHIFTED929 = A929 << 2;
const int BITS929 = SHIFTED929 | (B929 & 7) ^ 1;

function run929() returns int {
    string s = string `${F929}${D929}${S929}${LIST929.length()}${MAP929.length()}${TEMPLATE929}${NESTED929.length()}`;
    return s.length() + PICK929 + NEG929 + DEF929 + BITS929;
}

const int A930 = 3;
const int B930 = A930 * 7 + 2;
const int C930 = (B930 - A930) % 5;
const float F930 = <float>B930 / 2.0;
const decimal D930 = 1.5d * 3;
const string S930 = "prefix" + "x";
const boolean FLAG930 = B930 > 10;
const int[] LIST930 = [A930, B930, C930];
const map<int> MAP930 = {a: A930, b: B930};
const map<map<int>> NESTED930 = {x: MAP930, y: {c: C930}};
const int PICK930 = FLAG930 ? A930 : B930;
const int NEG930 = -A930;
const int? MAYBE930 = ();
const int DEF930 = MAYBE930 ?: 0;
const string TEMPLATE930 = string `${A930}-${S930}`;
const int SHIFTED930 = A930 << 2;
const int BITS930 = SHIFTED930 | (B930 & 7) ^ 1;

function run930() returns int {
    string s = string `${F930}${D930}${S930}${LIST930.length()}${MAP930.length()}${TEMPLATE930}${NESTED930.length()}`;
    return s.length() + PICK930 + NEG930 + DEF930 + BITS930;
}

const int A931 = 3;
const int B931 = A931 * 7 + 2;
const int C931 = (B931 - A931) % 5;
const float F931 = <float>B931 / 2.0;
const decimal D931 = 1.5d * 3;
const string S931 = "prefix" + "x";
const boolean FLAG931 = B931 > 10;
const int[] LIST931 = [A931, B931, C931];
const map<int> MAP931 = {a: A931, b: B931};
const map<map<int>> NESTED931 = {x: MAP931, y: {c: C931}};
const int PICK931 = FLAG931 ? A931 : B931;
const int NEG931 = -A931;
const int? MAYBE931 = ();
const int DEF931 = MAYBE931 ?: 0;
const string TEMPLATE931 = string `${A931}-${S931}`;
const int SHIFTED931 = A931 << 2;
const int BITS931 = SHIFTED931 | (B931 & 7) ^ 1;

function run931() returns int {
    string s = string `${F931}${D931}${S931}${LIST931.length()}${MAP931.length()}${TEMPLATE931}${NESTED931.length()}`;
    return s.length() + PICK931 + NEG931 + DEF931 + BITS931;
}

const int A932 = 3;
const int B932 = A932 * 7 + 2;
const int C932 = (B932 - A932) % 5;
const float F932 = <float>B932 / 2.0;
const decimal D932 = 1.5d * 3;
const string S932 = "prefix" + "x";
const boolean FLAG932 = B932 > 10;
const int[] LIST932 = [A932, B932, C932];
const map<int> MAP932 = {a: A932, b: B932};
const map<map<int>> NESTED932 = {x: MAP932, y: {c: C932}};
const int PICK932 = FLAG932 ? A932 : B932;
const int NEG932 = -A932;
const int? MAYBE932 = ();
const int DEF932 = MAYBE932 ?: 0;
const string TEMPLATE932 = string `${A932}-${S932}`;
const int SHIFTED932 = A932 << 2;
const int BITS932 = SHIFTED932 | (B932 & 7) ^ 1;

function run932() returns int {
    string s = string `${F932}${D932}${S932}${LIST932.length()}${MAP932.length()}${TEMPLATE932}${NESTED932.length()}`;
    return s.length() + PICK932 + NEG932 + DEF932 + BITS932;
}

const int A933 = 3;
const int B933 = A933 * 7 + 2;
const int C933 = (B933 - A933) % 5;
const float F933 = <float>B933 / 2.0;
const decimal D933 = 1.5d * 3;
const string S933 = "prefix" + "x";
const boolean FLAG933 = B933 > 10;
const int[] LIST933 = [A933, B933, C933];
const map<int> MAP933 = {a: A933, b: B933};
const map<map<int>> NESTED933 = {x: MAP933, y: {c: C933}};
const int PICK933 = FLAG933 ? A933 : B933;
const int NEG933 = -A933;
const int? MAYBE933 = ();
const int DEF933 = MAYBE933 ?: 0;
const string TEMPLATE933 = string `${A933}-${S933}`;
const int SHIFTED933 = A933 << 2;
const int BITS933 = SHIFTED933 | (B933 & 7) ^ 1;

function run933() returns int {
    string s = string `${F933}${D933}${S933}${LIST933.length()}${MAP933.length()}${TEMPLATE933}${NESTED933.length()}`;
    return s.length() + PICK933 + NEG933 + DEF933 + BITS933;
}

const int A934 = 3;
const int B934 = A934 * 7 + 2;
const int C934 = (B934 - A934) % 5;
const float F934 = <float>B934 / 2.0;
const decimal D934 = 1.5d * 3;
const string S934 = "prefix" + "x";
const boolean FLAG934 = B934 > 10;
const int[] LIST934 = [A934, B934, C934];
const map<int> MAP934 = {a: A934, b: B934};
const map<map<int>> NESTED934 = {x: MAP934, y: {c: C934}};
const int PICK934 = FLAG934 ? A934 : B934;
const int NEG934 = -A934;
const int? MAYBE934 = ();
const int DEF934 = MAYBE934 ?: 0;
const string TEMPLATE934 = string `${A934}-${S934}`;
const int SHIFTED934 = A934 << 2;
const int BITS934 = SHIFTED934 | (B934 & 7) ^ 1;

function run934() returns int {
    string s = string `${F934}${D934}${S934}${LIST934.length()}${MAP934.length()}${TEMPLATE934}${NESTED934.length()}`;
    return s.length() + PICK934 + NEG934 + DEF934 + BITS934;
}

const int A935 = 3;
const int B935 = A935 * 7 + 2;
const int C935 = (B935 - A935) % 5;
const float F935 = <float>B935 / 2.0;
const decimal D935 = 1.5d * 3;
const string S935 = "prefix" + "x";
const boolean FLAG935 = B935 > 10;
const int[] LIST935 = [A935, B935, C935];
const map<int> MAP935 = {a: A935, b: B935};
const map<map<int>> NESTED935 = {x: MAP935, y: {c: C935}};
const int PICK935 = FLAG935 ? A935 : B935;
const int NEG935 = -A935;
const int? MAYBE935 = ();
const int DEF935 = MAYBE935 ?: 0;
const string TEMPLATE935 = string `${A935}-${S935}`;
const int SHIFTED935 = A935 << 2;
const int BITS935 = SHIFTED935 | (B935 & 7) ^ 1;

function run935() returns int {
    string s = string `${F935}${D935}${S935}${LIST935.length()}${MAP935.length()}${TEMPLATE935}${NESTED935.length()}`;
    return s.length() + PICK935 + NEG935 + DEF935 + BITS935;
}

const int A936 = 3;
const int B936 = A936 * 7 + 2;
const int C936 = (B936 - A936) % 5;
const float F936 = <float>B936 / 2.0;
const decimal D936 = 1.5d * 3;
const string S936 = "prefix" + "x";
const boolean FLAG936 = B936 > 10;
const int[] LIST936 = [A936, B936, C936];
const map<int> MAP936 = {a: A936, b: B936};
const map<map<int>> NESTED936 = {x: MAP936, y: {c: C936}};
const int PICK936 = FLAG936 ? A936 : B936;
const int NEG936 = -A936;
const int? MAYBE936 = ();
const int DEF936 = MAYBE936 ?: 0;
const string TEMPLATE936 = string `${A936}-${S936}`;
const int SHIFTED936 = A936 << 2;
const int BITS936 = SHIFTED936 | (B936 & 7) ^ 1;

function run936() returns int {
    string s = string `${F936}${D936}${S936}${LIST936.length()}${MAP936.length()}${TEMPLATE936}${NESTED936.length()}`;
    return s.length() + PICK936 + NEG936 + DEF936 + BITS936;
}

const int A937 = 3;
const int B937 = A937 * 7 + 2;
const int C937 = (B937 - A937) % 5;
const float F937 = <float>B937 / 2.0;
const decimal D937 = 1.5d * 3;
const string S937 = "prefix" + "x";
const boolean FLAG937 = B937 > 10;
const int[] LIST937 = [A937, B937, C937];
const map<int> MAP937 = {a: A937, b: B937};
const map<map<int>> NESTED937 = {x: MAP937, y: {c: C937}};
const int PICK937 = FLAG937 ? A937 : B937;
const int NEG937 = -A937;
const int? MAYBE937 = ();
const int DEF937 = MAYBE937 ?: 0;
const string TEMPLATE937 = string `${A937}-${S937}`;
const int SHIFTED937 = A937 << 2;
const int BITS937 = SHIFTED937 | (B937 & 7) ^ 1;

function run937() returns int {
    string s = string `${F937}${D937}${S937}${LIST937.length()}${MAP937.length()}${TEMPLATE937}${NESTED937.length()}`;
    return s.length() + PICK937 + NEG937 + DEF937 + BITS937;
}

const int A938 = 3;
const int B938 = A938 * 7 + 2;
const int C938 = (B938 - A938) % 5;
const float F938 = <float>B938 / 2.0;
const decimal D938 = 1.5d * 3;
const string S938 = "prefix" + "x";
const boolean FLAG938 = B938 > 10;
const int[] LIST938 = [A938, B938, C938];
const map<int> MAP938 = {a: A938, b: B938};
const map<map<int>> NESTED938 = {x: MAP938, y: {c: C938}};
const int PICK938 = FLAG938 ? A938 : B938;
const int NEG938 = -A938;
const int? MAYBE938 = ();
const int DEF938 = MAYBE938 ?: 0;
const string TEMPLATE938 = string `${A938}-${S938}`;
const int SHIFTED938 = A938 << 2;
const int BITS938 = SHIFTED938 | (B938 & 7) ^ 1;

function run938() returns int {
    string s = string `${F938}${D938}${S938}${LIST938.length()}${MAP938.length()}${TEMPLATE938}${NESTED938.length()}`;
    return s.length() + PICK938 + NEG938 + DEF938 + BITS938;
}

const int A939 = 3;
const int B939 = A939 * 7 + 2;
const int C939 = (B939 - A939) % 5;
const float F939 = <float>B939 / 2.0;
const decimal D939 = 1.5d * 3;
const string S939 = "prefix" + "x";
const boolean FLAG939 = B939 > 10;
const int[] LIST939 = [A939, B939, C939];
const map<int> MAP939 = {a: A939, b: B939};
const map<map<int>> NESTED939 = {x: MAP939, y: {c: C939}};
const int PICK939 = FLAG939 ? A939 : B939;
const int NEG939 = -A939;
const int? MAYBE939 = ();
const int DEF939 = MAYBE939 ?: 0;
const string TEMPLATE939 = string `${A939}-${S939}`;
const int SHIFTED939 = A939 << 2;
const int BITS939 = SHIFTED939 | (B939 & 7) ^ 1;

function run939() returns int {
    string s = string `${F939}${D939}${S939}${LIST939.length()}${MAP939.length()}${TEMPLATE939}${NESTED939.length()}`;
    return s.length() + PICK939 + NEG939 + DEF939 + BITS939;
}

const int A940 = 3;
const int B940 = A940 * 7 + 2;
const int C940 = (B940 - A940) % 5;
const float F940 = <float>B940 / 2.0;
const decimal D940 = 1.5d * 3;
const string S940 = "prefix" + "x";
const boolean FLAG940 = B940 > 10;
const int[] LIST940 = [A940, B940, C940];
const map<int> MAP940 = {a: A940, b: B940};
const map<map<int>> NESTED940 = {x: MAP940, y: {c: C940}};
const int PICK940 = FLAG940 ? A940 : B940;
const int NEG940 = -A940;
const int? MAYBE940 = ();
const int DEF940 = MAYBE940 ?: 0;
const string TEMPLATE940 = string `${A940}-${S940}`;
const int SHIFTED940 = A940 << 2;
const int BITS940 = SHIFTED940 | (B940 & 7) ^ 1;

function run940() returns int {
    string s = string `${F940}${D940}${S940}${LIST940.length()}${MAP940.length()}${TEMPLATE940}${NESTED940.length()}`;
    return s.length() + PICK940 + NEG940 + DEF940 + BITS940;
}

const int A941 = 3;
const int B941 = A941 * 7 + 2;
const int C941 = (B941 - A941) % 5;
const float F941 = <float>B941 / 2.0;
const decimal D941 = 1.5d * 3;
const string S941 = "prefix" + "x";
const boolean FLAG941 = B941 > 10;
const int[] LIST941 = [A941, B941, C941];
const map<int> MAP941 = {a: A941, b: B941};
const map<map<int>> NESTED941 = {x: MAP941, y: {c: C941}};
const int PICK941 = FLAG941 ? A941 : B941;
const int NEG941 = -A941;
const int? MAYBE941 = ();
const int DEF941 = MAYBE941 ?: 0;
const string TEMPLATE941 = string `${A941}-${S941}`;
const int SHIFTED941 = A941 << 2;
const int BITS941 = SHIFTED941 | (B941 & 7) ^ 1;

function run941() returns int {
    string s = string `${F941}${D941}${S941}${LIST941.length()}${MAP941.length()}${TEMPLATE941}${NESTED941.length()}`;
    return s.length() + PICK941 + NEG941 + DEF941 + BITS941;
}

const int A942 = 3;
const int B942 = A942 * 7 + 2;
const int C942 = (B942 - A942) % 5;
const float F942 = <float>B942 / 2.0;
const decimal D942 = 1.5d * 3;
const string S942 = "prefix" + "x";
const boolean FLAG942 = B942 > 10;
const int[] LIST942 = [A942, B942, C942];
const map<int> MAP942 = {a: A942, b: B942};
const map<map<int>> NESTED942 = {x: MAP942, y: {c: C942}};
const int PICK942 = FLAG942 ? A942 : B942;
const int NEG942 = -A942;
const int? MAYBE942 = ();
const int DEF942 = MAYBE942 ?: 0;
const string TEMPLATE942 = string `${A942}-${S942}`;
const int SHIFTED942 = A942 << 2;
const int BITS942 = SHIFTED942 | (B942 & 7) ^ 1;

function run942() returns int {
    string s = string `${F942}${D942}${S942}${LIST942.length()}${MAP942.length()}${TEMPLATE942}${NESTED942.length()}`;
    return s.length() + PICK942 + NEG942 + DEF942 + BITS942;
}

const int A943 = 3;
const int B943 = A943 * 7 + 2;
const int C943 = (B943 - A943) % 5;
const float F943 = <float>B943 / 2.0;
const decimal D943 = 1.5d * 3;
const string S943 = "prefix" + "x";
const boolean FLAG943 = B943 > 10;
const int[] LIST943 = [A943, B943, C943];
const map<int> MAP943 = {a: A943, b: B943};
const map<map<int>> NESTED943 = {x: MAP943, y: {c: C943}};
const int PICK943 = FLAG943 ? A943 : B943;
const int NEG943 = -A943;
const int? MAYBE943 = ();
const int DEF943 = MAYBE943 ?: 0;
const string TEMPLATE943 = string `${A943}-${S943}`;
const int SHIFTED943 = A943 << 2;
const int BITS943 = SHIFTED943 | (B943 & 7) ^ 1;

function run943() returns int {
    string s = string `${F943}${D943}${S943}${LIST943.length()}${MAP943.length()}${TEMPLATE943}${NESTED943.length()}`;
    return s.length() + PICK943 + NEG943 + DEF943 + BITS943;
}

const int A944 = 3;
const int B944 = A944 * 7 + 2;
const int C944 = (B944 - A944) % 5;
const float F944 = <float>B944 / 2.0;
const decimal D944 = 1.5d * 3;
const string S944 = "prefix" + "x";
const boolean FLAG944 = B944 > 10;
const int[] LIST944 = [A944, B944, C944];
const map<int> MAP944 = {a: A944, b: B944};
const map<map<int>> NESTED944 = {x: MAP944, y: {c: C944}};
const int PICK944 = FLAG944 ? A944 : B944;
const int NEG944 = -A944;
const int? MAYBE944 = ();
const int DEF944 = MAYBE944 ?: 0;
const string TEMPLATE944 = string `${A944}-${S944}`;
const int SHIFTED944 = A944 << 2;
const int BITS944 = SHIFTED944 | (B944 & 7) ^ 1;

function run944() returns int {
    string s = string `${F944}${D944}${S944}${LIST944.length()}${MAP944.length()}${TEMPLATE944}${NESTED944.length()}`;
    return s.length() + PICK944 + NEG944 + DEF944 + BITS944;
}

const int A945 = 3;
const int B945 = A945 * 7 + 2;
const int C945 = (B945 - A945) % 5;
const float F945 = <float>B945 / 2.0;
const decimal D945 = 1.5d * 3;
const string S945 = "prefix" + "x";
const boolean FLAG945 = B945 > 10;
const int[] LIST945 = [A945, B945, C945];
const map<int> MAP945 = {a: A945, b: B945};
const map<map<int>> NESTED945 = {x: MAP945, y: {c: C945}};
const int PICK945 = FLAG945 ? A945 : B945;
const int NEG945 = -A945;
const int? MAYBE945 = ();
const int DEF945 = MAYBE945 ?: 0;
const string TEMPLATE945 = string `${A945}-${S945}`;
const int SHIFTED945 = A945 << 2;
const int BITS945 = SHIFTED945 | (B945 & 7) ^ 1;

function run945() returns int {
    string s = string `${F945}${D945}${S945}${LIST945.length()}${MAP945.length()}${TEMPLATE945}${NESTED945.length()}`;
    return s.length() + PICK945 + NEG945 + DEF945 + BITS945;
}

const int A946 = 3;
const int B946 = A946 * 7 + 2;
const int C946 = (B946 - A946) % 5;
const float F946 = <float>B946 / 2.0;
const decimal D946 = 1.5d * 3;
const string S946 = "prefix" + "x";
const boolean FLAG946 = B946 > 10;
const int[] LIST946 = [A946, B946, C946];
const map<int> MAP946 = {a: A946, b: B946};
const map<map<int>> NESTED946 = {x: MAP946, y: {c: C946}};
const int PICK946 = FLAG946 ? A946 : B946;
const int NEG946 = -A946;
const int? MAYBE946 = ();
const int DEF946 = MAYBE946 ?: 0;
const string TEMPLATE946 = string `${A946}-${S946}`;
const int SHIFTED946 = A946 << 2;
const int BITS946 = SHIFTED946 | (B946 & 7) ^ 1;

function run946() returns int {
    string s = string `${F946}${D946}${S946}${LIST946.length()}${MAP946.length()}${TEMPLATE946}${NESTED946.length()}`;
    return s.length() + PICK946 + NEG946 + DEF946 + BITS946;
}

const int A947 = 3;
const int B947 = A947 * 7 + 2;
const int C947 = (B947 - A947) % 5;
const float F947 = <float>B947 / 2.0;
const decimal D947 = 1.5d * 3;
const string S947 = "prefix" + "x";
const boolean FLAG947 = B947 > 10;
const int[] LIST947 = [A947, B947, C947];
const map<int> MAP947 = {a: A947, b: B947};
const map<map<int>> NESTED947 = {x: MAP947, y: {c: C947}};
const int PICK947 = FLAG947 ? A947 : B947;
const int NEG947 = -A947;
const int? MAYBE947 = ();
const int DEF947 = MAYBE947 ?: 0;
const string TEMPLATE947 = string `${A947}-${S947}`;
const int SHIFTED947 = A947 << 2;
const int BITS947 = SHIFTED947 | (B947 & 7) ^ 1;

function run947() returns int {
    string s = string `${F947}${D947}${S947}${LIST947.length()}${MAP947.length()}${TEMPLATE947}${NESTED947.length()}`;
    return s.length() + PICK947 + NEG947 + DEF947 + BITS947;
}

const int A948 = 3;
const int B948 = A948 * 7 + 2;
const int C948 = (B948 - A948) % 5;
const float F948 = <float>B948 / 2.0;
const decimal D948 = 1.5d * 3;
const string S948 = "prefix" + "x";
const boolean FLAG948 = B948 > 10;
const int[] LIST948 = [A948, B948, C948];
const map<int> MAP948 = {a: A948, b: B948};
const map<map<int>> NESTED948 = {x: MAP948, y: {c: C948}};
const int PICK948 = FLAG948 ? A948 : B948;
const int NEG948 = -A948;
const int? MAYBE948 = ();
const int DEF948 = MAYBE948 ?: 0;
const string TEMPLATE948 = string `${A948}-${S948}`;
const int SHIFTED948 = A948 << 2;
const int BITS948 = SHIFTED948 | (B948 & 7) ^ 1;

function run948() returns int {
    string s = string `${F948}${D948}${S948}${LIST948.length()}${MAP948.length()}${TEMPLATE948}${NESTED948.length()}`;
    return s.length() + PICK948 + NEG948 + DEF948 + BITS948;
}

const int A949 = 3;
const int B949 = A949 * 7 + 2;
const int C949 = (B949 - A949) % 5;
const float F949 = <float>B949 / 2.0;
const decimal D949 = 1.5d * 3;
const string S949 = "prefix" + "x";
const boolean FLAG949 = B949 > 10;
const int[] LIST949 = [A949, B949, C949];
const map<int> MAP949 = {a: A949, b: B949};
const map<map<int>> NESTED949 = {x: MAP949, y: {c: C949}};
const int PICK949 = FLAG949 ? A949 : B949;
const int NEG949 = -A949;
const int? MAYBE949 = ();
const int DEF949 = MAYBE949 ?: 0;
const string TEMPLATE949 = string `${A949}-${S949}`;
const int SHIFTED949 = A949 << 2;
const int BITS949 = SHIFTED949 | (B949 & 7) ^ 1;

function run949() returns int {
    string s = string `${F949}${D949}${S949}${LIST949.length()}${MAP949.length()}${TEMPLATE949}${NESTED949.length()}`;
    return s.length() + PICK949 + NEG949 + DEF949 + BITS949;
}

const int A950 = 3;
const int B950 = A950 * 7 + 2;
const int C950 = (B950 - A950) % 5;
const float F950 = <float>B950 / 2.0;
const decimal D950 = 1.5d * 3;
const string S950 = "prefix" + "x";
const boolean FLAG950 = B950 > 10;
const int[] LIST950 = [A950, B950, C950];
const map<int> MAP950 = {a: A950, b: B950};
const map<map<int>> NESTED950 = {x: MAP950, y: {c: C950}};
const int PICK950 = FLAG950 ? A950 : B950;
const int NEG950 = -A950;
const int? MAYBE950 = ();
const int DEF950 = MAYBE950 ?: 0;
const string TEMPLATE950 = string `${A950}-${S950}`;
const int SHIFTED950 = A950 << 2;
const int BITS950 = SHIFTED950 | (B950 & 7) ^ 1;

function run950() returns int {
    string s = string `${F950}${D950}${S950}${LIST950.length()}${MAP950.length()}${TEMPLATE950}${NESTED950.length()}`;
    return s.length() + PICK950 + NEG950 + DEF950 + BITS950;
}

const int A951 = 3;
const int B951 = A951 * 7 + 2;
const int C951 = (B951 - A951) % 5;
const float F951 = <float>B951 / 2.0;
const decimal D951 = 1.5d * 3;
const string S951 = "prefix" + "x";
const boolean FLAG951 = B951 > 10;
const int[] LIST951 = [A951, B951, C951];
const map<int> MAP951 = {a: A951, b: B951};
const map<map<int>> NESTED951 = {x: MAP951, y: {c: C951}};
const int PICK951 = FLAG951 ? A951 : B951;
const int NEG951 = -A951;
const int? MAYBE951 = ();
const int DEF951 = MAYBE951 ?: 0;
const string TEMPLATE951 = string `${A951}-${S951}`;
const int SHIFTED951 = A951 << 2;
const int BITS951 = SHIFTED951 | (B951 & 7) ^ 1;

function run951() returns int {
    string s = string `${F951}${D951}${S951}${LIST951.length()}${MAP951.length()}${TEMPLATE951}${NESTED951.length()}`;
    return s.length() + PICK951 + NEG951 + DEF951 + BITS951;
}

const int A952 = 3;
const int B952 = A952 * 7 + 2;
const int C952 = (B952 - A952) % 5;
const float F952 = <float>B952 / 2.0;
const decimal D952 = 1.5d * 3;
const string S952 = "prefix" + "x";
const boolean FLAG952 = B952 > 10;
const int[] LIST952 = [A952, B952, C952];
const map<int> MAP952 = {a: A952, b: B952};
const map<map<int>> NESTED952 = {x: MAP952, y: {c: C952}};
const int PICK952 = FLAG952 ? A952 : B952;
const int NEG952 = -A952;
const int? MAYBE952 = ();
const int DEF952 = MAYBE952 ?: 0;
const string TEMPLATE952 = string `${A952}-${S952}`;
const int SHIFTED952 = A952 << 2;
const int BITS952 = SHIFTED952 | (B952 & 7) ^ 1;

function run952() returns int {
    string s = string `${F952}${D952}${S952}${LIST952.length()}${MAP952.length()}${TEMPLATE952}${NESTED952.length()}`;
    return s.length() + PICK952 + NEG952 + DEF952 + BITS952;
}

const int A953 = 3;
const int B953 = A953 * 7 + 2;
const int C953 = (B953 - A953) % 5;
const float F953 = <float>B953 / 2.0;
const decimal D953 = 1.5d * 3;
const string S953 = "prefix" + "x";
const boolean FLAG953 = B953 > 10;
const int[] LIST953 = [A953, B953, C953];
const map<int> MAP953 = {a: A953, b: B953};
const map<map<int>> NESTED953 = {x: MAP953, y: {c: C953}};
const int PICK953 = FLAG953 ? A953 : B953;
const int NEG953 = -A953;
const int? MAYBE953 = ();
const int DEF953 = MAYBE953 ?: 0;
const string TEMPLATE953 = string `${A953}-${S953}`;
const int SHIFTED953 = A953 << 2;
const int BITS953 = SHIFTED953 | (B953 & 7) ^ 1;

function run953() returns int {
    string s = string `${F953}${D953}${S953}${LIST953.length()}${MAP953.length()}${TEMPLATE953}${NESTED953.length()}`;
    return s.length() + PICK953 + NEG953 + DEF953 + BITS953;
}

const int A954 = 3;
const int B954 = A954 * 7 + 2;
const int C954 = (B954 - A954) % 5;
const float F954 = <float>B954 / 2.0;
const decimal D954 = 1.5d * 3;
const string S954 = "prefix" + "x";
const boolean FLAG954 = B954 > 10;
const int[] LIST954 = [A954, B954, C954];
const map<int> MAP954 = {a: A954, b: B954};
const map<map<int>> NESTED954 = {x: MAP954, y: {c: C954}};
const int PICK954 = FLAG954 ? A954 : B954;
const int NEG954 = -A954;
const int? MAYBE954 = ();
const int DEF954 = MAYBE954 ?: 0;
const string TEMPLATE954 = string `${A954}-${S954}`;
const int SHIFTED954 = A954 << 2;
const int BITS954 = SHIFTED954 | (B954 & 7) ^ 1;

function run954() returns int {
    string s = string `${F954}${D954}${S954}${LIST954.length()}${MAP954.length()}${TEMPLATE954}${NESTED954.length()}`;
    return s.length() + PICK954 + NEG954 + DEF954 + BITS954;
}

const int A955 = 3;
const int B955 = A955 * 7 + 2;
const int C955 = (B955 - A955) % 5;
const float F955 = <float>B955 / 2.0;
const decimal D955 = 1.5d * 3;
const string S955 = "prefix" + "x";
const boolean FLAG955 = B955 > 10;
const int[] LIST955 = [A955, B955, C955];
const map<int> MAP955 = {a: A955, b: B955};
const map<map<int>> NESTED955 = {x: MAP955, y: {c: C955}};
const int PICK955 = FLAG955 ? A955 : B955;
const int NEG955 = -A955;
const int? MAYBE955 = ();
const int DEF955 = MAYBE955 ?: 0;
const string TEMPLATE955 = string `${A955}-${S955}`;
const int SHIFTED955 = A955 << 2;
const int BITS955 = SHIFTED955 | (B955 & 7) ^ 1;

function run955() returns int {
    string s = string `${F955}${D955}${S955}${LIST955.length()}${MAP955.length()}${TEMPLATE955}${NESTED955.length()}`;
    return s.length() + PICK955 + NEG955 + DEF955 + BITS955;
}

const int A956 = 3;
const int B956 = A956 * 7 + 2;
const int C956 = (B956 - A956) % 5;
const float F956 = <float>B956 / 2.0;
const decimal D956 = 1.5d * 3;
const string S956 = "prefix" + "x";
const boolean FLAG956 = B956 > 10;
const int[] LIST956 = [A956, B956, C956];
const map<int> MAP956 = {a: A956, b: B956};
const map<map<int>> NESTED956 = {x: MAP956, y: {c: C956}};
const int PICK956 = FLAG956 ? A956 : B956;
const int NEG956 = -A956;
const int? MAYBE956 = ();
const int DEF956 = MAYBE956 ?: 0;
const string TEMPLATE956 = string `${A956}-${S956}`;
const int SHIFTED956 = A956 << 2;
const int BITS956 = SHIFTED956 | (B956 & 7) ^ 1;

function run956() returns int {
    string s = string `${F956}${D956}${S956}${LIST956.length()}${MAP956.length()}${TEMPLATE956}${NESTED956.length()}`;
    return s.length() + PICK956 + NEG956 + DEF956 + BITS956;
}

const int A957 = 3;
const int B957 = A957 * 7 + 2;
const int C957 = (B957 - A957) % 5;
const float F957 = <float>B957 / 2.0;
const decimal D957 = 1.5d * 3;
const string S957 = "prefix" + "x";
const boolean FLAG957 = B957 > 10;
const int[] LIST957 = [A957, B957, C957];
const map<int> MAP957 = {a: A957, b: B957};
const map<map<int>> NESTED957 = {x: MAP957, y: {c: C957}};
const int PICK957 = FLAG957 ? A957 : B957;
const int NEG957 = -A957;
const int? MAYBE957 = ();
const int DEF957 = MAYBE957 ?: 0;
const string TEMPLATE957 = string `${A957}-${S957}`;
const int SHIFTED957 = A957 << 2;
const int BITS957 = SHIFTED957 | (B957 & 7) ^ 1;

function run957() returns int {
    string s = string `${F957}${D957}${S957}${LIST957.length()}${MAP957.length()}${TEMPLATE957}${NESTED957.length()}`;
    return s.length() + PICK957 + NEG957 + DEF957 + BITS957;
}

const int A958 = 3;
const int B958 = A958 * 7 + 2;
const int C958 = (B958 - A958) % 5;
const float F958 = <float>B958 / 2.0;
const decimal D958 = 1.5d * 3;
const string S958 = "prefix" + "x";
const boolean FLAG958 = B958 > 10;
const int[] LIST958 = [A958, B958, C958];
const map<int> MAP958 = {a: A958, b: B958};
const map<map<int>> NESTED958 = {x: MAP958, y: {c: C958}};
const int PICK958 = FLAG958 ? A958 : B958;
const int NEG958 = -A958;
const int? MAYBE958 = ();
const int DEF958 = MAYBE958 ?: 0;
const string TEMPLATE958 = string `${A958}-${S958}`;
const int SHIFTED958 = A958 << 2;
const int BITS958 = SHIFTED958 | (B958 & 7) ^ 1;

function run958() returns int {
    string s = string `${F958}${D958}${S958}${LIST958.length()}${MAP958.length()}${TEMPLATE958}${NESTED958.length()}`;
    return s.length() + PICK958 + NEG958 + DEF958 + BITS958;
}

const int A959 = 3;
const int B959 = A959 * 7 + 2;
const int C959 = (B959 - A959) % 5;
const float F959 = <float>B959 / 2.0;
const decimal D959 = 1.5d * 3;
const string S959 = "prefix" + "x";
const boolean FLAG959 = B959 > 10;
const int[] LIST959 = [A959, B959, C959];
const map<int> MAP959 = {a: A959, b: B959};
const map<map<int>> NESTED959 = {x: MAP959, y: {c: C959}};
const int PICK959 = FLAG959 ? A959 : B959;
const int NEG959 = -A959;
const int? MAYBE959 = ();
const int DEF959 = MAYBE959 ?: 0;
const string TEMPLATE959 = string `${A959}-${S959}`;
const int SHIFTED959 = A959 << 2;
const int BITS959 = SHIFTED959 | (B959 & 7) ^ 1;

function run959() returns int {
    string s = string `${F959}${D959}${S959}${LIST959.length()}${MAP959.length()}${TEMPLATE959}${NESTED959.length()}`;
    return s.length() + PICK959 + NEG959 + DEF959 + BITS959;
}

const int A960 = 3;
const int B960 = A960 * 7 + 2;
const int C960 = (B960 - A960) % 5;
const float F960 = <float>B960 / 2.0;
const decimal D960 = 1.5d * 3;
const string S960 = "prefix" + "x";
const boolean FLAG960 = B960 > 10;
const int[] LIST960 = [A960, B960, C960];
const map<int> MAP960 = {a: A960, b: B960};
const map<map<int>> NESTED960 = {x: MAP960, y: {c: C960}};
const int PICK960 = FLAG960 ? A960 : B960;
const int NEG960 = -A960;
const int? MAYBE960 = ();
const int DEF960 = MAYBE960 ?: 0;
const string TEMPLATE960 = string `${A960}-${S960}`;
const int SHIFTED960 = A960 << 2;
const int BITS960 = SHIFTED960 | (B960 & 7) ^ 1;

function run960() returns int {
    string s = string `${F960}${D960}${S960}${LIST960.length()}${MAP960.length()}${TEMPLATE960}${NESTED960.length()}`;
    return s.length() + PICK960 + NEG960 + DEF960 + BITS960;
}

const int A961 = 3;
const int B961 = A961 * 7 + 2;
const int C961 = (B961 - A961) % 5;
const float F961 = <float>B961 / 2.0;
const decimal D961 = 1.5d * 3;
const string S961 = "prefix" + "x";
const boolean FLAG961 = B961 > 10;
const int[] LIST961 = [A961, B961, C961];
const map<int> MAP961 = {a: A961, b: B961};
const map<map<int>> NESTED961 = {x: MAP961, y: {c: C961}};
const int PICK961 = FLAG961 ? A961 : B961;
const int NEG961 = -A961;
const int? MAYBE961 = ();
const int DEF961 = MAYBE961 ?: 0;
const string TEMPLATE961 = string `${A961}-${S961}`;
const int SHIFTED961 = A961 << 2;
const int BITS961 = SHIFTED961 | (B961 & 7) ^ 1;

function run961() returns int {
    string s = string `${F961}${D961}${S961}${LIST961.length()}${MAP961.length()}${TEMPLATE961}${NESTED961.length()}`;
    return s.length() + PICK961 + NEG961 + DEF961 + BITS961;
}

const int A962 = 3;
const int B962 = A962 * 7 + 2;
const int C962 = (B962 - A962) % 5;
const float F962 = <float>B962 / 2.0;
const decimal D962 = 1.5d * 3;
const string S962 = "prefix" + "x";
const boolean FLAG962 = B962 > 10;
const int[] LIST962 = [A962, B962, C962];
const map<int> MAP962 = {a: A962, b: B962};
const map<map<int>> NESTED962 = {x: MAP962, y: {c: C962}};
const int PICK962 = FLAG962 ? A962 : B962;
const int NEG962 = -A962;
const int? MAYBE962 = ();
const int DEF962 = MAYBE962 ?: 0;
const string TEMPLATE962 = string `${A962}-${S962}`;
const int SHIFTED962 = A962 << 2;
const int BITS962 = SHIFTED962 | (B962 & 7) ^ 1;

function run962() returns int {
    string s = string `${F962}${D962}${S962}${LIST962.length()}${MAP962.length()}${TEMPLATE962}${NESTED962.length()}`;
    return s.length() + PICK962 + NEG962 + DEF962 + BITS962;
}

const int A963 = 3;
const int B963 = A963 * 7 + 2;
const int C963 = (B963 - A963) % 5;
const float F963 = <float>B963 / 2.0;
const decimal D963 = 1.5d * 3;
const string S963 = "prefix" + "x";
const boolean FLAG963 = B963 > 10;
const int[] LIST963 = [A963, B963, C963];
const map<int> MAP963 = {a: A963, b: B963};
const map<map<int>> NESTED963 = {x: MAP963, y: {c: C963}};
const int PICK963 = FLAG963 ? A963 : B963;
const int NEG963 = -A963;
const int? MAYBE963 = ();
const int DEF963 = MAYBE963 ?: 0;
const string TEMPLATE963 = string `${A963}-${S963}`;
const int SHIFTED963 = A963 << 2;
const int BITS963 = SHIFTED963 | (B963 & 7) ^ 1;

function run963() returns int {
    string s = string `${F963}${D963}${S963}${LIST963.length()}${MAP963.length()}${TEMPLATE963}${NESTED963.length()}`;
    return s.length() + PICK963 + NEG963 + DEF963 + BITS963;
}

const int A964 = 3;
const int B964 = A964 * 7 + 2;
const int C964 = (B964 - A964) % 5;
const float F964 = <float>B964 / 2.0;
const decimal D964 = 1.5d * 3;
const string S964 = "prefix" + "x";
const boolean FLAG964 = B964 > 10;
const int[] LIST964 = [A964, B964, C964];
const map<int> MAP964 = {a: A964, b: B964};
const map<map<int>> NESTED964 = {x: MAP964, y: {c: C964}};
const int PICK964 = FLAG964 ? A964 : B964;
const int NEG964 = -A964;
const int? MAYBE964 = ();
const int DEF964 = MAYBE964 ?: 0;
const string TEMPLATE964 = string `${A964}-${S964}`;
const int SHIFTED964 = A964 << 2;
const int BITS964 = SHIFTED964 | (B964 & 7) ^ 1;

function run964() returns int {
    string s = string `${F964}${D964}${S964}${LIST964.length()}${MAP964.length()}${TEMPLATE964}${NESTED964.length()}`;
    return s.length() + PICK964 + NEG964 + DEF964 + BITS964;
}

const int A965 = 3;
const int B965 = A965 * 7 + 2;
const int C965 = (B965 - A965) % 5;
const float F965 = <float>B965 / 2.0;
const decimal D965 = 1.5d * 3;
const string S965 = "prefix" + "x";
const boolean FLAG965 = B965 > 10;
const int[] LIST965 = [A965, B965, C965];
const map<int> MAP965 = {a: A965, b: B965};
const map<map<int>> NESTED965 = {x: MAP965, y: {c: C965}};
const int PICK965 = FLAG965 ? A965 : B965;
const int NEG965 = -A965;
const int? MAYBE965 = ();
const int DEF965 = MAYBE965 ?: 0;
const string TEMPLATE965 = string `${A965}-${S965}`;
const int SHIFTED965 = A965 << 2;
const int BITS965 = SHIFTED965 | (B965 & 7) ^ 1;

function run965() returns int {
    string s = string `${F965}${D965}${S965}${LIST965.length()}${MAP965.length()}${TEMPLATE965}${NESTED965.length()}`;
    return s.length() + PICK965 + NEG965 + DEF965 + BITS965;
}

const int A966 = 3;
const int B966 = A966 * 7 + 2;
const int C966 = (B966 - A966) % 5;
const float F966 = <float>B966 / 2.0;
const decimal D966 = 1.5d * 3;
const string S966 = "prefix" + "x";
const boolean FLAG966 = B966 > 10;
const int[] LIST966 = [A966, B966, C966];
const map<int> MAP966 = {a: A966, b: B966};
const map<map<int>> NESTED966 = {x: MAP966, y: {c: C966}};
const int PICK966 = FLAG966 ? A966 : B966;
const int NEG966 = -A966;
const int? MAYBE966 = ();
const int DEF966 = MAYBE966 ?: 0;
const string TEMPLATE966 = string `${A966}-${S966}`;
const int SHIFTED966 = A966 << 2;
const int BITS966 = SHIFTED966 | (B966 & 7) ^ 1;

function run966() returns int {
    string s = string `${F966}${D966}${S966}${LIST966.length()}${MAP966.length()}${TEMPLATE966}${NESTED966.length()}`;
    return s.length() + PICK966 + NEG966 + DEF966 + BITS966;
}

const int A967 = 3;
const int B967 = A967 * 7 + 2;
const int C967 = (B967 - A967) % 5;
const float F967 = <float>B967 / 2.0;
const decimal D967 = 1.5d * 3;
const string S967 = "prefix" + "x";
const boolean FLAG967 = B967 > 10;
const int[] LIST967 = [A967, B967, C967];
const map<int> MAP967 = {a: A967, b: B967};
const map<map<int>> NESTED967 = {x: MAP967, y: {c: C967}};
const int PICK967 = FLAG967 ? A967 : B967;
const int NEG967 = -A967;
const int? MAYBE967 = ();
const int DEF967 = MAYBE967 ?: 0;
const string TEMPLATE967 = string `${A967}-${S967}`;
const int SHIFTED967 = A967 << 2;
const int BITS967 = SHIFTED967 | (B967 & 7) ^ 1;

function run967() returns int {
    string s = string `${F967}${D967}${S967}${LIST967.length()}${MAP967.length()}${TEMPLATE967}${NESTED967.length()}`;
    return s.length() + PICK967 + NEG967 + DEF967 + BITS967;
}

const int A968 = 3;
const int B968 = A968 * 7 + 2;
const int C968 = (B968 - A968) % 5;
const float F968 = <float>B968 / 2.0;
const decimal D968 = 1.5d * 3;
const string S968 = "prefix" + "x";
const boolean FLAG968 = B968 > 10;
const int[] LIST968 = [A968, B968, C968];
const map<int> MAP968 = {a: A968, b: B968};
const map<map<int>> NESTED968 = {x: MAP968, y: {c: C968}};
const int PICK968 = FLAG968 ? A968 : B968;
const int NEG968 = -A968;
const int? MAYBE968 = ();
const int DEF968 = MAYBE968 ?: 0;
const string TEMPLATE968 = string `${A968}-${S968}`;
const int SHIFTED968 = A968 << 2;
const int BITS968 = SHIFTED968 | (B968 & 7) ^ 1;

function run968() returns int {
    string s = string `${F968}${D968}${S968}${LIST968.length()}${MAP968.length()}${TEMPLATE968}${NESTED968.length()}`;
    return s.length() + PICK968 + NEG968 + DEF968 + BITS968;
}

const int A969 = 3;
const int B969 = A969 * 7 + 2;
const int C969 = (B969 - A969) % 5;
const float F969 = <float>B969 / 2.0;
const decimal D969 = 1.5d * 3;
const string S969 = "prefix" + "x";
const boolean FLAG969 = B969 > 10;
const int[] LIST969 = [A969, B969, C969];
const map<int> MAP969 = {a: A969, b: B969};
const map<map<int>> NESTED969 = {x: MAP969, y: {c: C969}};
const int PICK969 = FLAG969 ? A969 : B969;
const int NEG969 = -A969;
const int? MAYBE969 = ();
const int DEF969 = MAYBE969 ?: 0;
const string TEMPLATE969 = string `${A969}-${S969}`;
const int SHIFTED969 = A969 << 2;
const int BITS969 = SHIFTED969 | (B969 & 7) ^ 1;

function run969() returns int {
    string s = string `${F969}${D969}${S969}${LIST969.length()}${MAP969.length()}${TEMPLATE969}${NESTED969.length()}`;
    return s.length() + PICK969 + NEG969 + DEF969 + BITS969;
}

const int A970 = 3;
const int B970 = A970 * 7 + 2;
const int C970 = (B970 - A970) % 5;
const float F970 = <float>B970 / 2.0;
const decimal D970 = 1.5d * 3;
const string S970 = "prefix" + "x";
const boolean FLAG970 = B970 > 10;
const int[] LIST970 = [A970, B970, C970];
const map<int> MAP970 = {a: A970, b: B970};
const map<map<int>> NESTED970 = {x: MAP970, y: {c: C970}};
const int PICK970 = FLAG970 ? A970 : B970;
const int NEG970 = -A970;
const int? MAYBE970 = ();
const int DEF970 = MAYBE970 ?: 0;
const string TEMPLATE970 = string `${A970}-${S970}`;
const int SHIFTED970 = A970 << 2;
const int BITS970 = SHIFTED970 | (B970 & 7) ^ 1;

function run970() returns int {
    string s = string `${F970}${D970}${S970}${LIST970.length()}${MAP970.length()}${TEMPLATE970}${NESTED970.length()}`;
    return s.length() + PICK970 + NEG970 + DEF970 + BITS970;
}

const int A971 = 3;
const int B971 = A971 * 7 + 2;
const int C971 = (B971 - A971) % 5;
const float F971 = <float>B971 / 2.0;
const decimal D971 = 1.5d * 3;
const string S971 = "prefix" + "x";
const boolean FLAG971 = B971 > 10;
const int[] LIST971 = [A971, B971, C971];
const map<int> MAP971 = {a: A971, b: B971};
const map<map<int>> NESTED971 = {x: MAP971, y: {c: C971}};
const int PICK971 = FLAG971 ? A971 : B971;
const int NEG971 = -A971;
const int? MAYBE971 = ();
const int DEF971 = MAYBE971 ?: 0;
const string TEMPLATE971 = string `${A971}-${S971}`;
const int SHIFTED971 = A971 << 2;
const int BITS971 = SHIFTED971 | (B971 & 7) ^ 1;

function run971() returns int {
    string s = string `${F971}${D971}${S971}${LIST971.length()}${MAP971.length()}${TEMPLATE971}${NESTED971.length()}`;
    return s.length() + PICK971 + NEG971 + DEF971 + BITS971;
}

const int A972 = 3;
const int B972 = A972 * 7 + 2;
const int C972 = (B972 - A972) % 5;
const float F972 = <float>B972 / 2.0;
const decimal D972 = 1.5d * 3;
const string S972 = "prefix" + "x";
const boolean FLAG972 = B972 > 10;
const int[] LIST972 = [A972, B972, C972];
const map<int> MAP972 = {a: A972, b: B972};
const map<map<int>> NESTED972 = {x: MAP972, y: {c: C972}};
const int PICK972 = FLAG972 ? A972 : B972;
const int NEG972 = -A972;
const int? MAYBE972 = ();
const int DEF972 = MAYBE972 ?: 0;
const string TEMPLATE972 = string `${A972}-${S972}`;
const int SHIFTED972 = A972 << 2;
const int BITS972 = SHIFTED972 | (B972 & 7) ^ 1;

function run972() returns int {
    string s = string `${F972}${D972}${S972}${LIST972.length()}${MAP972.length()}${TEMPLATE972}${NESTED972.length()}`;
    return s.length() + PICK972 + NEG972 + DEF972 + BITS972;
}

const int A973 = 3;
const int B973 = A973 * 7 + 2;
const int C973 = (B973 - A973) % 5;
const float F973 = <float>B973 / 2.0;
const decimal D973 = 1.5d * 3;
const string S973 = "prefix" + "x";
const boolean FLAG973 = B973 > 10;
const int[] LIST973 = [A973, B973, C973];
const map<int> MAP973 = {a: A973, b: B973};
const map<map<int>> NESTED973 = {x: MAP973, y: {c: C973}};
const int PICK973 = FLAG973 ? A973 : B973;
const int NEG973 = -A973;
const int? MAYBE973 = ();
const int DEF973 = MAYBE973 ?: 0;
const string TEMPLATE973 = string `${A973}-${S973}`;
const int SHIFTED973 = A973 << 2;
const int BITS973 = SHIFTED973 | (B973 & 7) ^ 1;

function run973() returns int {
    string s = string `${F973}${D973}${S973}${LIST973.length()}${MAP973.length()}${TEMPLATE973}${NESTED973.length()}`;
    return s.length() + PICK973 + NEG973 + DEF973 + BITS973;
}

const int A974 = 3;
const int B974 = A974 * 7 + 2;
const int C974 = (B974 - A974) % 5;
const float F974 = <float>B974 / 2.0;
const decimal D974 = 1.5d * 3;
const string S974 = "prefix" + "x";
const boolean FLAG974 = B974 > 10;
const int[] LIST974 = [A974, B974, C974];
const map<int> MAP974 = {a: A974, b: B974};
const map<map<int>> NESTED974 = {x: MAP974, y: {c: C974}};
const int PICK974 = FLAG974 ? A974 : B974;
const int NEG974 = -A974;
const int? MAYBE974 = ();
const int DEF974 = MAYBE974 ?: 0;
const string TEMPLATE974 = string `${A974}-${S974}`;
const int SHIFTED974 = A974 << 2;
const int BITS974 = SHIFTED974 | (B974 & 7) ^ 1;

function run974() returns int {
    string s = string `${F974}${D974}${S974}${LIST974.length()}${MAP974.length()}${TEMPLATE974}${NESTED974.length()}`;
    return s.length() + PICK974 + NEG974 + DEF974 + BITS974;
}

const int A975 = 3;
const int B975 = A975 * 7 + 2;
const int C975 = (B975 - A975) % 5;
const float F975 = <float>B975 / 2.0;
const decimal D975 = 1.5d * 3;
const string S975 = "prefix" + "x";
const boolean FLAG975 = B975 > 10;
const int[] LIST975 = [A975, B975, C975];
const map<int> MAP975 = {a: A975, b: B975};
const map<map<int>> NESTED975 = {x: MAP975, y: {c: C975}};
const int PICK975 = FLAG975 ? A975 : B975;
const int NEG975 = -A975;
const int? MAYBE975 = ();
const int DEF975 = MAYBE975 ?: 0;
const string TEMPLATE975 = string `${A975}-${S975}`;
const int SHIFTED975 = A975 << 2;
const int BITS975 = SHIFTED975 | (B975 & 7) ^ 1;

function run975() returns int {
    string s = string `${F975}${D975}${S975}${LIST975.length()}${MAP975.length()}${TEMPLATE975}${NESTED975.length()}`;
    return s.length() + PICK975 + NEG975 + DEF975 + BITS975;
}

const int A976 = 3;
const int B976 = A976 * 7 + 2;
const int C976 = (B976 - A976) % 5;
const float F976 = <float>B976 / 2.0;
const decimal D976 = 1.5d * 3;
const string S976 = "prefix" + "x";
const boolean FLAG976 = B976 > 10;
const int[] LIST976 = [A976, B976, C976];
const map<int> MAP976 = {a: A976, b: B976};
const map<map<int>> NESTED976 = {x: MAP976, y: {c: C976}};
const int PICK976 = FLAG976 ? A976 : B976;
const int NEG976 = -A976;
const int? MAYBE976 = ();
const int DEF976 = MAYBE976 ?: 0;
const string TEMPLATE976 = string `${A976}-${S976}`;
const int SHIFTED976 = A976 << 2;
const int BITS976 = SHIFTED976 | (B976 & 7) ^ 1;

function run976() returns int {
    string s = string `${F976}${D976}${S976}${LIST976.length()}${MAP976.length()}${TEMPLATE976}${NESTED976.length()}`;
    return s.length() + PICK976 + NEG976 + DEF976 + BITS976;
}

const int A977 = 3;
const int B977 = A977 * 7 + 2;
const int C977 = (B977 - A977) % 5;
const float F977 = <float>B977 / 2.0;
const decimal D977 = 1.5d * 3;
const string S977 = "prefix" + "x";
const boolean FLAG977 = B977 > 10;
const int[] LIST977 = [A977, B977, C977];
const map<int> MAP977 = {a: A977, b: B977};
const map<map<int>> NESTED977 = {x: MAP977, y: {c: C977}};
const int PICK977 = FLAG977 ? A977 : B977;
const int NEG977 = -A977;
const int? MAYBE977 = ();
const int DEF977 = MAYBE977 ?: 0;
const string TEMPLATE977 = string `${A977}-${S977}`;
const int SHIFTED977 = A977 << 2;
const int BITS977 = SHIFTED977 | (B977 & 7) ^ 1;

function run977() returns int {
    string s = string `${F977}${D977}${S977}${LIST977.length()}${MAP977.length()}${TEMPLATE977}${NESTED977.length()}`;
    return s.length() + PICK977 + NEG977 + DEF977 + BITS977;
}

const int A978 = 3;
const int B978 = A978 * 7 + 2;
const int C978 = (B978 - A978) % 5;
const float F978 = <float>B978 / 2.0;
const decimal D978 = 1.5d * 3;
const string S978 = "prefix" + "x";
const boolean FLAG978 = B978 > 10;
const int[] LIST978 = [A978, B978, C978];
const map<int> MAP978 = {a: A978, b: B978};
const map<map<int>> NESTED978 = {x: MAP978, y: {c: C978}};
const int PICK978 = FLAG978 ? A978 : B978;
const int NEG978 = -A978;
const int? MAYBE978 = ();
const int DEF978 = MAYBE978 ?: 0;
const string TEMPLATE978 = string `${A978}-${S978}`;
const int SHIFTED978 = A978 << 2;
const int BITS978 = SHIFTED978 | (B978 & 7) ^ 1;

function run978() returns int {
    string s = string `${F978}${D978}${S978}${LIST978.length()}${MAP978.length()}${TEMPLATE978}${NESTED978.length()}`;
    return s.length() + PICK978 + NEG978 + DEF978 + BITS978;
}

const int A979 = 3;
const int B979 = A979 * 7 + 2;
const int C979 = (B979 - A979) % 5;
const float F979 = <float>B979 / 2.0;
const decimal D979 = 1.5d * 3;
const string S979 = "prefix" + "x";
const boolean FLAG979 = B979 > 10;
const int[] LIST979 = [A979, B979, C979];
const map<int> MAP979 = {a: A979, b: B979};
const map<map<int>> NESTED979 = {x: MAP979, y: {c: C979}};
const int PICK979 = FLAG979 ? A979 : B979;
const int NEG979 = -A979;
const int? MAYBE979 = ();
const int DEF979 = MAYBE979 ?: 0;
const string TEMPLATE979 = string `${A979}-${S979}`;
const int SHIFTED979 = A979 << 2;
const int BITS979 = SHIFTED979 | (B979 & 7) ^ 1;

function run979() returns int {
    string s = string `${F979}${D979}${S979}${LIST979.length()}${MAP979.length()}${TEMPLATE979}${NESTED979.length()}`;
    return s.length() + PICK979 + NEG979 + DEF979 + BITS979;
}

const int A980 = 3;
const int B980 = A980 * 7 + 2;
const int C980 = (B980 - A980) % 5;
const float F980 = <float>B980 / 2.0;
const decimal D980 = 1.5d * 3;
const string S980 = "prefix" + "x";
const boolean FLAG980 = B980 > 10;
const int[] LIST980 = [A980, B980, C980];
const map<int> MAP980 = {a: A980, b: B980};
const map<map<int>> NESTED980 = {x: MAP980, y: {c: C980}};
const int PICK980 = FLAG980 ? A980 : B980;
const int NEG980 = -A980;
const int? MAYBE980 = ();
const int DEF980 = MAYBE980 ?: 0;
const string TEMPLATE980 = string `${A980}-${S980}`;
const int SHIFTED980 = A980 << 2;
const int BITS980 = SHIFTED980 | (B980 & 7) ^ 1;

function run980() returns int {
    string s = string `${F980}${D980}${S980}${LIST980.length()}${MAP980.length()}${TEMPLATE980}${NESTED980.length()}`;
    return s.length() + PICK980 + NEG980 + DEF980 + BITS980;
}

const int A981 = 3;
const int B981 = A981 * 7 + 2;
const int C981 = (B981 - A981) % 5;
const float F981 = <float>B981 / 2.0;
const decimal D981 = 1.5d * 3;
const string S981 = "prefix" + "x";
const boolean FLAG981 = B981 > 10;
const int[] LIST981 = [A981, B981, C981];
const map<int> MAP981 = {a: A981, b: B981};
const map<map<int>> NESTED981 = {x: MAP981, y: {c: C981}};
const int PICK981 = FLAG981 ? A981 : B981;
const int NEG981 = -A981;
const int? MAYBE981 = ();
const int DEF981 = MAYBE981 ?: 0;
const string TEMPLATE981 = string `${A981}-${S981}`;
const int SHIFTED981 = A981 << 2;
const int BITS981 = SHIFTED981 | (B981 & 7) ^ 1;

function run981() returns int {
    string s = string `${F981}${D981}${S981}${LIST981.length()}${MAP981.length()}${TEMPLATE981}${NESTED981.length()}`;
    return s.length() + PICK981 + NEG981 + DEF981 + BITS981;
}

const int A982 = 3;
const int B982 = A982 * 7 + 2;
const int C982 = (B982 - A982) % 5;
const float F982 = <float>B982 / 2.0;
const decimal D982 = 1.5d * 3;
const string S982 = "prefix" + "x";
const boolean FLAG982 = B982 > 10;
const int[] LIST982 = [A982, B982, C982];
const map<int> MAP982 = {a: A982, b: B982};
const map<map<int>> NESTED982 = {x: MAP982, y: {c: C982}};
const int PICK982 = FLAG982 ? A982 : B982;
const int NEG982 = -A982;
const int? MAYBE982 = ();
const int DEF982 = MAYBE982 ?: 0;
const string TEMPLATE982 = string `${A982}-${S982}`;
const int SHIFTED982 = A982 << 2;
const int BITS982 = SHIFTED982 | (B982 & 7) ^ 1;

function run982() returns int {
    string s = string `${F982}${D982}${S982}${LIST982.length()}${MAP982.length()}${TEMPLATE982}${NESTED982.length()}`;
    return s.length() + PICK982 + NEG982 + DEF982 + BITS982;
}

const int A983 = 3;
const int B983 = A983 * 7 + 2;
const int C983 = (B983 - A983) % 5;
const float F983 = <float>B983 / 2.0;
const decimal D983 = 1.5d * 3;
const string S983 = "prefix" + "x";
const boolean FLAG983 = B983 > 10;
const int[] LIST983 = [A983, B983, C983];
const map<int> MAP983 = {a: A983, b: B983};
const map<map<int>> NESTED983 = {x: MAP983, y: {c: C983}};
const int PICK983 = FLAG983 ? A983 : B983;
const int NEG983 = -A983;
const int? MAYBE983 = ();
const int DEF983 = MAYBE983 ?: 0;
const string TEMPLATE983 = string `${A983}-${S983}`;
const int SHIFTED983 = A983 << 2;
const int BITS983 = SHIFTED983 | (B983 & 7) ^ 1;

function run983() returns int {
    string s = string `${F983}${D983}${S983}${LIST983.length()}${MAP983.length()}${TEMPLATE983}${NESTED983.length()}`;
    return s.length() + PICK983 + NEG983 + DEF983 + BITS983;
}

const int A984 = 3;
const int B984 = A984 * 7 + 2;
const int C984 = (B984 - A984) % 5;
const float F984 = <float>B984 / 2.0;
const decimal D984 = 1.5d * 3;
const string S984 = "prefix" + "x";
const boolean FLAG984 = B984 > 10;
const int[] LIST984 = [A984, B984, C984];
const map<int> MAP984 = {a: A984, b: B984};
const map<map<int>> NESTED984 = {x: MAP984, y: {c: C984}};
const int PICK984 = FLAG984 ? A984 : B984;
const int NEG984 = -A984;
const int? MAYBE984 = ();
const int DEF984 = MAYBE984 ?: 0;
const string TEMPLATE984 = string `${A984}-${S984}`;
const int SHIFTED984 = A984 << 2;
const int BITS984 = SHIFTED984 | (B984 & 7) ^ 1;

function run984() returns int {
    string s = string `${F984}${D984}${S984}${LIST984.length()}${MAP984.length()}${TEMPLATE984}${NESTED984.length()}`;
    return s.length() + PICK984 + NEG984 + DEF984 + BITS984;
}

const int A985 = 3;
const int B985 = A985 * 7 + 2;
const int C985 = (B985 - A985) % 5;
const float F985 = <float>B985 / 2.0;
const decimal D985 = 1.5d * 3;
const string S985 = "prefix" + "x";
const boolean FLAG985 = B985 > 10;
const int[] LIST985 = [A985, B985, C985];
const map<int> MAP985 = {a: A985, b: B985};
const map<map<int>> NESTED985 = {x: MAP985, y: {c: C985}};
const int PICK985 = FLAG985 ? A985 : B985;
const int NEG985 = -A985;
const int? MAYBE985 = ();
const int DEF985 = MAYBE985 ?: 0;
const string TEMPLATE985 = string `${A985}-${S985}`;
const int SHIFTED985 = A985 << 2;
const int BITS985 = SHIFTED985 | (B985 & 7) ^ 1;

function run985() returns int {
    string s = string `${F985}${D985}${S985}${LIST985.length()}${MAP985.length()}${TEMPLATE985}${NESTED985.length()}`;
    return s.length() + PICK985 + NEG985 + DEF985 + BITS985;
}

const int A986 = 3;
const int B986 = A986 * 7 + 2;
const int C986 = (B986 - A986) % 5;
const float F986 = <float>B986 / 2.0;
const decimal D986 = 1.5d * 3;
const string S986 = "prefix" + "x";
const boolean FLAG986 = B986 > 10;
const int[] LIST986 = [A986, B986, C986];
const map<int> MAP986 = {a: A986, b: B986};
const map<map<int>> NESTED986 = {x: MAP986, y: {c: C986}};
const int PICK986 = FLAG986 ? A986 : B986;
const int NEG986 = -A986;
const int? MAYBE986 = ();
const int DEF986 = MAYBE986 ?: 0;
const string TEMPLATE986 = string `${A986}-${S986}`;
const int SHIFTED986 = A986 << 2;
const int BITS986 = SHIFTED986 | (B986 & 7) ^ 1;

function run986() returns int {
    string s = string `${F986}${D986}${S986}${LIST986.length()}${MAP986.length()}${TEMPLATE986}${NESTED986.length()}`;
    return s.length() + PICK986 + NEG986 + DEF986 + BITS986;
}

const int A987 = 3;
const int B987 = A987 * 7 + 2;
const int C987 = (B987 - A987) % 5;
const float F987 = <float>B987 / 2.0;
const decimal D987 = 1.5d * 3;
const string S987 = "prefix" + "x";
const boolean FLAG987 = B987 > 10;
const int[] LIST987 = [A987, B987, C987];
const map<int> MAP987 = {a: A987, b: B987};
const map<map<int>> NESTED987 = {x: MAP987, y: {c: C987}};
const int PICK987 = FLAG987 ? A987 : B987;
const int NEG987 = -A987;
const int? MAYBE987 = ();
const int DEF987 = MAYBE987 ?: 0;
const string TEMPLATE987 = string `${A987}-${S987}`;
const int SHIFTED987 = A987 << 2;
const int BITS987 = SHIFTED987 | (B987 & 7) ^ 1;

function run987() returns int {
    string s = string `${F987}${D987}${S987}${LIST987.length()}${MAP987.length()}${TEMPLATE987}${NESTED987.length()}`;
    return s.length() + PICK987 + NEG987 + DEF987 + BITS987;
}

const int A988 = 3;
const int B988 = A988 * 7 + 2;
const int C988 = (B988 - A988) % 5;
const float F988 = <float>B988 / 2.0;
const decimal D988 = 1.5d * 3;
const string S988 = "prefix" + "x";
const boolean FLAG988 = B988 > 10;
const int[] LIST988 = [A988, B988, C988];
const map<int> MAP988 = {a: A988, b: B988};
const map<map<int>> NESTED988 = {x: MAP988, y: {c: C988}};
const int PICK988 = FLAG988 ? A988 : B988;
const int NEG988 = -A988;
const int? MAYBE988 = ();
const int DEF988 = MAYBE988 ?: 0;
const string TEMPLATE988 = string `${A988}-${S988}`;
const int SHIFTED988 = A988 << 2;
const int BITS988 = SHIFTED988 | (B988 & 7) ^ 1;

function run988() returns int {
    string s = string `${F988}${D988}${S988}${LIST988.length()}${MAP988.length()}${TEMPLATE988}${NESTED988.length()}`;
    return s.length() + PICK988 + NEG988 + DEF988 + BITS988;
}

const int A989 = 3;
const int B989 = A989 * 7 + 2;
const int C989 = (B989 - A989) % 5;
const float F989 = <float>B989 / 2.0;
const decimal D989 = 1.5d * 3;
const string S989 = "prefix" + "x";
const boolean FLAG989 = B989 > 10;
const int[] LIST989 = [A989, B989, C989];
const map<int> MAP989 = {a: A989, b: B989};
const map<map<int>> NESTED989 = {x: MAP989, y: {c: C989}};
const int PICK989 = FLAG989 ? A989 : B989;
const int NEG989 = -A989;
const int? MAYBE989 = ();
const int DEF989 = MAYBE989 ?: 0;
const string TEMPLATE989 = string `${A989}-${S989}`;
const int SHIFTED989 = A989 << 2;
const int BITS989 = SHIFTED989 | (B989 & 7) ^ 1;

function run989() returns int {
    string s = string `${F989}${D989}${S989}${LIST989.length()}${MAP989.length()}${TEMPLATE989}${NESTED989.length()}`;
    return s.length() + PICK989 + NEG989 + DEF989 + BITS989;
}

const int A990 = 3;
const int B990 = A990 * 7 + 2;
const int C990 = (B990 - A990) % 5;
const float F990 = <float>B990 / 2.0;
const decimal D990 = 1.5d * 3;
const string S990 = "prefix" + "x";
const boolean FLAG990 = B990 > 10;
const int[] LIST990 = [A990, B990, C990];
const map<int> MAP990 = {a: A990, b: B990};
const map<map<int>> NESTED990 = {x: MAP990, y: {c: C990}};
const int PICK990 = FLAG990 ? A990 : B990;
const int NEG990 = -A990;
const int? MAYBE990 = ();
const int DEF990 = MAYBE990 ?: 0;
const string TEMPLATE990 = string `${A990}-${S990}`;
const int SHIFTED990 = A990 << 2;
const int BITS990 = SHIFTED990 | (B990 & 7) ^ 1;

function run990() returns int {
    string s = string `${F990}${D990}${S990}${LIST990.length()}${MAP990.length()}${TEMPLATE990}${NESTED990.length()}`;
    return s.length() + PICK990 + NEG990 + DEF990 + BITS990;
}

const int A991 = 3;
const int B991 = A991 * 7 + 2;
const int C991 = (B991 - A991) % 5;
const float F991 = <float>B991 / 2.0;
const decimal D991 = 1.5d * 3;
const string S991 = "prefix" + "x";
const boolean FLAG991 = B991 > 10;
const int[] LIST991 = [A991, B991, C991];
const map<int> MAP991 = {a: A991, b: B991};
const map<map<int>> NESTED991 = {x: MAP991, y: {c: C991}};
const int PICK991 = FLAG991 ? A991 : B991;
const int NEG991 = -A991;
const int? MAYBE991 = ();
const int DEF991 = MAYBE991 ?: 0;
const string TEMPLATE991 = string `${A991}-${S991}`;
const int SHIFTED991 = A991 << 2;
const int BITS991 = SHIFTED991 | (B991 & 7) ^ 1;

function run991() returns int {
    string s = string `${F991}${D991}${S991}${LIST991.length()}${MAP991.length()}${TEMPLATE991}${NESTED991.length()}`;
    return s.length() + PICK991 + NEG991 + DEF991 + BITS991;
}

const int A992 = 3;
const int B992 = A992 * 7 + 2;
const int C992 = (B992 - A992) % 5;
const float F992 = <float>B992 / 2.0;
const decimal D992 = 1.5d * 3;
const string S992 = "prefix" + "x";
const boolean FLAG992 = B992 > 10;
const int[] LIST992 = [A992, B992, C992];
const map<int> MAP992 = {a: A992, b: B992};
const map<map<int>> NESTED992 = {x: MAP992, y: {c: C992}};
const int PICK992 = FLAG992 ? A992 : B992;
const int NEG992 = -A992;
const int? MAYBE992 = ();
const int DEF992 = MAYBE992 ?: 0;
const string TEMPLATE992 = string `${A992}-${S992}`;
const int SHIFTED992 = A992 << 2;
const int BITS992 = SHIFTED992 | (B992 & 7) ^ 1;

function run992() returns int {
    string s = string `${F992}${D992}${S992}${LIST992.length()}${MAP992.length()}${TEMPLATE992}${NESTED992.length()}`;
    return s.length() + PICK992 + NEG992 + DEF992 + BITS992;
}

const int A993 = 3;
const int B993 = A993 * 7 + 2;
const int C993 = (B993 - A993) % 5;
const float F993 = <float>B993 / 2.0;
const decimal D993 = 1.5d * 3;
const string S993 = "prefix" + "x";
const boolean FLAG993 = B993 > 10;
const int[] LIST993 = [A993, B993, C993];
const map<int> MAP993 = {a: A993, b: B993};
const map<map<int>> NESTED993 = {x: MAP993, y: {c: C993}};
const int PICK993 = FLAG993 ? A993 : B993;
const int NEG993 = -A993;
const int? MAYBE993 = ();
const int DEF993 = MAYBE993 ?: 0;
const string TEMPLATE993 = string `${A993}-${S993}`;
const int SHIFTED993 = A993 << 2;
const int BITS993 = SHIFTED993 | (B993 & 7) ^ 1;

function run993() returns int {
    string s = string `${F993}${D993}${S993}${LIST993.length()}${MAP993.length()}${TEMPLATE993}${NESTED993.length()}`;
    return s.length() + PICK993 + NEG993 + DEF993 + BITS993;
}

const int A994 = 3;
const int B994 = A994 * 7 + 2;
const int C994 = (B994 - A994) % 5;
const float F994 = <float>B994 / 2.0;
const decimal D994 = 1.5d * 3;
const string S994 = "prefix" + "x";
const boolean FLAG994 = B994 > 10;
const int[] LIST994 = [A994, B994, C994];
const map<int> MAP994 = {a: A994, b: B994};
const map<map<int>> NESTED994 = {x: MAP994, y: {c: C994}};
const int PICK994 = FLAG994 ? A994 : B994;
const int NEG994 = -A994;
const int? MAYBE994 = ();
const int DEF994 = MAYBE994 ?: 0;
const string TEMPLATE994 = string `${A994}-${S994}`;
const int SHIFTED994 = A994 << 2;
const int BITS994 = SHIFTED994 | (B994 & 7) ^ 1;

function run994() returns int {
    string s = string `${F994}${D994}${S994}${LIST994.length()}${MAP994.length()}${TEMPLATE994}${NESTED994.length()}`;
    return s.length() + PICK994 + NEG994 + DEF994 + BITS994;
}

const int A995 = 3;
const int B995 = A995 * 7 + 2;
const int C995 = (B995 - A995) % 5;
const float F995 = <float>B995 / 2.0;
const decimal D995 = 1.5d * 3;
const string S995 = "prefix" + "x";
const boolean FLAG995 = B995 > 10;
const int[] LIST995 = [A995, B995, C995];
const map<int> MAP995 = {a: A995, b: B995};
const map<map<int>> NESTED995 = {x: MAP995, y: {c: C995}};
const int PICK995 = FLAG995 ? A995 : B995;
const int NEG995 = -A995;
const int? MAYBE995 = ();
const int DEF995 = MAYBE995 ?: 0;
const string TEMPLATE995 = string `${A995}-${S995}`;
const int SHIFTED995 = A995 << 2;
const int BITS995 = SHIFTED995 | (B995 & 7) ^ 1;

function run995() returns int {
    string s = string `${F995}${D995}${S995}${LIST995.length()}${MAP995.length()}${TEMPLATE995}${NESTED995.length()}`;
    return s.length() + PICK995 + NEG995 + DEF995 + BITS995;
}

const int A996 = 3;
const int B996 = A996 * 7 + 2;
const int C996 = (B996 - A996) % 5;
const float F996 = <float>B996 / 2.0;
const decimal D996 = 1.5d * 3;
const string S996 = "prefix" + "x";
const boolean FLAG996 = B996 > 10;
const int[] LIST996 = [A996, B996, C996];
const map<int> MAP996 = {a: A996, b: B996};
const map<map<int>> NESTED996 = {x: MAP996, y: {c: C996}};
const int PICK996 = FLAG996 ? A996 : B996;
const int NEG996 = -A996;
const int? MAYBE996 = ();
const int DEF996 = MAYBE996 ?: 0;
const string TEMPLATE996 = string `${A996}-${S996}`;
const int SHIFTED996 = A996 << 2;
const int BITS996 = SHIFTED996 | (B996 & 7) ^ 1;

function run996() returns int {
    string s = string `${F996}${D996}${S996}${LIST996.length()}${MAP996.length()}${TEMPLATE996}${NESTED996.length()}`;
    return s.length() + PICK996 + NEG996 + DEF996 + BITS996;
}

const int A997 = 3;
const int B997 = A997 * 7 + 2;
const int C997 = (B997 - A997) % 5;
const float F997 = <float>B997 / 2.0;
const decimal D997 = 1.5d * 3;
const string S997 = "prefix" + "x";
const boolean FLAG997 = B997 > 10;
const int[] LIST997 = [A997, B997, C997];
const map<int> MAP997 = {a: A997, b: B997};
const map<map<int>> NESTED997 = {x: MAP997, y: {c: C997}};
const int PICK997 = FLAG997 ? A997 : B997;
const int NEG997 = -A997;
const int? MAYBE997 = ();
const int DEF997 = MAYBE997 ?: 0;
const string TEMPLATE997 = string `${A997}-${S997}`;
const int SHIFTED997 = A997 << 2;
const int BITS997 = SHIFTED997 | (B997 & 7) ^ 1;

function run997() returns int {
    string s = string `${F997}${D997}${S997}${LIST997.length()}${MAP997.length()}${TEMPLATE997}${NESTED997.length()}`;
    return s.length() + PICK997 + NEG997 + DEF997 + BITS997;
}

const int A998 = 3;
const int B998 = A998 * 7 + 2;
const int C998 = (B998 - A998) % 5;
const float F998 = <float>B998 / 2.0;
const decimal D998 = 1.5d * 3;
const string S998 = "prefix" + "x";
const boolean FLAG998 = B998 > 10;
const int[] LIST998 = [A998, B998, C998];
const map<int> MAP998 = {a: A998, b: B998};
const map<map<int>> NESTED998 = {x: MAP998, y: {c: C998}};
const int PICK998 = FLAG998 ? A998 : B998;
const int NEG998 = -A998;
const int? MAYBE998 = ();
const int DEF998 = MAYBE998 ?: 0;
const string TEMPLATE998 = string `${A998}-${S998}`;
const int SHIFTED998 = A998 << 2;
const int BITS998 = SHIFTED998 | (B998 & 7) ^ 1;

function run998() returns int {
    string s = string `${F998}${D998}${S998}${LIST998.length()}${MAP998.length()}${TEMPLATE998}${NESTED998.length()}`;
    return s.length() + PICK998 + NEG998 + DEF998 + BITS998;
}

const int A999 = 3;
const int B999 = A999 * 7 + 2;
const int C999 = (B999 - A999) % 5;
const float F999 = <float>B999 / 2.0;
const decimal D999 = 1.5d * 3;
const string S999 = "prefix" + "x";
const boolean FLAG999 = B999 > 10;
const int[] LIST999 = [A999, B999, C999];
const map<int> MAP999 = {a: A999, b: B999};
const map<map<int>> NESTED999 = {x: MAP999, y: {c: C999}};
const int PICK999 = FLAG999 ? A999 : B999;
const int NEG999 = -A999;
const int? MAYBE999 = ();
const int DEF999 = MAYBE999 ?: 0;
const string TEMPLATE999 = string `${A999}-${S999}`;
const int SHIFTED999 = A999 << 2;
const int BITS999 = SHIFTED999 | (B999 & 7) ^ 1;

function run999() returns int {
    string s = string `${F999}${D999}${S999}${LIST999.length()}${MAP999.length()}${TEMPLATE999}${NESTED999.length()}`;
    return s.length() + PICK999 + NEG999 + DEF999 + BITS999;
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

function chunk8() returns int {
    int total = 0;
    total += run800();
    total += run801();
    total += run802();
    total += run803();
    total += run804();
    total += run805();
    total += run806();
    total += run807();
    total += run808();
    total += run809();
    total += run810();
    total += run811();
    total += run812();
    total += run813();
    total += run814();
    total += run815();
    total += run816();
    total += run817();
    total += run818();
    total += run819();
    total += run820();
    total += run821();
    total += run822();
    total += run823();
    total += run824();
    total += run825();
    total += run826();
    total += run827();
    total += run828();
    total += run829();
    total += run830();
    total += run831();
    total += run832();
    total += run833();
    total += run834();
    total += run835();
    total += run836();
    total += run837();
    total += run838();
    total += run839();
    total += run840();
    total += run841();
    total += run842();
    total += run843();
    total += run844();
    total += run845();
    total += run846();
    total += run847();
    total += run848();
    total += run849();
    total += run850();
    total += run851();
    total += run852();
    total += run853();
    total += run854();
    total += run855();
    total += run856();
    total += run857();
    total += run858();
    total += run859();
    total += run860();
    total += run861();
    total += run862();
    total += run863();
    total += run864();
    total += run865();
    total += run866();
    total += run867();
    total += run868();
    total += run869();
    total += run870();
    total += run871();
    total += run872();
    total += run873();
    total += run874();
    total += run875();
    total += run876();
    total += run877();
    total += run878();
    total += run879();
    total += run880();
    total += run881();
    total += run882();
    total += run883();
    total += run884();
    total += run885();
    total += run886();
    total += run887();
    total += run888();
    total += run889();
    total += run890();
    total += run891();
    total += run892();
    total += run893();
    total += run894();
    total += run895();
    total += run896();
    total += run897();
    total += run898();
    total += run899();
    return total;
}

function chunk9() returns int {
    int total = 0;
    total += run900();
    total += run901();
    total += run902();
    total += run903();
    total += run904();
    total += run905();
    total += run906();
    total += run907();
    total += run908();
    total += run909();
    total += run910();
    total += run911();
    total += run912();
    total += run913();
    total += run914();
    total += run915();
    total += run916();
    total += run917();
    total += run918();
    total += run919();
    total += run920();
    total += run921();
    total += run922();
    total += run923();
    total += run924();
    total += run925();
    total += run926();
    total += run927();
    total += run928();
    total += run929();
    total += run930();
    total += run931();
    total += run932();
    total += run933();
    total += run934();
    total += run935();
    total += run936();
    total += run937();
    total += run938();
    total += run939();
    total += run940();
    total += run941();
    total += run942();
    total += run943();
    total += run944();
    total += run945();
    total += run946();
    total += run947();
    total += run948();
    total += run949();
    total += run950();
    total += run951();
    total += run952();
    total += run953();
    total += run954();
    total += run955();
    total += run956();
    total += run957();
    total += run958();
    total += run959();
    total += run960();
    total += run961();
    total += run962();
    total += run963();
    total += run964();
    total += run965();
    total += run966();
    total += run967();
    total += run968();
    total += run969();
    total += run970();
    total += run971();
    total += run972();
    total += run973();
    total += run974();
    total += run975();
    total += run976();
    total += run977();
    total += run978();
    total += run979();
    total += run980();
    total += run981();
    total += run982();
    total += run983();
    total += run984();
    total += run985();
    total += run986();
    total += run987();
    total += run988();
    total += run989();
    total += run990();
    total += run991();
    total += run992();
    total += run993();
    total += run994();
    total += run995();
    total += run996();
    total += run997();
    total += run998();
    total += run999();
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
    total += chunk8();
    total += chunk9();
    io:println(total);
}
