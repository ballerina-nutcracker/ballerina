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

function missingOperand20(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis20(int x) returns int {
    return missingOperand20(x; // @error
}

function missingType20(x) returns int { // @error
    return 0;
}

function run20() returns int => missingOperand20(1);

function missingOperand21(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis21(int x) returns int {
    return missingOperand21(x; // @error
}

function missingType21(x) returns int { // @error
    return 0;
}

function run21() returns int => missingOperand21(1);

function missingOperand22(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis22(int x) returns int {
    return missingOperand22(x; // @error
}

function missingType22(x) returns int { // @error
    return 0;
}

function run22() returns int => missingOperand22(1);

function missingOperand23(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis23(int x) returns int {
    return missingOperand23(x; // @error
}

function missingType23(x) returns int { // @error
    return 0;
}

function run23() returns int => missingOperand23(1);

function missingOperand24(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis24(int x) returns int {
    return missingOperand24(x; // @error
}

function missingType24(x) returns int { // @error
    return 0;
}

function run24() returns int => missingOperand24(1);

function missingOperand25(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis25(int x) returns int {
    return missingOperand25(x; // @error
}

function missingType25(x) returns int { // @error
    return 0;
}

function run25() returns int => missingOperand25(1);

function missingOperand26(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis26(int x) returns int {
    return missingOperand26(x; // @error
}

function missingType26(x) returns int { // @error
    return 0;
}

function run26() returns int => missingOperand26(1);

function missingOperand27(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis27(int x) returns int {
    return missingOperand27(x; // @error
}

function missingType27(x) returns int { // @error
    return 0;
}

function run27() returns int => missingOperand27(1);

function missingOperand28(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis28(int x) returns int {
    return missingOperand28(x; // @error
}

function missingType28(x) returns int { // @error
    return 0;
}

function run28() returns int => missingOperand28(1);

function missingOperand29(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis29(int x) returns int {
    return missingOperand29(x; // @error
}

function missingType29(x) returns int { // @error
    return 0;
}

function run29() returns int => missingOperand29(1);

function missingOperand30(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis30(int x) returns int {
    return missingOperand30(x; // @error
}

function missingType30(x) returns int { // @error
    return 0;
}

function run30() returns int => missingOperand30(1);

function missingOperand31(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis31(int x) returns int {
    return missingOperand31(x; // @error
}

function missingType31(x) returns int { // @error
    return 0;
}

function run31() returns int => missingOperand31(1);

function missingOperand32(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis32(int x) returns int {
    return missingOperand32(x; // @error
}

function missingType32(x) returns int { // @error
    return 0;
}

function run32() returns int => missingOperand32(1);

function missingOperand33(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis33(int x) returns int {
    return missingOperand33(x; // @error
}

function missingType33(x) returns int { // @error
    return 0;
}

function run33() returns int => missingOperand33(1);

function missingOperand34(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis34(int x) returns int {
    return missingOperand34(x; // @error
}

function missingType34(x) returns int { // @error
    return 0;
}

function run34() returns int => missingOperand34(1);

function missingOperand35(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis35(int x) returns int {
    return missingOperand35(x; // @error
}

function missingType35(x) returns int { // @error
    return 0;
}

function run35() returns int => missingOperand35(1);

function missingOperand36(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis36(int x) returns int {
    return missingOperand36(x; // @error
}

function missingType36(x) returns int { // @error
    return 0;
}

function run36() returns int => missingOperand36(1);

function missingOperand37(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis37(int x) returns int {
    return missingOperand37(x; // @error
}

function missingType37(x) returns int { // @error
    return 0;
}

function run37() returns int => missingOperand37(1);

function missingOperand38(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis38(int x) returns int {
    return missingOperand38(x; // @error
}

function missingType38(x) returns int { // @error
    return 0;
}

function run38() returns int => missingOperand38(1);

function missingOperand39(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis39(int x) returns int {
    return missingOperand39(x; // @error
}

function missingType39(x) returns int { // @error
    return 0;
}

function run39() returns int => missingOperand39(1);

function missingOperand40(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis40(int x) returns int {
    return missingOperand40(x; // @error
}

function missingType40(x) returns int { // @error
    return 0;
}

function run40() returns int => missingOperand40(1);

function missingOperand41(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis41(int x) returns int {
    return missingOperand41(x; // @error
}

function missingType41(x) returns int { // @error
    return 0;
}

function run41() returns int => missingOperand41(1);

function missingOperand42(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis42(int x) returns int {
    return missingOperand42(x; // @error
}

function missingType42(x) returns int { // @error
    return 0;
}

function run42() returns int => missingOperand42(1);

function missingOperand43(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis43(int x) returns int {
    return missingOperand43(x; // @error
}

function missingType43(x) returns int { // @error
    return 0;
}

function run43() returns int => missingOperand43(1);

function missingOperand44(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis44(int x) returns int {
    return missingOperand44(x; // @error
}

function missingType44(x) returns int { // @error
    return 0;
}

function run44() returns int => missingOperand44(1);

function missingOperand45(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis45(int x) returns int {
    return missingOperand45(x; // @error
}

function missingType45(x) returns int { // @error
    return 0;
}

function run45() returns int => missingOperand45(1);

function missingOperand46(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis46(int x) returns int {
    return missingOperand46(x; // @error
}

function missingType46(x) returns int { // @error
    return 0;
}

function run46() returns int => missingOperand46(1);

function missingOperand47(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis47(int x) returns int {
    return missingOperand47(x; // @error
}

function missingType47(x) returns int { // @error
    return 0;
}

function run47() returns int => missingOperand47(1);

function missingOperand48(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis48(int x) returns int {
    return missingOperand48(x; // @error
}

function missingType48(x) returns int { // @error
    return 0;
}

function run48() returns int => missingOperand48(1);

function missingOperand49(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis49(int x) returns int {
    return missingOperand49(x; // @error
}

function missingType49(x) returns int { // @error
    return 0;
}

function run49() returns int => missingOperand49(1);

function missingOperand50(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis50(int x) returns int {
    return missingOperand50(x; // @error
}

function missingType50(x) returns int { // @error
    return 0;
}

function run50() returns int => missingOperand50(1);

function missingOperand51(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis51(int x) returns int {
    return missingOperand51(x; // @error
}

function missingType51(x) returns int { // @error
    return 0;
}

function run51() returns int => missingOperand51(1);

function missingOperand52(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis52(int x) returns int {
    return missingOperand52(x; // @error
}

function missingType52(x) returns int { // @error
    return 0;
}

function run52() returns int => missingOperand52(1);

function missingOperand53(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis53(int x) returns int {
    return missingOperand53(x; // @error
}

function missingType53(x) returns int { // @error
    return 0;
}

function run53() returns int => missingOperand53(1);

function missingOperand54(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis54(int x) returns int {
    return missingOperand54(x; // @error
}

function missingType54(x) returns int { // @error
    return 0;
}

function run54() returns int => missingOperand54(1);

function missingOperand55(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis55(int x) returns int {
    return missingOperand55(x; // @error
}

function missingType55(x) returns int { // @error
    return 0;
}

function run55() returns int => missingOperand55(1);

function missingOperand56(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis56(int x) returns int {
    return missingOperand56(x; // @error
}

function missingType56(x) returns int { // @error
    return 0;
}

function run56() returns int => missingOperand56(1);

function missingOperand57(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis57(int x) returns int {
    return missingOperand57(x; // @error
}

function missingType57(x) returns int { // @error
    return 0;
}

function run57() returns int => missingOperand57(1);

function missingOperand58(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis58(int x) returns int {
    return missingOperand58(x; // @error
}

function missingType58(x) returns int { // @error
    return 0;
}

function run58() returns int => missingOperand58(1);

function missingOperand59(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis59(int x) returns int {
    return missingOperand59(x; // @error
}

function missingType59(x) returns int { // @error
    return 0;
}

function run59() returns int => missingOperand59(1);

function missingOperand60(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis60(int x) returns int {
    return missingOperand60(x; // @error
}

function missingType60(x) returns int { // @error
    return 0;
}

function run60() returns int => missingOperand60(1);

function missingOperand61(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis61(int x) returns int {
    return missingOperand61(x; // @error
}

function missingType61(x) returns int { // @error
    return 0;
}

function run61() returns int => missingOperand61(1);

function missingOperand62(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis62(int x) returns int {
    return missingOperand62(x; // @error
}

function missingType62(x) returns int { // @error
    return 0;
}

function run62() returns int => missingOperand62(1);

function missingOperand63(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis63(int x) returns int {
    return missingOperand63(x; // @error
}

function missingType63(x) returns int { // @error
    return 0;
}

function run63() returns int => missingOperand63(1);

function missingOperand64(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis64(int x) returns int {
    return missingOperand64(x; // @error
}

function missingType64(x) returns int { // @error
    return 0;
}

function run64() returns int => missingOperand64(1);

function missingOperand65(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis65(int x) returns int {
    return missingOperand65(x; // @error
}

function missingType65(x) returns int { // @error
    return 0;
}

function run65() returns int => missingOperand65(1);

function missingOperand66(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis66(int x) returns int {
    return missingOperand66(x; // @error
}

function missingType66(x) returns int { // @error
    return 0;
}

function run66() returns int => missingOperand66(1);

function missingOperand67(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis67(int x) returns int {
    return missingOperand67(x; // @error
}

function missingType67(x) returns int { // @error
    return 0;
}

function run67() returns int => missingOperand67(1);

function missingOperand68(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis68(int x) returns int {
    return missingOperand68(x; // @error
}

function missingType68(x) returns int { // @error
    return 0;
}

function run68() returns int => missingOperand68(1);

function missingOperand69(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis69(int x) returns int {
    return missingOperand69(x; // @error
}

function missingType69(x) returns int { // @error
    return 0;
}

function run69() returns int => missingOperand69(1);

function missingOperand70(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis70(int x) returns int {
    return missingOperand70(x; // @error
}

function missingType70(x) returns int { // @error
    return 0;
}

function run70() returns int => missingOperand70(1);

function missingOperand71(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis71(int x) returns int {
    return missingOperand71(x; // @error
}

function missingType71(x) returns int { // @error
    return 0;
}

function run71() returns int => missingOperand71(1);

function missingOperand72(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis72(int x) returns int {
    return missingOperand72(x; // @error
}

function missingType72(x) returns int { // @error
    return 0;
}

function run72() returns int => missingOperand72(1);

function missingOperand73(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis73(int x) returns int {
    return missingOperand73(x; // @error
}

function missingType73(x) returns int { // @error
    return 0;
}

function run73() returns int => missingOperand73(1);

function missingOperand74(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis74(int x) returns int {
    return missingOperand74(x; // @error
}

function missingType74(x) returns int { // @error
    return 0;
}

function run74() returns int => missingOperand74(1);

function missingOperand75(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis75(int x) returns int {
    return missingOperand75(x; // @error
}

function missingType75(x) returns int { // @error
    return 0;
}

function run75() returns int => missingOperand75(1);

function missingOperand76(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis76(int x) returns int {
    return missingOperand76(x; // @error
}

function missingType76(x) returns int { // @error
    return 0;
}

function run76() returns int => missingOperand76(1);

function missingOperand77(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis77(int x) returns int {
    return missingOperand77(x; // @error
}

function missingType77(x) returns int { // @error
    return 0;
}

function run77() returns int => missingOperand77(1);

function missingOperand78(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis78(int x) returns int {
    return missingOperand78(x; // @error
}

function missingType78(x) returns int { // @error
    return 0;
}

function run78() returns int => missingOperand78(1);

function missingOperand79(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis79(int x) returns int {
    return missingOperand79(x; // @error
}

function missingType79(x) returns int { // @error
    return 0;
}

function run79() returns int => missingOperand79(1);

function missingOperand80(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis80(int x) returns int {
    return missingOperand80(x; // @error
}

function missingType80(x) returns int { // @error
    return 0;
}

function run80() returns int => missingOperand80(1);

function missingOperand81(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis81(int x) returns int {
    return missingOperand81(x; // @error
}

function missingType81(x) returns int { // @error
    return 0;
}

function run81() returns int => missingOperand81(1);

function missingOperand82(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis82(int x) returns int {
    return missingOperand82(x; // @error
}

function missingType82(x) returns int { // @error
    return 0;
}

function run82() returns int => missingOperand82(1);

function missingOperand83(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis83(int x) returns int {
    return missingOperand83(x; // @error
}

function missingType83(x) returns int { // @error
    return 0;
}

function run83() returns int => missingOperand83(1);

function missingOperand84(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis84(int x) returns int {
    return missingOperand84(x; // @error
}

function missingType84(x) returns int { // @error
    return 0;
}

function run84() returns int => missingOperand84(1);

function missingOperand85(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis85(int x) returns int {
    return missingOperand85(x; // @error
}

function missingType85(x) returns int { // @error
    return 0;
}

function run85() returns int => missingOperand85(1);

function missingOperand86(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis86(int x) returns int {
    return missingOperand86(x; // @error
}

function missingType86(x) returns int { // @error
    return 0;
}

function run86() returns int => missingOperand86(1);

function missingOperand87(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis87(int x) returns int {
    return missingOperand87(x; // @error
}

function missingType87(x) returns int { // @error
    return 0;
}

function run87() returns int => missingOperand87(1);

function missingOperand88(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis88(int x) returns int {
    return missingOperand88(x; // @error
}

function missingType88(x) returns int { // @error
    return 0;
}

function run88() returns int => missingOperand88(1);

function missingOperand89(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis89(int x) returns int {
    return missingOperand89(x; // @error
}

function missingType89(x) returns int { // @error
    return 0;
}

function run89() returns int => missingOperand89(1);

function missingOperand90(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis90(int x) returns int {
    return missingOperand90(x; // @error
}

function missingType90(x) returns int { // @error
    return 0;
}

function run90() returns int => missingOperand90(1);

function missingOperand91(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis91(int x) returns int {
    return missingOperand91(x; // @error
}

function missingType91(x) returns int { // @error
    return 0;
}

function run91() returns int => missingOperand91(1);

function missingOperand92(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis92(int x) returns int {
    return missingOperand92(x; // @error
}

function missingType92(x) returns int { // @error
    return 0;
}

function run92() returns int => missingOperand92(1);

function missingOperand93(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis93(int x) returns int {
    return missingOperand93(x; // @error
}

function missingType93(x) returns int { // @error
    return 0;
}

function run93() returns int => missingOperand93(1);

function missingOperand94(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis94(int x) returns int {
    return missingOperand94(x; // @error
}

function missingType94(x) returns int { // @error
    return 0;
}

function run94() returns int => missingOperand94(1);

function missingOperand95(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis95(int x) returns int {
    return missingOperand95(x; // @error
}

function missingType95(x) returns int { // @error
    return 0;
}

function run95() returns int => missingOperand95(1);

function missingOperand96(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis96(int x) returns int {
    return missingOperand96(x; // @error
}

function missingType96(x) returns int { // @error
    return 0;
}

function run96() returns int => missingOperand96(1);

function missingOperand97(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis97(int x) returns int {
    return missingOperand97(x; // @error
}

function missingType97(x) returns int { // @error
    return 0;
}

function run97() returns int => missingOperand97(1);

function missingOperand98(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis98(int x) returns int {
    return missingOperand98(x; // @error
}

function missingType98(x) returns int { // @error
    return 0;
}

function run98() returns int => missingOperand98(1);

function missingOperand99(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis99(int x) returns int {
    return missingOperand99(x; // @error
}

function missingType99(x) returns int { // @error
    return 0;
}

function run99() returns int => missingOperand99(1);

function missingOperand100(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis100(int x) returns int {
    return missingOperand100(x; // @error
}

function missingType100(x) returns int { // @error
    return 0;
}

function run100() returns int => missingOperand100(1);

function missingOperand101(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis101(int x) returns int {
    return missingOperand101(x; // @error
}

function missingType101(x) returns int { // @error
    return 0;
}

function run101() returns int => missingOperand101(1);

function missingOperand102(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis102(int x) returns int {
    return missingOperand102(x; // @error
}

function missingType102(x) returns int { // @error
    return 0;
}

function run102() returns int => missingOperand102(1);

function missingOperand103(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis103(int x) returns int {
    return missingOperand103(x; // @error
}

function missingType103(x) returns int { // @error
    return 0;
}

function run103() returns int => missingOperand103(1);

function missingOperand104(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis104(int x) returns int {
    return missingOperand104(x; // @error
}

function missingType104(x) returns int { // @error
    return 0;
}

function run104() returns int => missingOperand104(1);

function missingOperand105(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis105(int x) returns int {
    return missingOperand105(x; // @error
}

function missingType105(x) returns int { // @error
    return 0;
}

function run105() returns int => missingOperand105(1);

function missingOperand106(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis106(int x) returns int {
    return missingOperand106(x; // @error
}

function missingType106(x) returns int { // @error
    return 0;
}

function run106() returns int => missingOperand106(1);

function missingOperand107(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis107(int x) returns int {
    return missingOperand107(x; // @error
}

function missingType107(x) returns int { // @error
    return 0;
}

function run107() returns int => missingOperand107(1);

function missingOperand108(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis108(int x) returns int {
    return missingOperand108(x; // @error
}

function missingType108(x) returns int { // @error
    return 0;
}

function run108() returns int => missingOperand108(1);

function missingOperand109(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis109(int x) returns int {
    return missingOperand109(x; // @error
}

function missingType109(x) returns int { // @error
    return 0;
}

function run109() returns int => missingOperand109(1);

function missingOperand110(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis110(int x) returns int {
    return missingOperand110(x; // @error
}

function missingType110(x) returns int { // @error
    return 0;
}

function run110() returns int => missingOperand110(1);

function missingOperand111(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis111(int x) returns int {
    return missingOperand111(x; // @error
}

function missingType111(x) returns int { // @error
    return 0;
}

function run111() returns int => missingOperand111(1);

function missingOperand112(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis112(int x) returns int {
    return missingOperand112(x; // @error
}

function missingType112(x) returns int { // @error
    return 0;
}

function run112() returns int => missingOperand112(1);

function missingOperand113(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis113(int x) returns int {
    return missingOperand113(x; // @error
}

function missingType113(x) returns int { // @error
    return 0;
}

function run113() returns int => missingOperand113(1);

function missingOperand114(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis114(int x) returns int {
    return missingOperand114(x; // @error
}

function missingType114(x) returns int { // @error
    return 0;
}

function run114() returns int => missingOperand114(1);

function missingOperand115(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis115(int x) returns int {
    return missingOperand115(x; // @error
}

function missingType115(x) returns int { // @error
    return 0;
}

function run115() returns int => missingOperand115(1);

function missingOperand116(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis116(int x) returns int {
    return missingOperand116(x; // @error
}

function missingType116(x) returns int { // @error
    return 0;
}

function run116() returns int => missingOperand116(1);

function missingOperand117(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis117(int x) returns int {
    return missingOperand117(x; // @error
}

function missingType117(x) returns int { // @error
    return 0;
}

function run117() returns int => missingOperand117(1);

function missingOperand118(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis118(int x) returns int {
    return missingOperand118(x; // @error
}

function missingType118(x) returns int { // @error
    return 0;
}

function run118() returns int => missingOperand118(1);

function missingOperand119(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis119(int x) returns int {
    return missingOperand119(x; // @error
}

function missingType119(x) returns int { // @error
    return 0;
}

function run119() returns int => missingOperand119(1);

function missingOperand120(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis120(int x) returns int {
    return missingOperand120(x; // @error
}

function missingType120(x) returns int { // @error
    return 0;
}

function run120() returns int => missingOperand120(1);

function missingOperand121(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis121(int x) returns int {
    return missingOperand121(x; // @error
}

function missingType121(x) returns int { // @error
    return 0;
}

function run121() returns int => missingOperand121(1);

function missingOperand122(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis122(int x) returns int {
    return missingOperand122(x; // @error
}

function missingType122(x) returns int { // @error
    return 0;
}

function run122() returns int => missingOperand122(1);

function missingOperand123(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis123(int x) returns int {
    return missingOperand123(x; // @error
}

function missingType123(x) returns int { // @error
    return 0;
}

function run123() returns int => missingOperand123(1);

function missingOperand124(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis124(int x) returns int {
    return missingOperand124(x; // @error
}

function missingType124(x) returns int { // @error
    return 0;
}

function run124() returns int => missingOperand124(1);

function missingOperand125(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis125(int x) returns int {
    return missingOperand125(x; // @error
}

function missingType125(x) returns int { // @error
    return 0;
}

function run125() returns int => missingOperand125(1);

function missingOperand126(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis126(int x) returns int {
    return missingOperand126(x; // @error
}

function missingType126(x) returns int { // @error
    return 0;
}

function run126() returns int => missingOperand126(1);

function missingOperand127(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis127(int x) returns int {
    return missingOperand127(x; // @error
}

function missingType127(x) returns int { // @error
    return 0;
}

function run127() returns int => missingOperand127(1);

function missingOperand128(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis128(int x) returns int {
    return missingOperand128(x; // @error
}

function missingType128(x) returns int { // @error
    return 0;
}

function run128() returns int => missingOperand128(1);

function missingOperand129(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis129(int x) returns int {
    return missingOperand129(x; // @error
}

function missingType129(x) returns int { // @error
    return 0;
}

function run129() returns int => missingOperand129(1);

function missingOperand130(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis130(int x) returns int {
    return missingOperand130(x; // @error
}

function missingType130(x) returns int { // @error
    return 0;
}

function run130() returns int => missingOperand130(1);

function missingOperand131(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis131(int x) returns int {
    return missingOperand131(x; // @error
}

function missingType131(x) returns int { // @error
    return 0;
}

function run131() returns int => missingOperand131(1);

function missingOperand132(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis132(int x) returns int {
    return missingOperand132(x; // @error
}

function missingType132(x) returns int { // @error
    return 0;
}

function run132() returns int => missingOperand132(1);

function missingOperand133(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis133(int x) returns int {
    return missingOperand133(x; // @error
}

function missingType133(x) returns int { // @error
    return 0;
}

function run133() returns int => missingOperand133(1);

function missingOperand134(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis134(int x) returns int {
    return missingOperand134(x; // @error
}

function missingType134(x) returns int { // @error
    return 0;
}

function run134() returns int => missingOperand134(1);

function missingOperand135(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis135(int x) returns int {
    return missingOperand135(x; // @error
}

function missingType135(x) returns int { // @error
    return 0;
}

function run135() returns int => missingOperand135(1);

function missingOperand136(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis136(int x) returns int {
    return missingOperand136(x; // @error
}

function missingType136(x) returns int { // @error
    return 0;
}

function run136() returns int => missingOperand136(1);

function missingOperand137(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis137(int x) returns int {
    return missingOperand137(x; // @error
}

function missingType137(x) returns int { // @error
    return 0;
}

function run137() returns int => missingOperand137(1);

function missingOperand138(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis138(int x) returns int {
    return missingOperand138(x; // @error
}

function missingType138(x) returns int { // @error
    return 0;
}

function run138() returns int => missingOperand138(1);

function missingOperand139(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis139(int x) returns int {
    return missingOperand139(x; // @error
}

function missingType139(x) returns int { // @error
    return 0;
}

function run139() returns int => missingOperand139(1);

function missingOperand140(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis140(int x) returns int {
    return missingOperand140(x; // @error
}

function missingType140(x) returns int { // @error
    return 0;
}

function run140() returns int => missingOperand140(1);

function missingOperand141(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis141(int x) returns int {
    return missingOperand141(x; // @error
}

function missingType141(x) returns int { // @error
    return 0;
}

function run141() returns int => missingOperand141(1);

function missingOperand142(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis142(int x) returns int {
    return missingOperand142(x; // @error
}

function missingType142(x) returns int { // @error
    return 0;
}

function run142() returns int => missingOperand142(1);

function missingOperand143(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis143(int x) returns int {
    return missingOperand143(x; // @error
}

function missingType143(x) returns int { // @error
    return 0;
}

function run143() returns int => missingOperand143(1);

function missingOperand144(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis144(int x) returns int {
    return missingOperand144(x; // @error
}

function missingType144(x) returns int { // @error
    return 0;
}

function run144() returns int => missingOperand144(1);

function missingOperand145(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis145(int x) returns int {
    return missingOperand145(x; // @error
}

function missingType145(x) returns int { // @error
    return 0;
}

function run145() returns int => missingOperand145(1);

function missingOperand146(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis146(int x) returns int {
    return missingOperand146(x; // @error
}

function missingType146(x) returns int { // @error
    return 0;
}

function run146() returns int => missingOperand146(1);

function missingOperand147(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis147(int x) returns int {
    return missingOperand147(x; // @error
}

function missingType147(x) returns int { // @error
    return 0;
}

function run147() returns int => missingOperand147(1);

function missingOperand148(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis148(int x) returns int {
    return missingOperand148(x; // @error
}

function missingType148(x) returns int { // @error
    return 0;
}

function run148() returns int => missingOperand148(1);

function missingOperand149(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis149(int x) returns int {
    return missingOperand149(x; // @error
}

function missingType149(x) returns int { // @error
    return 0;
}

function run149() returns int => missingOperand149(1);

function missingOperand150(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis150(int x) returns int {
    return missingOperand150(x; // @error
}

function missingType150(x) returns int { // @error
    return 0;
}

function run150() returns int => missingOperand150(1);

function missingOperand151(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis151(int x) returns int {
    return missingOperand151(x; // @error
}

function missingType151(x) returns int { // @error
    return 0;
}

function run151() returns int => missingOperand151(1);

function missingOperand152(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis152(int x) returns int {
    return missingOperand152(x; // @error
}

function missingType152(x) returns int { // @error
    return 0;
}

function run152() returns int => missingOperand152(1);

function missingOperand153(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis153(int x) returns int {
    return missingOperand153(x; // @error
}

function missingType153(x) returns int { // @error
    return 0;
}

function run153() returns int => missingOperand153(1);

function missingOperand154(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis154(int x) returns int {
    return missingOperand154(x; // @error
}

function missingType154(x) returns int { // @error
    return 0;
}

function run154() returns int => missingOperand154(1);

function missingOperand155(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis155(int x) returns int {
    return missingOperand155(x; // @error
}

function missingType155(x) returns int { // @error
    return 0;
}

function run155() returns int => missingOperand155(1);

function missingOperand156(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis156(int x) returns int {
    return missingOperand156(x; // @error
}

function missingType156(x) returns int { // @error
    return 0;
}

function run156() returns int => missingOperand156(1);

function missingOperand157(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis157(int x) returns int {
    return missingOperand157(x; // @error
}

function missingType157(x) returns int { // @error
    return 0;
}

function run157() returns int => missingOperand157(1);

function missingOperand158(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis158(int x) returns int {
    return missingOperand158(x; // @error
}

function missingType158(x) returns int { // @error
    return 0;
}

function run158() returns int => missingOperand158(1);

function missingOperand159(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis159(int x) returns int {
    return missingOperand159(x; // @error
}

function missingType159(x) returns int { // @error
    return 0;
}

function run159() returns int => missingOperand159(1);

function missingOperand160(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis160(int x) returns int {
    return missingOperand160(x; // @error
}

function missingType160(x) returns int { // @error
    return 0;
}

function run160() returns int => missingOperand160(1);

function missingOperand161(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis161(int x) returns int {
    return missingOperand161(x; // @error
}

function missingType161(x) returns int { // @error
    return 0;
}

function run161() returns int => missingOperand161(1);

function missingOperand162(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis162(int x) returns int {
    return missingOperand162(x; // @error
}

function missingType162(x) returns int { // @error
    return 0;
}

function run162() returns int => missingOperand162(1);

function missingOperand163(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis163(int x) returns int {
    return missingOperand163(x; // @error
}

function missingType163(x) returns int { // @error
    return 0;
}

function run163() returns int => missingOperand163(1);

function missingOperand164(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis164(int x) returns int {
    return missingOperand164(x; // @error
}

function missingType164(x) returns int { // @error
    return 0;
}

function run164() returns int => missingOperand164(1);

function missingOperand165(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis165(int x) returns int {
    return missingOperand165(x; // @error
}

function missingType165(x) returns int { // @error
    return 0;
}

function run165() returns int => missingOperand165(1);

function missingOperand166(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis166(int x) returns int {
    return missingOperand166(x; // @error
}

function missingType166(x) returns int { // @error
    return 0;
}

function run166() returns int => missingOperand166(1);

function missingOperand167(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis167(int x) returns int {
    return missingOperand167(x; // @error
}

function missingType167(x) returns int { // @error
    return 0;
}

function run167() returns int => missingOperand167(1);

function missingOperand168(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis168(int x) returns int {
    return missingOperand168(x; // @error
}

function missingType168(x) returns int { // @error
    return 0;
}

function run168() returns int => missingOperand168(1);

function missingOperand169(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis169(int x) returns int {
    return missingOperand169(x; // @error
}

function missingType169(x) returns int { // @error
    return 0;
}

function run169() returns int => missingOperand169(1);

function missingOperand170(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis170(int x) returns int {
    return missingOperand170(x; // @error
}

function missingType170(x) returns int { // @error
    return 0;
}

function run170() returns int => missingOperand170(1);

function missingOperand171(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis171(int x) returns int {
    return missingOperand171(x; // @error
}

function missingType171(x) returns int { // @error
    return 0;
}

function run171() returns int => missingOperand171(1);

function missingOperand172(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis172(int x) returns int {
    return missingOperand172(x; // @error
}

function missingType172(x) returns int { // @error
    return 0;
}

function run172() returns int => missingOperand172(1);

function missingOperand173(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis173(int x) returns int {
    return missingOperand173(x; // @error
}

function missingType173(x) returns int { // @error
    return 0;
}

function run173() returns int => missingOperand173(1);

function missingOperand174(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis174(int x) returns int {
    return missingOperand174(x; // @error
}

function missingType174(x) returns int { // @error
    return 0;
}

function run174() returns int => missingOperand174(1);

function missingOperand175(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis175(int x) returns int {
    return missingOperand175(x; // @error
}

function missingType175(x) returns int { // @error
    return 0;
}

function run175() returns int => missingOperand175(1);

function missingOperand176(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis176(int x) returns int {
    return missingOperand176(x; // @error
}

function missingType176(x) returns int { // @error
    return 0;
}

function run176() returns int => missingOperand176(1);

function missingOperand177(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis177(int x) returns int {
    return missingOperand177(x; // @error
}

function missingType177(x) returns int { // @error
    return 0;
}

function run177() returns int => missingOperand177(1);

function missingOperand178(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis178(int x) returns int {
    return missingOperand178(x; // @error
}

function missingType178(x) returns int { // @error
    return 0;
}

function run178() returns int => missingOperand178(1);

function missingOperand179(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis179(int x) returns int {
    return missingOperand179(x; // @error
}

function missingType179(x) returns int { // @error
    return 0;
}

function run179() returns int => missingOperand179(1);

function missingOperand180(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis180(int x) returns int {
    return missingOperand180(x; // @error
}

function missingType180(x) returns int { // @error
    return 0;
}

function run180() returns int => missingOperand180(1);

function missingOperand181(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis181(int x) returns int {
    return missingOperand181(x; // @error
}

function missingType181(x) returns int { // @error
    return 0;
}

function run181() returns int => missingOperand181(1);

function missingOperand182(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis182(int x) returns int {
    return missingOperand182(x; // @error
}

function missingType182(x) returns int { // @error
    return 0;
}

function run182() returns int => missingOperand182(1);

function missingOperand183(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis183(int x) returns int {
    return missingOperand183(x; // @error
}

function missingType183(x) returns int { // @error
    return 0;
}

function run183() returns int => missingOperand183(1);

function missingOperand184(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis184(int x) returns int {
    return missingOperand184(x; // @error
}

function missingType184(x) returns int { // @error
    return 0;
}

function run184() returns int => missingOperand184(1);

function missingOperand185(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis185(int x) returns int {
    return missingOperand185(x; // @error
}

function missingType185(x) returns int { // @error
    return 0;
}

function run185() returns int => missingOperand185(1);

function missingOperand186(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis186(int x) returns int {
    return missingOperand186(x; // @error
}

function missingType186(x) returns int { // @error
    return 0;
}

function run186() returns int => missingOperand186(1);

function missingOperand187(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis187(int x) returns int {
    return missingOperand187(x; // @error
}

function missingType187(x) returns int { // @error
    return 0;
}

function run187() returns int => missingOperand187(1);

function missingOperand188(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis188(int x) returns int {
    return missingOperand188(x; // @error
}

function missingType188(x) returns int { // @error
    return 0;
}

function run188() returns int => missingOperand188(1);

function missingOperand189(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis189(int x) returns int {
    return missingOperand189(x; // @error
}

function missingType189(x) returns int { // @error
    return 0;
}

function run189() returns int => missingOperand189(1);

function missingOperand190(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis190(int x) returns int {
    return missingOperand190(x; // @error
}

function missingType190(x) returns int { // @error
    return 0;
}

function run190() returns int => missingOperand190(1);

function missingOperand191(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis191(int x) returns int {
    return missingOperand191(x; // @error
}

function missingType191(x) returns int { // @error
    return 0;
}

function run191() returns int => missingOperand191(1);

function missingOperand192(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis192(int x) returns int {
    return missingOperand192(x; // @error
}

function missingType192(x) returns int { // @error
    return 0;
}

function run192() returns int => missingOperand192(1);

function missingOperand193(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis193(int x) returns int {
    return missingOperand193(x; // @error
}

function missingType193(x) returns int { // @error
    return 0;
}

function run193() returns int => missingOperand193(1);

function missingOperand194(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis194(int x) returns int {
    return missingOperand194(x; // @error
}

function missingType194(x) returns int { // @error
    return 0;
}

function run194() returns int => missingOperand194(1);

function missingOperand195(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis195(int x) returns int {
    return missingOperand195(x; // @error
}

function missingType195(x) returns int { // @error
    return 0;
}

function run195() returns int => missingOperand195(1);

function missingOperand196(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis196(int x) returns int {
    return missingOperand196(x; // @error
}

function missingType196(x) returns int { // @error
    return 0;
}

function run196() returns int => missingOperand196(1);

function missingOperand197(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis197(int x) returns int {
    return missingOperand197(x; // @error
}

function missingType197(x) returns int { // @error
    return 0;
}

function run197() returns int => missingOperand197(1);

function missingOperand198(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis198(int x) returns int {
    return missingOperand198(x; // @error
}

function missingType198(x) returns int { // @error
    return 0;
}

function run198() returns int => missingOperand198(1);

function missingOperand199(int x) returns int {
    int y = x +; // @error
    return y;
}

function missingParenthesis199(int x) returns int {
    return missingOperand199(x; // @error
}

function missingType199(x) returns int { // @error
    return 0;
}

function run199() returns int => missingOperand199(1);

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

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    io:println(total);
}
