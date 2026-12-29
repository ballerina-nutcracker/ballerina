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


function missingOperand0(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon0(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis0(int x) returns int {
    return missingOperand0(x; // @error
}

function missingType0(x) returns int { // @error
    return 0;
}

function run0() returns int => missingOperand0(1);

function missingOperand1(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon1(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis1(int x) returns int {
    return missingOperand1(x; // @error
}

function missingType1(x) returns int { // @error
    return 0;
}

function run1() returns int => missingOperand1(1);

function missingOperand2(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon2(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis2(int x) returns int {
    return missingOperand2(x; // @error
}

function missingType2(x) returns int { // @error
    return 0;
}

function run2() returns int => missingOperand2(1);

function missingOperand3(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon3(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis3(int x) returns int {
    return missingOperand3(x; // @error
}

function missingType3(x) returns int { // @error
    return 0;
}

function run3() returns int => missingOperand3(1);

function missingOperand4(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon4(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis4(int x) returns int {
    return missingOperand4(x; // @error
}

function missingType4(x) returns int { // @error
    return 0;
}

function run4() returns int => missingOperand4(1);

function missingOperand5(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon5(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis5(int x) returns int {
    return missingOperand5(x; // @error
}

function missingType5(x) returns int { // @error
    return 0;
}

function run5() returns int => missingOperand5(1);

function missingOperand6(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon6(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis6(int x) returns int {
    return missingOperand6(x; // @error
}

function missingType6(x) returns int { // @error
    return 0;
}

function run6() returns int => missingOperand6(1);

function missingOperand7(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon7(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis7(int x) returns int {
    return missingOperand7(x; // @error
}

function missingType7(x) returns int { // @error
    return 0;
}

function run7() returns int => missingOperand7(1);

function missingOperand8(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon8(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis8(int x) returns int {
    return missingOperand8(x; // @error
}

function missingType8(x) returns int { // @error
    return 0;
}

function run8() returns int => missingOperand8(1);

function missingOperand9(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon9(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis9(int x) returns int {
    return missingOperand9(x; // @error
}

function missingType9(x) returns int { // @error
    return 0;
}

function run9() returns int => missingOperand9(1);

function missingOperand10(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon10(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis10(int x) returns int {
    return missingOperand10(x; // @error
}

function missingType10(x) returns int { // @error
    return 0;
}

function run10() returns int => missingOperand10(1);

function missingOperand11(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon11(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis11(int x) returns int {
    return missingOperand11(x; // @error
}

function missingType11(x) returns int { // @error
    return 0;
}

function run11() returns int => missingOperand11(1);

function missingOperand12(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon12(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis12(int x) returns int {
    return missingOperand12(x; // @error
}

function missingType12(x) returns int { // @error
    return 0;
}

function run12() returns int => missingOperand12(1);

function missingOperand13(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon13(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis13(int x) returns int {
    return missingOperand13(x; // @error
}

function missingType13(x) returns int { // @error
    return 0;
}

function run13() returns int => missingOperand13(1);

function missingOperand14(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon14(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis14(int x) returns int {
    return missingOperand14(x; // @error
}

function missingType14(x) returns int { // @error
    return 0;
}

function run14() returns int => missingOperand14(1);

function missingOperand15(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon15(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis15(int x) returns int {
    return missingOperand15(x; // @error
}

function missingType15(x) returns int { // @error
    return 0;
}

function run15() returns int => missingOperand15(1);

function missingOperand16(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon16(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis16(int x) returns int {
    return missingOperand16(x; // @error
}

function missingType16(x) returns int { // @error
    return 0;
}

function run16() returns int => missingOperand16(1);

function missingOperand17(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon17(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis17(int x) returns int {
    return missingOperand17(x; // @error
}

function missingType17(x) returns int { // @error
    return 0;
}

function run17() returns int => missingOperand17(1);

function missingOperand18(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon18(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis18(int x) returns int {
    return missingOperand18(x; // @error
}

function missingType18(x) returns int { // @error
    return 0;
}

function run18() returns int => missingOperand18(1);

function missingOperand19(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingSemicolon19(int x) returns int {
    int y = x + 1
    return y; // @error
}

function missingParenthesis19(int x) returns int {
    return missingOperand19(x; // @error
}

function missingType19(x) returns int { // @error
    return 0;
}

function run19() returns int => missingOperand19(1);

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
    return total;
}

public function main() {
    int total = 0;
    total += chunk0();
    io:println(total);
}
