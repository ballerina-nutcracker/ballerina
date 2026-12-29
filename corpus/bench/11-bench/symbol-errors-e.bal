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


function undefinedFunction0(int x) returns int {
    return missingFunction0(x); // @error
}

function undefinedVariable0() returns int {
    int y = missing0; // @error
    return y + undefinedFunction0(1);
}

function undefinedType0(Missing0 x) returns int { // @error // @warn
    return undefinedVariable0();
}

function run0() returns int => undefinedVariable0();

function undefinedFunction1(int x) returns int {
    return missingFunction1(x); // @error
}

function undefinedVariable1() returns int {
    int y = missing1; // @error
    return y + undefinedFunction1(1);
}

function undefinedType1(Missing1 x) returns int { // @error // @warn
    return undefinedVariable1();
}

function run1() returns int => undefinedVariable1();

function undefinedFunction2(int x) returns int {
    return missingFunction2(x); // @error
}

function undefinedVariable2() returns int {
    int y = missing2; // @error
    return y + undefinedFunction2(1);
}

function undefinedType2(Missing2 x) returns int { // @error // @warn
    return undefinedVariable2();
}

function run2() returns int => undefinedVariable2();

function undefinedFunction3(int x) returns int {
    return missingFunction3(x); // @error
}

function undefinedVariable3() returns int {
    int y = missing3; // @error
    return y + undefinedFunction3(1);
}

function undefinedType3(Missing3 x) returns int { // @error // @warn
    return undefinedVariable3();
}

function run3() returns int => undefinedVariable3();

function undefinedFunction4(int x) returns int {
    return missingFunction4(x); // @error
}

function undefinedVariable4() returns int {
    int y = missing4; // @error
    return y + undefinedFunction4(1);
}

function undefinedType4(Missing4 x) returns int { // @error // @warn
    return undefinedVariable4();
}

function run4() returns int => undefinedVariable4();

function undefinedFunction5(int x) returns int {
    return missingFunction5(x); // @error
}

function undefinedVariable5() returns int {
    int y = missing5; // @error
    return y + undefinedFunction5(1);
}

function undefinedType5(Missing5 x) returns int { // @error // @warn
    return undefinedVariable5();
}

function run5() returns int => undefinedVariable5();

function undefinedFunction6(int x) returns int {
    return missingFunction6(x); // @error
}

function undefinedVariable6() returns int {
    int y = missing6; // @error
    return y + undefinedFunction6(1);
}

function undefinedType6(Missing6 x) returns int { // @error // @warn
    return undefinedVariable6();
}

function run6() returns int => undefinedVariable6();

function undefinedFunction7(int x) returns int {
    return missingFunction7(x); // @error
}

function undefinedVariable7() returns int {
    int y = missing7; // @error
    return y + undefinedFunction7(1);
}

function undefinedType7(Missing7 x) returns int { // @error // @warn
    return undefinedVariable7();
}

function run7() returns int => undefinedVariable7();

function undefinedFunction8(int x) returns int {
    return missingFunction8(x); // @error
}

function undefinedVariable8() returns int {
    int y = missing8; // @error
    return y + undefinedFunction8(1);
}

function undefinedType8(Missing8 x) returns int { // @error // @warn
    return undefinedVariable8();
}

function run8() returns int => undefinedVariable8();

function undefinedFunction9(int x) returns int {
    return missingFunction9(x); // @error
}

function undefinedVariable9() returns int {
    int y = missing9; // @error
    return y + undefinedFunction9(1);
}

function undefinedType9(Missing9 x) returns int { // @error // @warn
    return undefinedVariable9();
}

function run9() returns int => undefinedVariable9();

function undefinedFunction10(int x) returns int {
    return missingFunction10(x); // @error
}

function undefinedVariable10() returns int {
    int y = missing10; // @error
    return y + undefinedFunction10(1);
}

function undefinedType10(Missing10 x) returns int { // @error // @warn
    return undefinedVariable10();
}

function run10() returns int => undefinedVariable10();

function undefinedFunction11(int x) returns int {
    return missingFunction11(x); // @error
}

function undefinedVariable11() returns int {
    int y = missing11; // @error
    return y + undefinedFunction11(1);
}

function undefinedType11(Missing11 x) returns int { // @error // @warn
    return undefinedVariable11();
}

function run11() returns int => undefinedVariable11();

function undefinedFunction12(int x) returns int {
    return missingFunction12(x); // @error
}

function undefinedVariable12() returns int {
    int y = missing12; // @error
    return y + undefinedFunction12(1);
}

function undefinedType12(Missing12 x) returns int { // @error // @warn
    return undefinedVariable12();
}

function run12() returns int => undefinedVariable12();

function undefinedFunction13(int x) returns int {
    return missingFunction13(x); // @error
}

function undefinedVariable13() returns int {
    int y = missing13; // @error
    return y + undefinedFunction13(1);
}

function undefinedType13(Missing13 x) returns int { // @error // @warn
    return undefinedVariable13();
}

function run13() returns int => undefinedVariable13();

function undefinedFunction14(int x) returns int {
    return missingFunction14(x); // @error
}

function undefinedVariable14() returns int {
    int y = missing14; // @error
    return y + undefinedFunction14(1);
}

function undefinedType14(Missing14 x) returns int { // @error // @warn
    return undefinedVariable14();
}

function run14() returns int => undefinedVariable14();

function undefinedFunction15(int x) returns int {
    return missingFunction15(x); // @error
}

function undefinedVariable15() returns int {
    int y = missing15; // @error
    return y + undefinedFunction15(1);
}

function undefinedType15(Missing15 x) returns int { // @error // @warn
    return undefinedVariable15();
}

function run15() returns int => undefinedVariable15();

function undefinedFunction16(int x) returns int {
    return missingFunction16(x); // @error
}

function undefinedVariable16() returns int {
    int y = missing16; // @error
    return y + undefinedFunction16(1);
}

function undefinedType16(Missing16 x) returns int { // @error // @warn
    return undefinedVariable16();
}

function run16() returns int => undefinedVariable16();

function undefinedFunction17(int x) returns int {
    return missingFunction17(x); // @error
}

function undefinedVariable17() returns int {
    int y = missing17; // @error
    return y + undefinedFunction17(1);
}

function undefinedType17(Missing17 x) returns int { // @error // @warn
    return undefinedVariable17();
}

function run17() returns int => undefinedVariable17();

function undefinedFunction18(int x) returns int {
    return missingFunction18(x); // @error
}

function undefinedVariable18() returns int {
    int y = missing18; // @error
    return y + undefinedFunction18(1);
}

function undefinedType18(Missing18 x) returns int { // @error // @warn
    return undefinedVariable18();
}

function run18() returns int => undefinedVariable18();

function undefinedFunction19(int x) returns int {
    return missingFunction19(x); // @error
}

function undefinedVariable19() returns int {
    int y = missing19; // @error
    return y + undefinedFunction19(1);
}

function undefinedType19(Missing19 x) returns int { // @error // @warn
    return undefinedVariable19();
}

function run19() returns int => undefinedVariable19();

function undefinedFunction20(int x) returns int {
    return missingFunction20(x); // @error
}

function undefinedVariable20() returns int {
    int y = missing20; // @error
    return y + undefinedFunction20(1);
}

function undefinedType20(Missing20 x) returns int { // @error // @warn
    return undefinedVariable20();
}

function run20() returns int => undefinedVariable20();

function undefinedFunction21(int x) returns int {
    return missingFunction21(x); // @error
}

function undefinedVariable21() returns int {
    int y = missing21; // @error
    return y + undefinedFunction21(1);
}

function undefinedType21(Missing21 x) returns int { // @error // @warn
    return undefinedVariable21();
}

function run21() returns int => undefinedVariable21();

function undefinedFunction22(int x) returns int {
    return missingFunction22(x); // @error
}

function undefinedVariable22() returns int {
    int y = missing22; // @error
    return y + undefinedFunction22(1);
}

function undefinedType22(Missing22 x) returns int { // @error // @warn
    return undefinedVariable22();
}

function run22() returns int => undefinedVariable22();

function undefinedFunction23(int x) returns int {
    return missingFunction23(x); // @error
}

function undefinedVariable23() returns int {
    int y = missing23; // @error
    return y + undefinedFunction23(1);
}

function undefinedType23(Missing23 x) returns int { // @error // @warn
    return undefinedVariable23();
}

function run23() returns int => undefinedVariable23();

function undefinedFunction24(int x) returns int {
    return missingFunction24(x); // @error
}

function undefinedVariable24() returns int {
    int y = missing24; // @error
    return y + undefinedFunction24(1);
}

function undefinedType24(Missing24 x) returns int { // @error // @warn
    return undefinedVariable24();
}

function run24() returns int => undefinedVariable24();

function undefinedFunction25(int x) returns int {
    return missingFunction25(x); // @error
}

function undefinedVariable25() returns int {
    int y = missing25; // @error
    return y + undefinedFunction25(1);
}

function undefinedType25(Missing25 x) returns int { // @error // @warn
    return undefinedVariable25();
}

function run25() returns int => undefinedVariable25();

function undefinedFunction26(int x) returns int {
    return missingFunction26(x); // @error
}

function undefinedVariable26() returns int {
    int y = missing26; // @error
    return y + undefinedFunction26(1);
}

function undefinedType26(Missing26 x) returns int { // @error // @warn
    return undefinedVariable26();
}

function run26() returns int => undefinedVariable26();

function undefinedFunction27(int x) returns int {
    return missingFunction27(x); // @error
}

function undefinedVariable27() returns int {
    int y = missing27; // @error
    return y + undefinedFunction27(1);
}

function undefinedType27(Missing27 x) returns int { // @error // @warn
    return undefinedVariable27();
}

function run27() returns int => undefinedVariable27();

function undefinedFunction28(int x) returns int {
    return missingFunction28(x); // @error
}

function undefinedVariable28() returns int {
    int y = missing28; // @error
    return y + undefinedFunction28(1);
}

function undefinedType28(Missing28 x) returns int { // @error // @warn
    return undefinedVariable28();
}

function run28() returns int => undefinedVariable28();

function undefinedFunction29(int x) returns int {
    return missingFunction29(x); // @error
}

function undefinedVariable29() returns int {
    int y = missing29; // @error
    return y + undefinedFunction29(1);
}

function undefinedType29(Missing29 x) returns int { // @error // @warn
    return undefinedVariable29();
}

function run29() returns int => undefinedVariable29();

function undefinedFunction30(int x) returns int {
    return missingFunction30(x); // @error
}

function undefinedVariable30() returns int {
    int y = missing30; // @error
    return y + undefinedFunction30(1);
}

function undefinedType30(Missing30 x) returns int { // @error // @warn
    return undefinedVariable30();
}

function run30() returns int => undefinedVariable30();

function undefinedFunction31(int x) returns int {
    return missingFunction31(x); // @error
}

function undefinedVariable31() returns int {
    int y = missing31; // @error
    return y + undefinedFunction31(1);
}

function undefinedType31(Missing31 x) returns int { // @error // @warn
    return undefinedVariable31();
}

function run31() returns int => undefinedVariable31();

function undefinedFunction32(int x) returns int {
    return missingFunction32(x); // @error
}

function undefinedVariable32() returns int {
    int y = missing32; // @error
    return y + undefinedFunction32(1);
}

function undefinedType32(Missing32 x) returns int { // @error // @warn
    return undefinedVariable32();
}

function run32() returns int => undefinedVariable32();

function undefinedFunction33(int x) returns int {
    return missingFunction33(x); // @error
}

function undefinedVariable33() returns int {
    int y = missing33; // @error
    return y + undefinedFunction33(1);
}

function undefinedType33(Missing33 x) returns int { // @error // @warn
    return undefinedVariable33();
}

function run33() returns int => undefinedVariable33();

function undefinedFunction34(int x) returns int {
    return missingFunction34(x); // @error
}

function undefinedVariable34() returns int {
    int y = missing34; // @error
    return y + undefinedFunction34(1);
}

function undefinedType34(Missing34 x) returns int { // @error // @warn
    return undefinedVariable34();
}

function run34() returns int => undefinedVariable34();

function undefinedFunction35(int x) returns int {
    return missingFunction35(x); // @error
}

function undefinedVariable35() returns int {
    int y = missing35; // @error
    return y + undefinedFunction35(1);
}

function undefinedType35(Missing35 x) returns int { // @error // @warn
    return undefinedVariable35();
}

function run35() returns int => undefinedVariable35();

function undefinedFunction36(int x) returns int {
    return missingFunction36(x); // @error
}

function undefinedVariable36() returns int {
    int y = missing36; // @error
    return y + undefinedFunction36(1);
}

function undefinedType36(Missing36 x) returns int { // @error // @warn
    return undefinedVariable36();
}

function run36() returns int => undefinedVariable36();

function undefinedFunction37(int x) returns int {
    return missingFunction37(x); // @error
}

function undefinedVariable37() returns int {
    int y = missing37; // @error
    return y + undefinedFunction37(1);
}

function undefinedType37(Missing37 x) returns int { // @error // @warn
    return undefinedVariable37();
}

function run37() returns int => undefinedVariable37();

function undefinedFunction38(int x) returns int {
    return missingFunction38(x); // @error
}

function undefinedVariable38() returns int {
    int y = missing38; // @error
    return y + undefinedFunction38(1);
}

function undefinedType38(Missing38 x) returns int { // @error // @warn
    return undefinedVariable38();
}

function run38() returns int => undefinedVariable38();

function undefinedFunction39(int x) returns int {
    return missingFunction39(x); // @error
}

function undefinedVariable39() returns int {
    int y = missing39; // @error
    return y + undefinedFunction39(1);
}

function undefinedType39(Missing39 x) returns int { // @error // @warn
    return undefinedVariable39();
}

function run39() returns int => undefinedVariable39();

function undefinedFunction40(int x) returns int {
    return missingFunction40(x); // @error
}

function undefinedVariable40() returns int {
    int y = missing40; // @error
    return y + undefinedFunction40(1);
}

function undefinedType40(Missing40 x) returns int { // @error // @warn
    return undefinedVariable40();
}

function run40() returns int => undefinedVariable40();

function undefinedFunction41(int x) returns int {
    return missingFunction41(x); // @error
}

function undefinedVariable41() returns int {
    int y = missing41; // @error
    return y + undefinedFunction41(1);
}

function undefinedType41(Missing41 x) returns int { // @error // @warn
    return undefinedVariable41();
}

function run41() returns int => undefinedVariable41();

function undefinedFunction42(int x) returns int {
    return missingFunction42(x); // @error
}

function undefinedVariable42() returns int {
    int y = missing42; // @error
    return y + undefinedFunction42(1);
}

function undefinedType42(Missing42 x) returns int { // @error // @warn
    return undefinedVariable42();
}

function run42() returns int => undefinedVariable42();

function undefinedFunction43(int x) returns int {
    return missingFunction43(x); // @error
}

function undefinedVariable43() returns int {
    int y = missing43; // @error
    return y + undefinedFunction43(1);
}

function undefinedType43(Missing43 x) returns int { // @error // @warn
    return undefinedVariable43();
}

function run43() returns int => undefinedVariable43();

function undefinedFunction44(int x) returns int {
    return missingFunction44(x); // @error
}

function undefinedVariable44() returns int {
    int y = missing44; // @error
    return y + undefinedFunction44(1);
}

function undefinedType44(Missing44 x) returns int { // @error // @warn
    return undefinedVariable44();
}

function run44() returns int => undefinedVariable44();

function undefinedFunction45(int x) returns int {
    return missingFunction45(x); // @error
}

function undefinedVariable45() returns int {
    int y = missing45; // @error
    return y + undefinedFunction45(1);
}

function undefinedType45(Missing45 x) returns int { // @error // @warn
    return undefinedVariable45();
}

function run45() returns int => undefinedVariable45();

function undefinedFunction46(int x) returns int {
    return missingFunction46(x); // @error
}

function undefinedVariable46() returns int {
    int y = missing46; // @error
    return y + undefinedFunction46(1);
}

function undefinedType46(Missing46 x) returns int { // @error // @warn
    return undefinedVariable46();
}

function run46() returns int => undefinedVariable46();

function undefinedFunction47(int x) returns int {
    return missingFunction47(x); // @error
}

function undefinedVariable47() returns int {
    int y = missing47; // @error
    return y + undefinedFunction47(1);
}

function undefinedType47(Missing47 x) returns int { // @error // @warn
    return undefinedVariable47();
}

function run47() returns int => undefinedVariable47();

function undefinedFunction48(int x) returns int {
    return missingFunction48(x); // @error
}

function undefinedVariable48() returns int {
    int y = missing48; // @error
    return y + undefinedFunction48(1);
}

function undefinedType48(Missing48 x) returns int { // @error // @warn
    return undefinedVariable48();
}

function run48() returns int => undefinedVariable48();

function undefinedFunction49(int x) returns int {
    return missingFunction49(x); // @error
}

function undefinedVariable49() returns int {
    int y = missing49; // @error
    return y + undefinedFunction49(1);
}

function undefinedType49(Missing49 x) returns int { // @error // @warn
    return undefinedVariable49();
}

function run49() returns int => undefinedVariable49();

function undefinedFunction50(int x) returns int {
    return missingFunction50(x); // @error
}

function undefinedVariable50() returns int {
    int y = missing50; // @error
    return y + undefinedFunction50(1);
}

function undefinedType50(Missing50 x) returns int { // @error // @warn
    return undefinedVariable50();
}

function run50() returns int => undefinedVariable50();

function undefinedFunction51(int x) returns int {
    return missingFunction51(x); // @error
}

function undefinedVariable51() returns int {
    int y = missing51; // @error
    return y + undefinedFunction51(1);
}

function undefinedType51(Missing51 x) returns int { // @error // @warn
    return undefinedVariable51();
}

function run51() returns int => undefinedVariable51();

function undefinedFunction52(int x) returns int {
    return missingFunction52(x); // @error
}

function undefinedVariable52() returns int {
    int y = missing52; // @error
    return y + undefinedFunction52(1);
}

function undefinedType52(Missing52 x) returns int { // @error // @warn
    return undefinedVariable52();
}

function run52() returns int => undefinedVariable52();

function undefinedFunction53(int x) returns int {
    return missingFunction53(x); // @error
}

function undefinedVariable53() returns int {
    int y = missing53; // @error
    return y + undefinedFunction53(1);
}

function undefinedType53(Missing53 x) returns int { // @error // @warn
    return undefinedVariable53();
}

function run53() returns int => undefinedVariable53();

function undefinedFunction54(int x) returns int {
    return missingFunction54(x); // @error
}

function undefinedVariable54() returns int {
    int y = missing54; // @error
    return y + undefinedFunction54(1);
}

function undefinedType54(Missing54 x) returns int { // @error // @warn
    return undefinedVariable54();
}

function run54() returns int => undefinedVariable54();

function undefinedFunction55(int x) returns int {
    return missingFunction55(x); // @error
}

function undefinedVariable55() returns int {
    int y = missing55; // @error
    return y + undefinedFunction55(1);
}

function undefinedType55(Missing55 x) returns int { // @error // @warn
    return undefinedVariable55();
}

function run55() returns int => undefinedVariable55();

function undefinedFunction56(int x) returns int {
    return missingFunction56(x); // @error
}

function undefinedVariable56() returns int {
    int y = missing56; // @error
    return y + undefinedFunction56(1);
}

function undefinedType56(Missing56 x) returns int { // @error // @warn
    return undefinedVariable56();
}

function run56() returns int => undefinedVariable56();

function undefinedFunction57(int x) returns int {
    return missingFunction57(x); // @error
}

function undefinedVariable57() returns int {
    int y = missing57; // @error
    return y + undefinedFunction57(1);
}

function undefinedType57(Missing57 x) returns int { // @error // @warn
    return undefinedVariable57();
}

function run57() returns int => undefinedVariable57();

function undefinedFunction58(int x) returns int {
    return missingFunction58(x); // @error
}

function undefinedVariable58() returns int {
    int y = missing58; // @error
    return y + undefinedFunction58(1);
}

function undefinedType58(Missing58 x) returns int { // @error // @warn
    return undefinedVariable58();
}

function run58() returns int => undefinedVariable58();

function undefinedFunction59(int x) returns int {
    return missingFunction59(x); // @error
}

function undefinedVariable59() returns int {
    int y = missing59; // @error
    return y + undefinedFunction59(1);
}

function undefinedType59(Missing59 x) returns int { // @error // @warn
    return undefinedVariable59();
}

function run59() returns int => undefinedVariable59();

function undefinedFunction60(int x) returns int {
    return missingFunction60(x); // @error
}

function undefinedVariable60() returns int {
    int y = missing60; // @error
    return y + undefinedFunction60(1);
}

function undefinedType60(Missing60 x) returns int { // @error // @warn
    return undefinedVariable60();
}

function run60() returns int => undefinedVariable60();

function undefinedFunction61(int x) returns int {
    return missingFunction61(x); // @error
}

function undefinedVariable61() returns int {
    int y = missing61; // @error
    return y + undefinedFunction61(1);
}

function undefinedType61(Missing61 x) returns int { // @error // @warn
    return undefinedVariable61();
}

function run61() returns int => undefinedVariable61();

function undefinedFunction62(int x) returns int {
    return missingFunction62(x); // @error
}

function undefinedVariable62() returns int {
    int y = missing62; // @error
    return y + undefinedFunction62(1);
}

function undefinedType62(Missing62 x) returns int { // @error // @warn
    return undefinedVariable62();
}

function run62() returns int => undefinedVariable62();

function undefinedFunction63(int x) returns int {
    return missingFunction63(x); // @error
}

function undefinedVariable63() returns int {
    int y = missing63; // @error
    return y + undefinedFunction63(1);
}

function undefinedType63(Missing63 x) returns int { // @error // @warn
    return undefinedVariable63();
}

function run63() returns int => undefinedVariable63();

function undefinedFunction64(int x) returns int {
    return missingFunction64(x); // @error
}

function undefinedVariable64() returns int {
    int y = missing64; // @error
    return y + undefinedFunction64(1);
}

function undefinedType64(Missing64 x) returns int { // @error // @warn
    return undefinedVariable64();
}

function run64() returns int => undefinedVariable64();

function undefinedFunction65(int x) returns int {
    return missingFunction65(x); // @error
}

function undefinedVariable65() returns int {
    int y = missing65; // @error
    return y + undefinedFunction65(1);
}

function undefinedType65(Missing65 x) returns int { // @error // @warn
    return undefinedVariable65();
}

function run65() returns int => undefinedVariable65();

function undefinedFunction66(int x) returns int {
    return missingFunction66(x); // @error
}

function undefinedVariable66() returns int {
    int y = missing66; // @error
    return y + undefinedFunction66(1);
}

function undefinedType66(Missing66 x) returns int { // @error // @warn
    return undefinedVariable66();
}

function run66() returns int => undefinedVariable66();

function undefinedFunction67(int x) returns int {
    return missingFunction67(x); // @error
}

function undefinedVariable67() returns int {
    int y = missing67; // @error
    return y + undefinedFunction67(1);
}

function undefinedType67(Missing67 x) returns int { // @error // @warn
    return undefinedVariable67();
}

function run67() returns int => undefinedVariable67();

function undefinedFunction68(int x) returns int {
    return missingFunction68(x); // @error
}

function undefinedVariable68() returns int {
    int y = missing68; // @error
    return y + undefinedFunction68(1);
}

function undefinedType68(Missing68 x) returns int { // @error // @warn
    return undefinedVariable68();
}

function run68() returns int => undefinedVariable68();

function undefinedFunction69(int x) returns int {
    return missingFunction69(x); // @error
}

function undefinedVariable69() returns int {
    int y = missing69; // @error
    return y + undefinedFunction69(1);
}

function undefinedType69(Missing69 x) returns int { // @error // @warn
    return undefinedVariable69();
}

function run69() returns int => undefinedVariable69();

function undefinedFunction70(int x) returns int {
    return missingFunction70(x); // @error
}

function undefinedVariable70() returns int {
    int y = missing70; // @error
    return y + undefinedFunction70(1);
}

function undefinedType70(Missing70 x) returns int { // @error // @warn
    return undefinedVariable70();
}

function run70() returns int => undefinedVariable70();

function undefinedFunction71(int x) returns int {
    return missingFunction71(x); // @error
}

function undefinedVariable71() returns int {
    int y = missing71; // @error
    return y + undefinedFunction71(1);
}

function undefinedType71(Missing71 x) returns int { // @error // @warn
    return undefinedVariable71();
}

function run71() returns int => undefinedVariable71();

function undefinedFunction72(int x) returns int {
    return missingFunction72(x); // @error
}

function undefinedVariable72() returns int {
    int y = missing72; // @error
    return y + undefinedFunction72(1);
}

function undefinedType72(Missing72 x) returns int { // @error // @warn
    return undefinedVariable72();
}

function run72() returns int => undefinedVariable72();

function undefinedFunction73(int x) returns int {
    return missingFunction73(x); // @error
}

function undefinedVariable73() returns int {
    int y = missing73; // @error
    return y + undefinedFunction73(1);
}

function undefinedType73(Missing73 x) returns int { // @error // @warn
    return undefinedVariable73();
}

function run73() returns int => undefinedVariable73();

function undefinedFunction74(int x) returns int {
    return missingFunction74(x); // @error
}

function undefinedVariable74() returns int {
    int y = missing74; // @error
    return y + undefinedFunction74(1);
}

function undefinedType74(Missing74 x) returns int { // @error // @warn
    return undefinedVariable74();
}

function run74() returns int => undefinedVariable74();

function undefinedFunction75(int x) returns int {
    return missingFunction75(x); // @error
}

function undefinedVariable75() returns int {
    int y = missing75; // @error
    return y + undefinedFunction75(1);
}

function undefinedType75(Missing75 x) returns int { // @error // @warn
    return undefinedVariable75();
}

function run75() returns int => undefinedVariable75();

function undefinedFunction76(int x) returns int {
    return missingFunction76(x); // @error
}

function undefinedVariable76() returns int {
    int y = missing76; // @error
    return y + undefinedFunction76(1);
}

function undefinedType76(Missing76 x) returns int { // @error // @warn
    return undefinedVariable76();
}

function run76() returns int => undefinedVariable76();

function undefinedFunction77(int x) returns int {
    return missingFunction77(x); // @error
}

function undefinedVariable77() returns int {
    int y = missing77; // @error
    return y + undefinedFunction77(1);
}

function undefinedType77(Missing77 x) returns int { // @error // @warn
    return undefinedVariable77();
}

function run77() returns int => undefinedVariable77();

function undefinedFunction78(int x) returns int {
    return missingFunction78(x); // @error
}

function undefinedVariable78() returns int {
    int y = missing78; // @error
    return y + undefinedFunction78(1);
}

function undefinedType78(Missing78 x) returns int { // @error // @warn
    return undefinedVariable78();
}

function run78() returns int => undefinedVariable78();

function undefinedFunction79(int x) returns int {
    return missingFunction79(x); // @error
}

function undefinedVariable79() returns int {
    int y = missing79; // @error
    return y + undefinedFunction79(1);
}

function undefinedType79(Missing79 x) returns int { // @error // @warn
    return undefinedVariable79();
}

function run79() returns int => undefinedVariable79();

function undefinedFunction80(int x) returns int {
    return missingFunction80(x); // @error
}

function undefinedVariable80() returns int {
    int y = missing80; // @error
    return y + undefinedFunction80(1);
}

function undefinedType80(Missing80 x) returns int { // @error // @warn
    return undefinedVariable80();
}

function run80() returns int => undefinedVariable80();

function undefinedFunction81(int x) returns int {
    return missingFunction81(x); // @error
}

function undefinedVariable81() returns int {
    int y = missing81; // @error
    return y + undefinedFunction81(1);
}

function undefinedType81(Missing81 x) returns int { // @error // @warn
    return undefinedVariable81();
}

function run81() returns int => undefinedVariable81();

function undefinedFunction82(int x) returns int {
    return missingFunction82(x); // @error
}

function undefinedVariable82() returns int {
    int y = missing82; // @error
    return y + undefinedFunction82(1);
}

function undefinedType82(Missing82 x) returns int { // @error // @warn
    return undefinedVariable82();
}

function run82() returns int => undefinedVariable82();

function undefinedFunction83(int x) returns int {
    return missingFunction83(x); // @error
}

function undefinedVariable83() returns int {
    int y = missing83; // @error
    return y + undefinedFunction83(1);
}

function undefinedType83(Missing83 x) returns int { // @error // @warn
    return undefinedVariable83();
}

function run83() returns int => undefinedVariable83();

function undefinedFunction84(int x) returns int {
    return missingFunction84(x); // @error
}

function undefinedVariable84() returns int {
    int y = missing84; // @error
    return y + undefinedFunction84(1);
}

function undefinedType84(Missing84 x) returns int { // @error // @warn
    return undefinedVariable84();
}

function run84() returns int => undefinedVariable84();

function undefinedFunction85(int x) returns int {
    return missingFunction85(x); // @error
}

function undefinedVariable85() returns int {
    int y = missing85; // @error
    return y + undefinedFunction85(1);
}

function undefinedType85(Missing85 x) returns int { // @error // @warn
    return undefinedVariable85();
}

function run85() returns int => undefinedVariable85();

function undefinedFunction86(int x) returns int {
    return missingFunction86(x); // @error
}

function undefinedVariable86() returns int {
    int y = missing86; // @error
    return y + undefinedFunction86(1);
}

function undefinedType86(Missing86 x) returns int { // @error // @warn
    return undefinedVariable86();
}

function run86() returns int => undefinedVariable86();

function undefinedFunction87(int x) returns int {
    return missingFunction87(x); // @error
}

function undefinedVariable87() returns int {
    int y = missing87; // @error
    return y + undefinedFunction87(1);
}

function undefinedType87(Missing87 x) returns int { // @error // @warn
    return undefinedVariable87();
}

function run87() returns int => undefinedVariable87();

function undefinedFunction88(int x) returns int {
    return missingFunction88(x); // @error
}

function undefinedVariable88() returns int {
    int y = missing88; // @error
    return y + undefinedFunction88(1);
}

function undefinedType88(Missing88 x) returns int { // @error // @warn
    return undefinedVariable88();
}

function run88() returns int => undefinedVariable88();

function undefinedFunction89(int x) returns int {
    return missingFunction89(x); // @error
}

function undefinedVariable89() returns int {
    int y = missing89; // @error
    return y + undefinedFunction89(1);
}

function undefinedType89(Missing89 x) returns int { // @error // @warn
    return undefinedVariable89();
}

function run89() returns int => undefinedVariable89();

function undefinedFunction90(int x) returns int {
    return missingFunction90(x); // @error
}

function undefinedVariable90() returns int {
    int y = missing90; // @error
    return y + undefinedFunction90(1);
}

function undefinedType90(Missing90 x) returns int { // @error // @warn
    return undefinedVariable90();
}

function run90() returns int => undefinedVariable90();

function undefinedFunction91(int x) returns int {
    return missingFunction91(x); // @error
}

function undefinedVariable91() returns int {
    int y = missing91; // @error
    return y + undefinedFunction91(1);
}

function undefinedType91(Missing91 x) returns int { // @error // @warn
    return undefinedVariable91();
}

function run91() returns int => undefinedVariable91();

function undefinedFunction92(int x) returns int {
    return missingFunction92(x); // @error
}

function undefinedVariable92() returns int {
    int y = missing92; // @error
    return y + undefinedFunction92(1);
}

function undefinedType92(Missing92 x) returns int { // @error // @warn
    return undefinedVariable92();
}

function run92() returns int => undefinedVariable92();

function undefinedFunction93(int x) returns int {
    return missingFunction93(x); // @error
}

function undefinedVariable93() returns int {
    int y = missing93; // @error
    return y + undefinedFunction93(1);
}

function undefinedType93(Missing93 x) returns int { // @error // @warn
    return undefinedVariable93();
}

function run93() returns int => undefinedVariable93();

function undefinedFunction94(int x) returns int {
    return missingFunction94(x); // @error
}

function undefinedVariable94() returns int {
    int y = missing94; // @error
    return y + undefinedFunction94(1);
}

function undefinedType94(Missing94 x) returns int { // @error // @warn
    return undefinedVariable94();
}

function run94() returns int => undefinedVariable94();

function undefinedFunction95(int x) returns int {
    return missingFunction95(x); // @error
}

function undefinedVariable95() returns int {
    int y = missing95; // @error
    return y + undefinedFunction95(1);
}

function undefinedType95(Missing95 x) returns int { // @error // @warn
    return undefinedVariable95();
}

function run95() returns int => undefinedVariable95();

function undefinedFunction96(int x) returns int {
    return missingFunction96(x); // @error
}

function undefinedVariable96() returns int {
    int y = missing96; // @error
    return y + undefinedFunction96(1);
}

function undefinedType96(Missing96 x) returns int { // @error // @warn
    return undefinedVariable96();
}

function run96() returns int => undefinedVariable96();

function undefinedFunction97(int x) returns int {
    return missingFunction97(x); // @error
}

function undefinedVariable97() returns int {
    int y = missing97; // @error
    return y + undefinedFunction97(1);
}

function undefinedType97(Missing97 x) returns int { // @error // @warn
    return undefinedVariable97();
}

function run97() returns int => undefinedVariable97();

function undefinedFunction98(int x) returns int {
    return missingFunction98(x); // @error
}

function undefinedVariable98() returns int {
    int y = missing98; // @error
    return y + undefinedFunction98(1);
}

function undefinedType98(Missing98 x) returns int { // @error // @warn
    return undefinedVariable98();
}

function run98() returns int => undefinedVariable98();

function undefinedFunction99(int x) returns int {
    return missingFunction99(x); // @error
}

function undefinedVariable99() returns int {
    int y = missing99; // @error
    return y + undefinedFunction99(1);
}

function undefinedType99(Missing99 x) returns int { // @error // @warn
    return undefinedVariable99();
}

function run99() returns int => undefinedVariable99();

function undefinedFunction100(int x) returns int {
    return missingFunction100(x); // @error
}

function undefinedVariable100() returns int {
    int y = missing100; // @error
    return y + undefinedFunction100(1);
}

function undefinedType100(Missing100 x) returns int { // @error // @warn
    return undefinedVariable100();
}

function run100() returns int => undefinedVariable100();

function undefinedFunction101(int x) returns int {
    return missingFunction101(x); // @error
}

function undefinedVariable101() returns int {
    int y = missing101; // @error
    return y + undefinedFunction101(1);
}

function undefinedType101(Missing101 x) returns int { // @error // @warn
    return undefinedVariable101();
}

function run101() returns int => undefinedVariable101();

function undefinedFunction102(int x) returns int {
    return missingFunction102(x); // @error
}

function undefinedVariable102() returns int {
    int y = missing102; // @error
    return y + undefinedFunction102(1);
}

function undefinedType102(Missing102 x) returns int { // @error // @warn
    return undefinedVariable102();
}

function run102() returns int => undefinedVariable102();

function undefinedFunction103(int x) returns int {
    return missingFunction103(x); // @error
}

function undefinedVariable103() returns int {
    int y = missing103; // @error
    return y + undefinedFunction103(1);
}

function undefinedType103(Missing103 x) returns int { // @error // @warn
    return undefinedVariable103();
}

function run103() returns int => undefinedVariable103();

function undefinedFunction104(int x) returns int {
    return missingFunction104(x); // @error
}

function undefinedVariable104() returns int {
    int y = missing104; // @error
    return y + undefinedFunction104(1);
}

function undefinedType104(Missing104 x) returns int { // @error // @warn
    return undefinedVariable104();
}

function run104() returns int => undefinedVariable104();

function undefinedFunction105(int x) returns int {
    return missingFunction105(x); // @error
}

function undefinedVariable105() returns int {
    int y = missing105; // @error
    return y + undefinedFunction105(1);
}

function undefinedType105(Missing105 x) returns int { // @error // @warn
    return undefinedVariable105();
}

function run105() returns int => undefinedVariable105();

function undefinedFunction106(int x) returns int {
    return missingFunction106(x); // @error
}

function undefinedVariable106() returns int {
    int y = missing106; // @error
    return y + undefinedFunction106(1);
}

function undefinedType106(Missing106 x) returns int { // @error // @warn
    return undefinedVariable106();
}

function run106() returns int => undefinedVariable106();

function undefinedFunction107(int x) returns int {
    return missingFunction107(x); // @error
}

function undefinedVariable107() returns int {
    int y = missing107; // @error
    return y + undefinedFunction107(1);
}

function undefinedType107(Missing107 x) returns int { // @error // @warn
    return undefinedVariable107();
}

function run107() returns int => undefinedVariable107();

function undefinedFunction108(int x) returns int {
    return missingFunction108(x); // @error
}

function undefinedVariable108() returns int {
    int y = missing108; // @error
    return y + undefinedFunction108(1);
}

function undefinedType108(Missing108 x) returns int { // @error // @warn
    return undefinedVariable108();
}

function run108() returns int => undefinedVariable108();

function undefinedFunction109(int x) returns int {
    return missingFunction109(x); // @error
}

function undefinedVariable109() returns int {
    int y = missing109; // @error
    return y + undefinedFunction109(1);
}

function undefinedType109(Missing109 x) returns int { // @error // @warn
    return undefinedVariable109();
}

function run109() returns int => undefinedVariable109();

function undefinedFunction110(int x) returns int {
    return missingFunction110(x); // @error
}

function undefinedVariable110() returns int {
    int y = missing110; // @error
    return y + undefinedFunction110(1);
}

function undefinedType110(Missing110 x) returns int { // @error // @warn
    return undefinedVariable110();
}

function run110() returns int => undefinedVariable110();

function undefinedFunction111(int x) returns int {
    return missingFunction111(x); // @error
}

function undefinedVariable111() returns int {
    int y = missing111; // @error
    return y + undefinedFunction111(1);
}

function undefinedType111(Missing111 x) returns int { // @error // @warn
    return undefinedVariable111();
}

function run111() returns int => undefinedVariable111();

function undefinedFunction112(int x) returns int {
    return missingFunction112(x); // @error
}

function undefinedVariable112() returns int {
    int y = missing112; // @error
    return y + undefinedFunction112(1);
}

function undefinedType112(Missing112 x) returns int { // @error // @warn
    return undefinedVariable112();
}

function run112() returns int => undefinedVariable112();

function undefinedFunction113(int x) returns int {
    return missingFunction113(x); // @error
}

function undefinedVariable113() returns int {
    int y = missing113; // @error
    return y + undefinedFunction113(1);
}

function undefinedType113(Missing113 x) returns int { // @error // @warn
    return undefinedVariable113();
}

function run113() returns int => undefinedVariable113();

function undefinedFunction114(int x) returns int {
    return missingFunction114(x); // @error
}

function undefinedVariable114() returns int {
    int y = missing114; // @error
    return y + undefinedFunction114(1);
}

function undefinedType114(Missing114 x) returns int { // @error // @warn
    return undefinedVariable114();
}

function run114() returns int => undefinedVariable114();

function undefinedFunction115(int x) returns int {
    return missingFunction115(x); // @error
}

function undefinedVariable115() returns int {
    int y = missing115; // @error
    return y + undefinedFunction115(1);
}

function undefinedType115(Missing115 x) returns int { // @error // @warn
    return undefinedVariable115();
}

function run115() returns int => undefinedVariable115();

function undefinedFunction116(int x) returns int {
    return missingFunction116(x); // @error
}

function undefinedVariable116() returns int {
    int y = missing116; // @error
    return y + undefinedFunction116(1);
}

function undefinedType116(Missing116 x) returns int { // @error // @warn
    return undefinedVariable116();
}

function run116() returns int => undefinedVariable116();

function undefinedFunction117(int x) returns int {
    return missingFunction117(x); // @error
}

function undefinedVariable117() returns int {
    int y = missing117; // @error
    return y + undefinedFunction117(1);
}

function undefinedType117(Missing117 x) returns int { // @error // @warn
    return undefinedVariable117();
}

function run117() returns int => undefinedVariable117();

function undefinedFunction118(int x) returns int {
    return missingFunction118(x); // @error
}

function undefinedVariable118() returns int {
    int y = missing118; // @error
    return y + undefinedFunction118(1);
}

function undefinedType118(Missing118 x) returns int { // @error // @warn
    return undefinedVariable118();
}

function run118() returns int => undefinedVariable118();

function undefinedFunction119(int x) returns int {
    return missingFunction119(x); // @error
}

function undefinedVariable119() returns int {
    int y = missing119; // @error
    return y + undefinedFunction119(1);
}

function undefinedType119(Missing119 x) returns int { // @error // @warn
    return undefinedVariable119();
}

function run119() returns int => undefinedVariable119();

function undefinedFunction120(int x) returns int {
    return missingFunction120(x); // @error
}

function undefinedVariable120() returns int {
    int y = missing120; // @error
    return y + undefinedFunction120(1);
}

function undefinedType120(Missing120 x) returns int { // @error // @warn
    return undefinedVariable120();
}

function run120() returns int => undefinedVariable120();

function undefinedFunction121(int x) returns int {
    return missingFunction121(x); // @error
}

function undefinedVariable121() returns int {
    int y = missing121; // @error
    return y + undefinedFunction121(1);
}

function undefinedType121(Missing121 x) returns int { // @error // @warn
    return undefinedVariable121();
}

function run121() returns int => undefinedVariable121();

function undefinedFunction122(int x) returns int {
    return missingFunction122(x); // @error
}

function undefinedVariable122() returns int {
    int y = missing122; // @error
    return y + undefinedFunction122(1);
}

function undefinedType122(Missing122 x) returns int { // @error // @warn
    return undefinedVariable122();
}

function run122() returns int => undefinedVariable122();

function undefinedFunction123(int x) returns int {
    return missingFunction123(x); // @error
}

function undefinedVariable123() returns int {
    int y = missing123; // @error
    return y + undefinedFunction123(1);
}

function undefinedType123(Missing123 x) returns int { // @error // @warn
    return undefinedVariable123();
}

function run123() returns int => undefinedVariable123();

function undefinedFunction124(int x) returns int {
    return missingFunction124(x); // @error
}

function undefinedVariable124() returns int {
    int y = missing124; // @error
    return y + undefinedFunction124(1);
}

function undefinedType124(Missing124 x) returns int { // @error // @warn
    return undefinedVariable124();
}

function run124() returns int => undefinedVariable124();

function undefinedFunction125(int x) returns int {
    return missingFunction125(x); // @error
}

function undefinedVariable125() returns int {
    int y = missing125; // @error
    return y + undefinedFunction125(1);
}

function undefinedType125(Missing125 x) returns int { // @error // @warn
    return undefinedVariable125();
}

function run125() returns int => undefinedVariable125();

function undefinedFunction126(int x) returns int {
    return missingFunction126(x); // @error
}

function undefinedVariable126() returns int {
    int y = missing126; // @error
    return y + undefinedFunction126(1);
}

function undefinedType126(Missing126 x) returns int { // @error // @warn
    return undefinedVariable126();
}

function run126() returns int => undefinedVariable126();

function undefinedFunction127(int x) returns int {
    return missingFunction127(x); // @error
}

function undefinedVariable127() returns int {
    int y = missing127; // @error
    return y + undefinedFunction127(1);
}

function undefinedType127(Missing127 x) returns int { // @error // @warn
    return undefinedVariable127();
}

function run127() returns int => undefinedVariable127();

function undefinedFunction128(int x) returns int {
    return missingFunction128(x); // @error
}

function undefinedVariable128() returns int {
    int y = missing128; // @error
    return y + undefinedFunction128(1);
}

function undefinedType128(Missing128 x) returns int { // @error // @warn
    return undefinedVariable128();
}

function run128() returns int => undefinedVariable128();

function undefinedFunction129(int x) returns int {
    return missingFunction129(x); // @error
}

function undefinedVariable129() returns int {
    int y = missing129; // @error
    return y + undefinedFunction129(1);
}

function undefinedType129(Missing129 x) returns int { // @error // @warn
    return undefinedVariable129();
}

function run129() returns int => undefinedVariable129();

function undefinedFunction130(int x) returns int {
    return missingFunction130(x); // @error
}

function undefinedVariable130() returns int {
    int y = missing130; // @error
    return y + undefinedFunction130(1);
}

function undefinedType130(Missing130 x) returns int { // @error // @warn
    return undefinedVariable130();
}

function run130() returns int => undefinedVariable130();

function undefinedFunction131(int x) returns int {
    return missingFunction131(x); // @error
}

function undefinedVariable131() returns int {
    int y = missing131; // @error
    return y + undefinedFunction131(1);
}

function undefinedType131(Missing131 x) returns int { // @error // @warn
    return undefinedVariable131();
}

function run131() returns int => undefinedVariable131();

function undefinedFunction132(int x) returns int {
    return missingFunction132(x); // @error
}

function undefinedVariable132() returns int {
    int y = missing132; // @error
    return y + undefinedFunction132(1);
}

function undefinedType132(Missing132 x) returns int { // @error // @warn
    return undefinedVariable132();
}

function run132() returns int => undefinedVariable132();

function undefinedFunction133(int x) returns int {
    return missingFunction133(x); // @error
}

function undefinedVariable133() returns int {
    int y = missing133; // @error
    return y + undefinedFunction133(1);
}

function undefinedType133(Missing133 x) returns int { // @error // @warn
    return undefinedVariable133();
}

function run133() returns int => undefinedVariable133();

function undefinedFunction134(int x) returns int {
    return missingFunction134(x); // @error
}

function undefinedVariable134() returns int {
    int y = missing134; // @error
    return y + undefinedFunction134(1);
}

function undefinedType134(Missing134 x) returns int { // @error // @warn
    return undefinedVariable134();
}

function run134() returns int => undefinedVariable134();

function undefinedFunction135(int x) returns int {
    return missingFunction135(x); // @error
}

function undefinedVariable135() returns int {
    int y = missing135; // @error
    return y + undefinedFunction135(1);
}

function undefinedType135(Missing135 x) returns int { // @error // @warn
    return undefinedVariable135();
}

function run135() returns int => undefinedVariable135();

function undefinedFunction136(int x) returns int {
    return missingFunction136(x); // @error
}

function undefinedVariable136() returns int {
    int y = missing136; // @error
    return y + undefinedFunction136(1);
}

function undefinedType136(Missing136 x) returns int { // @error // @warn
    return undefinedVariable136();
}

function run136() returns int => undefinedVariable136();

function undefinedFunction137(int x) returns int {
    return missingFunction137(x); // @error
}

function undefinedVariable137() returns int {
    int y = missing137; // @error
    return y + undefinedFunction137(1);
}

function undefinedType137(Missing137 x) returns int { // @error // @warn
    return undefinedVariable137();
}

function run137() returns int => undefinedVariable137();

function undefinedFunction138(int x) returns int {
    return missingFunction138(x); // @error
}

function undefinedVariable138() returns int {
    int y = missing138; // @error
    return y + undefinedFunction138(1);
}

function undefinedType138(Missing138 x) returns int { // @error // @warn
    return undefinedVariable138();
}

function run138() returns int => undefinedVariable138();

function undefinedFunction139(int x) returns int {
    return missingFunction139(x); // @error
}

function undefinedVariable139() returns int {
    int y = missing139; // @error
    return y + undefinedFunction139(1);
}

function undefinedType139(Missing139 x) returns int { // @error // @warn
    return undefinedVariable139();
}

function run139() returns int => undefinedVariable139();

function undefinedFunction140(int x) returns int {
    return missingFunction140(x); // @error
}

function undefinedVariable140() returns int {
    int y = missing140; // @error
    return y + undefinedFunction140(1);
}

function undefinedType140(Missing140 x) returns int { // @error // @warn
    return undefinedVariable140();
}

function run140() returns int => undefinedVariable140();

function undefinedFunction141(int x) returns int {
    return missingFunction141(x); // @error
}

function undefinedVariable141() returns int {
    int y = missing141; // @error
    return y + undefinedFunction141(1);
}

function undefinedType141(Missing141 x) returns int { // @error // @warn
    return undefinedVariable141();
}

function run141() returns int => undefinedVariable141();

function undefinedFunction142(int x) returns int {
    return missingFunction142(x); // @error
}

function undefinedVariable142() returns int {
    int y = missing142; // @error
    return y + undefinedFunction142(1);
}

function undefinedType142(Missing142 x) returns int { // @error // @warn
    return undefinedVariable142();
}

function run142() returns int => undefinedVariable142();

function undefinedFunction143(int x) returns int {
    return missingFunction143(x); // @error
}

function undefinedVariable143() returns int {
    int y = missing143; // @error
    return y + undefinedFunction143(1);
}

function undefinedType143(Missing143 x) returns int { // @error // @warn
    return undefinedVariable143();
}

function run143() returns int => undefinedVariable143();

function undefinedFunction144(int x) returns int {
    return missingFunction144(x); // @error
}

function undefinedVariable144() returns int {
    int y = missing144; // @error
    return y + undefinedFunction144(1);
}

function undefinedType144(Missing144 x) returns int { // @error // @warn
    return undefinedVariable144();
}

function run144() returns int => undefinedVariable144();

function undefinedFunction145(int x) returns int {
    return missingFunction145(x); // @error
}

function undefinedVariable145() returns int {
    int y = missing145; // @error
    return y + undefinedFunction145(1);
}

function undefinedType145(Missing145 x) returns int { // @error // @warn
    return undefinedVariable145();
}

function run145() returns int => undefinedVariable145();

function undefinedFunction146(int x) returns int {
    return missingFunction146(x); // @error
}

function undefinedVariable146() returns int {
    int y = missing146; // @error
    return y + undefinedFunction146(1);
}

function undefinedType146(Missing146 x) returns int { // @error // @warn
    return undefinedVariable146();
}

function run146() returns int => undefinedVariable146();

function undefinedFunction147(int x) returns int {
    return missingFunction147(x); // @error
}

function undefinedVariable147() returns int {
    int y = missing147; // @error
    return y + undefinedFunction147(1);
}

function undefinedType147(Missing147 x) returns int { // @error // @warn
    return undefinedVariable147();
}

function run147() returns int => undefinedVariable147();

function undefinedFunction148(int x) returns int {
    return missingFunction148(x); // @error
}

function undefinedVariable148() returns int {
    int y = missing148; // @error
    return y + undefinedFunction148(1);
}

function undefinedType148(Missing148 x) returns int { // @error // @warn
    return undefinedVariable148();
}

function run148() returns int => undefinedVariable148();

function undefinedFunction149(int x) returns int {
    return missingFunction149(x); // @error
}

function undefinedVariable149() returns int {
    int y = missing149; // @error
    return y + undefinedFunction149(1);
}

function undefinedType149(Missing149 x) returns int { // @error // @warn
    return undefinedVariable149();
}

function run149() returns int => undefinedVariable149();

function undefinedFunction150(int x) returns int {
    return missingFunction150(x); // @error
}

function undefinedVariable150() returns int {
    int y = missing150; // @error
    return y + undefinedFunction150(1);
}

function undefinedType150(Missing150 x) returns int { // @error // @warn
    return undefinedVariable150();
}

function run150() returns int => undefinedVariable150();

function undefinedFunction151(int x) returns int {
    return missingFunction151(x); // @error
}

function undefinedVariable151() returns int {
    int y = missing151; // @error
    return y + undefinedFunction151(1);
}

function undefinedType151(Missing151 x) returns int { // @error // @warn
    return undefinedVariable151();
}

function run151() returns int => undefinedVariable151();

function undefinedFunction152(int x) returns int {
    return missingFunction152(x); // @error
}

function undefinedVariable152() returns int {
    int y = missing152; // @error
    return y + undefinedFunction152(1);
}

function undefinedType152(Missing152 x) returns int { // @error // @warn
    return undefinedVariable152();
}

function run152() returns int => undefinedVariable152();

function undefinedFunction153(int x) returns int {
    return missingFunction153(x); // @error
}

function undefinedVariable153() returns int {
    int y = missing153; // @error
    return y + undefinedFunction153(1);
}

function undefinedType153(Missing153 x) returns int { // @error // @warn
    return undefinedVariable153();
}

function run153() returns int => undefinedVariable153();

function undefinedFunction154(int x) returns int {
    return missingFunction154(x); // @error
}

function undefinedVariable154() returns int {
    int y = missing154; // @error
    return y + undefinedFunction154(1);
}

function undefinedType154(Missing154 x) returns int { // @error // @warn
    return undefinedVariable154();
}

function run154() returns int => undefinedVariable154();

function undefinedFunction155(int x) returns int {
    return missingFunction155(x); // @error
}

function undefinedVariable155() returns int {
    int y = missing155; // @error
    return y + undefinedFunction155(1);
}

function undefinedType155(Missing155 x) returns int { // @error // @warn
    return undefinedVariable155();
}

function run155() returns int => undefinedVariable155();

function undefinedFunction156(int x) returns int {
    return missingFunction156(x); // @error
}

function undefinedVariable156() returns int {
    int y = missing156; // @error
    return y + undefinedFunction156(1);
}

function undefinedType156(Missing156 x) returns int { // @error // @warn
    return undefinedVariable156();
}

function run156() returns int => undefinedVariable156();

function undefinedFunction157(int x) returns int {
    return missingFunction157(x); // @error
}

function undefinedVariable157() returns int {
    int y = missing157; // @error
    return y + undefinedFunction157(1);
}

function undefinedType157(Missing157 x) returns int { // @error // @warn
    return undefinedVariable157();
}

function run157() returns int => undefinedVariable157();

function undefinedFunction158(int x) returns int {
    return missingFunction158(x); // @error
}

function undefinedVariable158() returns int {
    int y = missing158; // @error
    return y + undefinedFunction158(1);
}

function undefinedType158(Missing158 x) returns int { // @error // @warn
    return undefinedVariable158();
}

function run158() returns int => undefinedVariable158();

function undefinedFunction159(int x) returns int {
    return missingFunction159(x); // @error
}

function undefinedVariable159() returns int {
    int y = missing159; // @error
    return y + undefinedFunction159(1);
}

function undefinedType159(Missing159 x) returns int { // @error // @warn
    return undefinedVariable159();
}

function run159() returns int => undefinedVariable159();

function undefinedFunction160(int x) returns int {
    return missingFunction160(x); // @error
}

function undefinedVariable160() returns int {
    int y = missing160; // @error
    return y + undefinedFunction160(1);
}

function undefinedType160(Missing160 x) returns int { // @error // @warn
    return undefinedVariable160();
}

function run160() returns int => undefinedVariable160();

function undefinedFunction161(int x) returns int {
    return missingFunction161(x); // @error
}

function undefinedVariable161() returns int {
    int y = missing161; // @error
    return y + undefinedFunction161(1);
}

function undefinedType161(Missing161 x) returns int { // @error // @warn
    return undefinedVariable161();
}

function run161() returns int => undefinedVariable161();

function undefinedFunction162(int x) returns int {
    return missingFunction162(x); // @error
}

function undefinedVariable162() returns int {
    int y = missing162; // @error
    return y + undefinedFunction162(1);
}

function undefinedType162(Missing162 x) returns int { // @error // @warn
    return undefinedVariable162();
}

function run162() returns int => undefinedVariable162();

function undefinedFunction163(int x) returns int {
    return missingFunction163(x); // @error
}

function undefinedVariable163() returns int {
    int y = missing163; // @error
    return y + undefinedFunction163(1);
}

function undefinedType163(Missing163 x) returns int { // @error // @warn
    return undefinedVariable163();
}

function run163() returns int => undefinedVariable163();

function undefinedFunction164(int x) returns int {
    return missingFunction164(x); // @error
}

function undefinedVariable164() returns int {
    int y = missing164; // @error
    return y + undefinedFunction164(1);
}

function undefinedType164(Missing164 x) returns int { // @error // @warn
    return undefinedVariable164();
}

function run164() returns int => undefinedVariable164();

function undefinedFunction165(int x) returns int {
    return missingFunction165(x); // @error
}

function undefinedVariable165() returns int {
    int y = missing165; // @error
    return y + undefinedFunction165(1);
}

function undefinedType165(Missing165 x) returns int { // @error // @warn
    return undefinedVariable165();
}

function run165() returns int => undefinedVariable165();

function undefinedFunction166(int x) returns int {
    return missingFunction166(x); // @error
}

function undefinedVariable166() returns int {
    int y = missing166; // @error
    return y + undefinedFunction166(1);
}

function undefinedType166(Missing166 x) returns int { // @error // @warn
    return undefinedVariable166();
}

function run166() returns int => undefinedVariable166();

function undefinedFunction167(int x) returns int {
    return missingFunction167(x); // @error
}

function undefinedVariable167() returns int {
    int y = missing167; // @error
    return y + undefinedFunction167(1);
}

function undefinedType167(Missing167 x) returns int { // @error // @warn
    return undefinedVariable167();
}

function run167() returns int => undefinedVariable167();

function undefinedFunction168(int x) returns int {
    return missingFunction168(x); // @error
}

function undefinedVariable168() returns int {
    int y = missing168; // @error
    return y + undefinedFunction168(1);
}

function undefinedType168(Missing168 x) returns int { // @error // @warn
    return undefinedVariable168();
}

function run168() returns int => undefinedVariable168();

function undefinedFunction169(int x) returns int {
    return missingFunction169(x); // @error
}

function undefinedVariable169() returns int {
    int y = missing169; // @error
    return y + undefinedFunction169(1);
}

function undefinedType169(Missing169 x) returns int { // @error // @warn
    return undefinedVariable169();
}

function run169() returns int => undefinedVariable169();

function undefinedFunction170(int x) returns int {
    return missingFunction170(x); // @error
}

function undefinedVariable170() returns int {
    int y = missing170; // @error
    return y + undefinedFunction170(1);
}

function undefinedType170(Missing170 x) returns int { // @error // @warn
    return undefinedVariable170();
}

function run170() returns int => undefinedVariable170();

function undefinedFunction171(int x) returns int {
    return missingFunction171(x); // @error
}

function undefinedVariable171() returns int {
    int y = missing171; // @error
    return y + undefinedFunction171(1);
}

function undefinedType171(Missing171 x) returns int { // @error // @warn
    return undefinedVariable171();
}

function run171() returns int => undefinedVariable171();

function undefinedFunction172(int x) returns int {
    return missingFunction172(x); // @error
}

function undefinedVariable172() returns int {
    int y = missing172; // @error
    return y + undefinedFunction172(1);
}

function undefinedType172(Missing172 x) returns int { // @error // @warn
    return undefinedVariable172();
}

function run172() returns int => undefinedVariable172();

function undefinedFunction173(int x) returns int {
    return missingFunction173(x); // @error
}

function undefinedVariable173() returns int {
    int y = missing173; // @error
    return y + undefinedFunction173(1);
}

function undefinedType173(Missing173 x) returns int { // @error // @warn
    return undefinedVariable173();
}

function run173() returns int => undefinedVariable173();

function undefinedFunction174(int x) returns int {
    return missingFunction174(x); // @error
}

function undefinedVariable174() returns int {
    int y = missing174; // @error
    return y + undefinedFunction174(1);
}

function undefinedType174(Missing174 x) returns int { // @error // @warn
    return undefinedVariable174();
}

function run174() returns int => undefinedVariable174();

function undefinedFunction175(int x) returns int {
    return missingFunction175(x); // @error
}

function undefinedVariable175() returns int {
    int y = missing175; // @error
    return y + undefinedFunction175(1);
}

function undefinedType175(Missing175 x) returns int { // @error // @warn
    return undefinedVariable175();
}

function run175() returns int => undefinedVariable175();

function undefinedFunction176(int x) returns int {
    return missingFunction176(x); // @error
}

function undefinedVariable176() returns int {
    int y = missing176; // @error
    return y + undefinedFunction176(1);
}

function undefinedType176(Missing176 x) returns int { // @error // @warn
    return undefinedVariable176();
}

function run176() returns int => undefinedVariable176();

function undefinedFunction177(int x) returns int {
    return missingFunction177(x); // @error
}

function undefinedVariable177() returns int {
    int y = missing177; // @error
    return y + undefinedFunction177(1);
}

function undefinedType177(Missing177 x) returns int { // @error // @warn
    return undefinedVariable177();
}

function run177() returns int => undefinedVariable177();

function undefinedFunction178(int x) returns int {
    return missingFunction178(x); // @error
}

function undefinedVariable178() returns int {
    int y = missing178; // @error
    return y + undefinedFunction178(1);
}

function undefinedType178(Missing178 x) returns int { // @error // @warn
    return undefinedVariable178();
}

function run178() returns int => undefinedVariable178();

function undefinedFunction179(int x) returns int {
    return missingFunction179(x); // @error
}

function undefinedVariable179() returns int {
    int y = missing179; // @error
    return y + undefinedFunction179(1);
}

function undefinedType179(Missing179 x) returns int { // @error // @warn
    return undefinedVariable179();
}

function run179() returns int => undefinedVariable179();

function undefinedFunction180(int x) returns int {
    return missingFunction180(x); // @error
}

function undefinedVariable180() returns int {
    int y = missing180; // @error
    return y + undefinedFunction180(1);
}

function undefinedType180(Missing180 x) returns int { // @error // @warn
    return undefinedVariable180();
}

function run180() returns int => undefinedVariable180();

function undefinedFunction181(int x) returns int {
    return missingFunction181(x); // @error
}

function undefinedVariable181() returns int {
    int y = missing181; // @error
    return y + undefinedFunction181(1);
}

function undefinedType181(Missing181 x) returns int { // @error // @warn
    return undefinedVariable181();
}

function run181() returns int => undefinedVariable181();

function undefinedFunction182(int x) returns int {
    return missingFunction182(x); // @error
}

function undefinedVariable182() returns int {
    int y = missing182; // @error
    return y + undefinedFunction182(1);
}

function undefinedType182(Missing182 x) returns int { // @error // @warn
    return undefinedVariable182();
}

function run182() returns int => undefinedVariable182();

function undefinedFunction183(int x) returns int {
    return missingFunction183(x); // @error
}

function undefinedVariable183() returns int {
    int y = missing183; // @error
    return y + undefinedFunction183(1);
}

function undefinedType183(Missing183 x) returns int { // @error // @warn
    return undefinedVariable183();
}

function run183() returns int => undefinedVariable183();

function undefinedFunction184(int x) returns int {
    return missingFunction184(x); // @error
}

function undefinedVariable184() returns int {
    int y = missing184; // @error
    return y + undefinedFunction184(1);
}

function undefinedType184(Missing184 x) returns int { // @error // @warn
    return undefinedVariable184();
}

function run184() returns int => undefinedVariable184();

function undefinedFunction185(int x) returns int {
    return missingFunction185(x); // @error
}

function undefinedVariable185() returns int {
    int y = missing185; // @error
    return y + undefinedFunction185(1);
}

function undefinedType185(Missing185 x) returns int { // @error // @warn
    return undefinedVariable185();
}

function run185() returns int => undefinedVariable185();

function undefinedFunction186(int x) returns int {
    return missingFunction186(x); // @error
}

function undefinedVariable186() returns int {
    int y = missing186; // @error
    return y + undefinedFunction186(1);
}

function undefinedType186(Missing186 x) returns int { // @error // @warn
    return undefinedVariable186();
}

function run186() returns int => undefinedVariable186();

function undefinedFunction187(int x) returns int {
    return missingFunction187(x); // @error
}

function undefinedVariable187() returns int {
    int y = missing187; // @error
    return y + undefinedFunction187(1);
}

function undefinedType187(Missing187 x) returns int { // @error // @warn
    return undefinedVariable187();
}

function run187() returns int => undefinedVariable187();

function undefinedFunction188(int x) returns int {
    return missingFunction188(x); // @error
}

function undefinedVariable188() returns int {
    int y = missing188; // @error
    return y + undefinedFunction188(1);
}

function undefinedType188(Missing188 x) returns int { // @error // @warn
    return undefinedVariable188();
}

function run188() returns int => undefinedVariable188();

function undefinedFunction189(int x) returns int {
    return missingFunction189(x); // @error
}

function undefinedVariable189() returns int {
    int y = missing189; // @error
    return y + undefinedFunction189(1);
}

function undefinedType189(Missing189 x) returns int { // @error // @warn
    return undefinedVariable189();
}

function run189() returns int => undefinedVariable189();

function undefinedFunction190(int x) returns int {
    return missingFunction190(x); // @error
}

function undefinedVariable190() returns int {
    int y = missing190; // @error
    return y + undefinedFunction190(1);
}

function undefinedType190(Missing190 x) returns int { // @error // @warn
    return undefinedVariable190();
}

function run190() returns int => undefinedVariable190();

function undefinedFunction191(int x) returns int {
    return missingFunction191(x); // @error
}

function undefinedVariable191() returns int {
    int y = missing191; // @error
    return y + undefinedFunction191(1);
}

function undefinedType191(Missing191 x) returns int { // @error // @warn
    return undefinedVariable191();
}

function run191() returns int => undefinedVariable191();

function undefinedFunction192(int x) returns int {
    return missingFunction192(x); // @error
}

function undefinedVariable192() returns int {
    int y = missing192; // @error
    return y + undefinedFunction192(1);
}

function undefinedType192(Missing192 x) returns int { // @error // @warn
    return undefinedVariable192();
}

function run192() returns int => undefinedVariable192();

function undefinedFunction193(int x) returns int {
    return missingFunction193(x); // @error
}

function undefinedVariable193() returns int {
    int y = missing193; // @error
    return y + undefinedFunction193(1);
}

function undefinedType193(Missing193 x) returns int { // @error // @warn
    return undefinedVariable193();
}

function run193() returns int => undefinedVariable193();

function undefinedFunction194(int x) returns int {
    return missingFunction194(x); // @error
}

function undefinedVariable194() returns int {
    int y = missing194; // @error
    return y + undefinedFunction194(1);
}

function undefinedType194(Missing194 x) returns int { // @error // @warn
    return undefinedVariable194();
}

function run194() returns int => undefinedVariable194();

function undefinedFunction195(int x) returns int {
    return missingFunction195(x); // @error
}

function undefinedVariable195() returns int {
    int y = missing195; // @error
    return y + undefinedFunction195(1);
}

function undefinedType195(Missing195 x) returns int { // @error // @warn
    return undefinedVariable195();
}

function run195() returns int => undefinedVariable195();

function undefinedFunction196(int x) returns int {
    return missingFunction196(x); // @error
}

function undefinedVariable196() returns int {
    int y = missing196; // @error
    return y + undefinedFunction196(1);
}

function undefinedType196(Missing196 x) returns int { // @error // @warn
    return undefinedVariable196();
}

function run196() returns int => undefinedVariable196();

function undefinedFunction197(int x) returns int {
    return missingFunction197(x); // @error
}

function undefinedVariable197() returns int {
    int y = missing197; // @error
    return y + undefinedFunction197(1);
}

function undefinedType197(Missing197 x) returns int { // @error // @warn
    return undefinedVariable197();
}

function run197() returns int => undefinedVariable197();

function undefinedFunction198(int x) returns int {
    return missingFunction198(x); // @error
}

function undefinedVariable198() returns int {
    int y = missing198; // @error
    return y + undefinedFunction198(1);
}

function undefinedType198(Missing198 x) returns int { // @error // @warn
    return undefinedVariable198();
}

function run198() returns int => undefinedVariable198();

function undefinedFunction199(int x) returns int {
    return missingFunction199(x); // @error
}

function undefinedVariable199() returns int {
    int y = missing199; // @error
    return y + undefinedFunction199(1);
}

function undefinedType199(Missing199 x) returns int { // @error // @warn
    return undefinedVariable199();
}

function run199() returns int => undefinedVariable199();

function undefinedFunction200(int x) returns int {
    return missingFunction200(x); // @error
}

function undefinedVariable200() returns int {
    int y = missing200; // @error
    return y + undefinedFunction200(1);
}

function undefinedType200(Missing200 x) returns int { // @error // @warn
    return undefinedVariable200();
}

function run200() returns int => undefinedVariable200();

function undefinedFunction201(int x) returns int {
    return missingFunction201(x); // @error
}

function undefinedVariable201() returns int {
    int y = missing201; // @error
    return y + undefinedFunction201(1);
}

function undefinedType201(Missing201 x) returns int { // @error // @warn
    return undefinedVariable201();
}

function run201() returns int => undefinedVariable201();

function undefinedFunction202(int x) returns int {
    return missingFunction202(x); // @error
}

function undefinedVariable202() returns int {
    int y = missing202; // @error
    return y + undefinedFunction202(1);
}

function undefinedType202(Missing202 x) returns int { // @error // @warn
    return undefinedVariable202();
}

function run202() returns int => undefinedVariable202();

function undefinedFunction203(int x) returns int {
    return missingFunction203(x); // @error
}

function undefinedVariable203() returns int {
    int y = missing203; // @error
    return y + undefinedFunction203(1);
}

function undefinedType203(Missing203 x) returns int { // @error // @warn
    return undefinedVariable203();
}

function run203() returns int => undefinedVariable203();

function undefinedFunction204(int x) returns int {
    return missingFunction204(x); // @error
}

function undefinedVariable204() returns int {
    int y = missing204; // @error
    return y + undefinedFunction204(1);
}

function undefinedType204(Missing204 x) returns int { // @error // @warn
    return undefinedVariable204();
}

function run204() returns int => undefinedVariable204();

function undefinedFunction205(int x) returns int {
    return missingFunction205(x); // @error
}

function undefinedVariable205() returns int {
    int y = missing205; // @error
    return y + undefinedFunction205(1);
}

function undefinedType205(Missing205 x) returns int { // @error // @warn
    return undefinedVariable205();
}

function run205() returns int => undefinedVariable205();

function undefinedFunction206(int x) returns int {
    return missingFunction206(x); // @error
}

function undefinedVariable206() returns int {
    int y = missing206; // @error
    return y + undefinedFunction206(1);
}

function undefinedType206(Missing206 x) returns int { // @error // @warn
    return undefinedVariable206();
}

function run206() returns int => undefinedVariable206();

function undefinedFunction207(int x) returns int {
    return missingFunction207(x); // @error
}

function undefinedVariable207() returns int {
    int y = missing207; // @error
    return y + undefinedFunction207(1);
}

function undefinedType207(Missing207 x) returns int { // @error // @warn
    return undefinedVariable207();
}

function run207() returns int => undefinedVariable207();

function undefinedFunction208(int x) returns int {
    return missingFunction208(x); // @error
}

function undefinedVariable208() returns int {
    int y = missing208; // @error
    return y + undefinedFunction208(1);
}

function undefinedType208(Missing208 x) returns int { // @error // @warn
    return undefinedVariable208();
}

function run208() returns int => undefinedVariable208();

function undefinedFunction209(int x) returns int {
    return missingFunction209(x); // @error
}

function undefinedVariable209() returns int {
    int y = missing209; // @error
    return y + undefinedFunction209(1);
}

function undefinedType209(Missing209 x) returns int { // @error // @warn
    return undefinedVariable209();
}

function run209() returns int => undefinedVariable209();

function undefinedFunction210(int x) returns int {
    return missingFunction210(x); // @error
}

function undefinedVariable210() returns int {
    int y = missing210; // @error
    return y + undefinedFunction210(1);
}

function undefinedType210(Missing210 x) returns int { // @error // @warn
    return undefinedVariable210();
}

function run210() returns int => undefinedVariable210();

function undefinedFunction211(int x) returns int {
    return missingFunction211(x); // @error
}

function undefinedVariable211() returns int {
    int y = missing211; // @error
    return y + undefinedFunction211(1);
}

function undefinedType211(Missing211 x) returns int { // @error // @warn
    return undefinedVariable211();
}

function run211() returns int => undefinedVariable211();

function undefinedFunction212(int x) returns int {
    return missingFunction212(x); // @error
}

function undefinedVariable212() returns int {
    int y = missing212; // @error
    return y + undefinedFunction212(1);
}

function undefinedType212(Missing212 x) returns int { // @error // @warn
    return undefinedVariable212();
}

function run212() returns int => undefinedVariable212();

function undefinedFunction213(int x) returns int {
    return missingFunction213(x); // @error
}

function undefinedVariable213() returns int {
    int y = missing213; // @error
    return y + undefinedFunction213(1);
}

function undefinedType213(Missing213 x) returns int { // @error // @warn
    return undefinedVariable213();
}

function run213() returns int => undefinedVariable213();

function undefinedFunction214(int x) returns int {
    return missingFunction214(x); // @error
}

function undefinedVariable214() returns int {
    int y = missing214; // @error
    return y + undefinedFunction214(1);
}

function undefinedType214(Missing214 x) returns int { // @error // @warn
    return undefinedVariable214();
}

function run214() returns int => undefinedVariable214();

function undefinedFunction215(int x) returns int {
    return missingFunction215(x); // @error
}

function undefinedVariable215() returns int {
    int y = missing215; // @error
    return y + undefinedFunction215(1);
}

function undefinedType215(Missing215 x) returns int { // @error // @warn
    return undefinedVariable215();
}

function run215() returns int => undefinedVariable215();

function undefinedFunction216(int x) returns int {
    return missingFunction216(x); // @error
}

function undefinedVariable216() returns int {
    int y = missing216; // @error
    return y + undefinedFunction216(1);
}

function undefinedType216(Missing216 x) returns int { // @error // @warn
    return undefinedVariable216();
}

function run216() returns int => undefinedVariable216();

function undefinedFunction217(int x) returns int {
    return missingFunction217(x); // @error
}

function undefinedVariable217() returns int {
    int y = missing217; // @error
    return y + undefinedFunction217(1);
}

function undefinedType217(Missing217 x) returns int { // @error // @warn
    return undefinedVariable217();
}

function run217() returns int => undefinedVariable217();

function undefinedFunction218(int x) returns int {
    return missingFunction218(x); // @error
}

function undefinedVariable218() returns int {
    int y = missing218; // @error
    return y + undefinedFunction218(1);
}

function undefinedType218(Missing218 x) returns int { // @error // @warn
    return undefinedVariable218();
}

function run218() returns int => undefinedVariable218();

function undefinedFunction219(int x) returns int {
    return missingFunction219(x); // @error
}

function undefinedVariable219() returns int {
    int y = missing219; // @error
    return y + undefinedFunction219(1);
}

function undefinedType219(Missing219 x) returns int { // @error // @warn
    return undefinedVariable219();
}

function run219() returns int => undefinedVariable219();

function undefinedFunction220(int x) returns int {
    return missingFunction220(x); // @error
}

function undefinedVariable220() returns int {
    int y = missing220; // @error
    return y + undefinedFunction220(1);
}

function undefinedType220(Missing220 x) returns int { // @error // @warn
    return undefinedVariable220();
}

function run220() returns int => undefinedVariable220();

function undefinedFunction221(int x) returns int {
    return missingFunction221(x); // @error
}

function undefinedVariable221() returns int {
    int y = missing221; // @error
    return y + undefinedFunction221(1);
}

function undefinedType221(Missing221 x) returns int { // @error // @warn
    return undefinedVariable221();
}

function run221() returns int => undefinedVariable221();

function undefinedFunction222(int x) returns int {
    return missingFunction222(x); // @error
}

function undefinedVariable222() returns int {
    int y = missing222; // @error
    return y + undefinedFunction222(1);
}

function undefinedType222(Missing222 x) returns int { // @error // @warn
    return undefinedVariable222();
}

function run222() returns int => undefinedVariable222();

function undefinedFunction223(int x) returns int {
    return missingFunction223(x); // @error
}

function undefinedVariable223() returns int {
    int y = missing223; // @error
    return y + undefinedFunction223(1);
}

function undefinedType223(Missing223 x) returns int { // @error // @warn
    return undefinedVariable223();
}

function run223() returns int => undefinedVariable223();

function undefinedFunction224(int x) returns int {
    return missingFunction224(x); // @error
}

function undefinedVariable224() returns int {
    int y = missing224; // @error
    return y + undefinedFunction224(1);
}

function undefinedType224(Missing224 x) returns int { // @error // @warn
    return undefinedVariable224();
}

function run224() returns int => undefinedVariable224();

function undefinedFunction225(int x) returns int {
    return missingFunction225(x); // @error
}

function undefinedVariable225() returns int {
    int y = missing225; // @error
    return y + undefinedFunction225(1);
}

function undefinedType225(Missing225 x) returns int { // @error // @warn
    return undefinedVariable225();
}

function run225() returns int => undefinedVariable225();

function undefinedFunction226(int x) returns int {
    return missingFunction226(x); // @error
}

function undefinedVariable226() returns int {
    int y = missing226; // @error
    return y + undefinedFunction226(1);
}

function undefinedType226(Missing226 x) returns int { // @error // @warn
    return undefinedVariable226();
}

function run226() returns int => undefinedVariable226();

function undefinedFunction227(int x) returns int {
    return missingFunction227(x); // @error
}

function undefinedVariable227() returns int {
    int y = missing227; // @error
    return y + undefinedFunction227(1);
}

function undefinedType227(Missing227 x) returns int { // @error // @warn
    return undefinedVariable227();
}

function run227() returns int => undefinedVariable227();

function undefinedFunction228(int x) returns int {
    return missingFunction228(x); // @error
}

function undefinedVariable228() returns int {
    int y = missing228; // @error
    return y + undefinedFunction228(1);
}

function undefinedType228(Missing228 x) returns int { // @error // @warn
    return undefinedVariable228();
}

function run228() returns int => undefinedVariable228();

function undefinedFunction229(int x) returns int {
    return missingFunction229(x); // @error
}

function undefinedVariable229() returns int {
    int y = missing229; // @error
    return y + undefinedFunction229(1);
}

function undefinedType229(Missing229 x) returns int { // @error // @warn
    return undefinedVariable229();
}

function run229() returns int => undefinedVariable229();

function undefinedFunction230(int x) returns int {
    return missingFunction230(x); // @error
}

function undefinedVariable230() returns int {
    int y = missing230; // @error
    return y + undefinedFunction230(1);
}

function undefinedType230(Missing230 x) returns int { // @error // @warn
    return undefinedVariable230();
}

function run230() returns int => undefinedVariable230();

function undefinedFunction231(int x) returns int {
    return missingFunction231(x); // @error
}

function undefinedVariable231() returns int {
    int y = missing231; // @error
    return y + undefinedFunction231(1);
}

function undefinedType231(Missing231 x) returns int { // @error // @warn
    return undefinedVariable231();
}

function run231() returns int => undefinedVariable231();

function undefinedFunction232(int x) returns int {
    return missingFunction232(x); // @error
}

function undefinedVariable232() returns int {
    int y = missing232; // @error
    return y + undefinedFunction232(1);
}

function undefinedType232(Missing232 x) returns int { // @error // @warn
    return undefinedVariable232();
}

function run232() returns int => undefinedVariable232();

function undefinedFunction233(int x) returns int {
    return missingFunction233(x); // @error
}

function undefinedVariable233() returns int {
    int y = missing233; // @error
    return y + undefinedFunction233(1);
}

function undefinedType233(Missing233 x) returns int { // @error // @warn
    return undefinedVariable233();
}

function run233() returns int => undefinedVariable233();

function undefinedFunction234(int x) returns int {
    return missingFunction234(x); // @error
}

function undefinedVariable234() returns int {
    int y = missing234; // @error
    return y + undefinedFunction234(1);
}

function undefinedType234(Missing234 x) returns int { // @error // @warn
    return undefinedVariable234();
}

function run234() returns int => undefinedVariable234();

function undefinedFunction235(int x) returns int {
    return missingFunction235(x); // @error
}

function undefinedVariable235() returns int {
    int y = missing235; // @error
    return y + undefinedFunction235(1);
}

function undefinedType235(Missing235 x) returns int { // @error // @warn
    return undefinedVariable235();
}

function run235() returns int => undefinedVariable235();

function undefinedFunction236(int x) returns int {
    return missingFunction236(x); // @error
}

function undefinedVariable236() returns int {
    int y = missing236; // @error
    return y + undefinedFunction236(1);
}

function undefinedType236(Missing236 x) returns int { // @error // @warn
    return undefinedVariable236();
}

function run236() returns int => undefinedVariable236();

function undefinedFunction237(int x) returns int {
    return missingFunction237(x); // @error
}

function undefinedVariable237() returns int {
    int y = missing237; // @error
    return y + undefinedFunction237(1);
}

function undefinedType237(Missing237 x) returns int { // @error // @warn
    return undefinedVariable237();
}

function run237() returns int => undefinedVariable237();

function undefinedFunction238(int x) returns int {
    return missingFunction238(x); // @error
}

function undefinedVariable238() returns int {
    int y = missing238; // @error
    return y + undefinedFunction238(1);
}

function undefinedType238(Missing238 x) returns int { // @error // @warn
    return undefinedVariable238();
}

function run238() returns int => undefinedVariable238();

function undefinedFunction239(int x) returns int {
    return missingFunction239(x); // @error
}

function undefinedVariable239() returns int {
    int y = missing239; // @error
    return y + undefinedFunction239(1);
}

function undefinedType239(Missing239 x) returns int { // @error // @warn
    return undefinedVariable239();
}

function run239() returns int => undefinedVariable239();

function undefinedFunction240(int x) returns int {
    return missingFunction240(x); // @error
}

function undefinedVariable240() returns int {
    int y = missing240; // @error
    return y + undefinedFunction240(1);
}

function undefinedType240(Missing240 x) returns int { // @error // @warn
    return undefinedVariable240();
}

function run240() returns int => undefinedVariable240();

function undefinedFunction241(int x) returns int {
    return missingFunction241(x); // @error
}

function undefinedVariable241() returns int {
    int y = missing241; // @error
    return y + undefinedFunction241(1);
}

function undefinedType241(Missing241 x) returns int { // @error // @warn
    return undefinedVariable241();
}

function run241() returns int => undefinedVariable241();

function undefinedFunction242(int x) returns int {
    return missingFunction242(x); // @error
}

function undefinedVariable242() returns int {
    int y = missing242; // @error
    return y + undefinedFunction242(1);
}

function undefinedType242(Missing242 x) returns int { // @error // @warn
    return undefinedVariable242();
}

function run242() returns int => undefinedVariable242();

function undefinedFunction243(int x) returns int {
    return missingFunction243(x); // @error
}

function undefinedVariable243() returns int {
    int y = missing243; // @error
    return y + undefinedFunction243(1);
}

function undefinedType243(Missing243 x) returns int { // @error // @warn
    return undefinedVariable243();
}

function run243() returns int => undefinedVariable243();

function undefinedFunction244(int x) returns int {
    return missingFunction244(x); // @error
}

function undefinedVariable244() returns int {
    int y = missing244; // @error
    return y + undefinedFunction244(1);
}

function undefinedType244(Missing244 x) returns int { // @error // @warn
    return undefinedVariable244();
}

function run244() returns int => undefinedVariable244();

function undefinedFunction245(int x) returns int {
    return missingFunction245(x); // @error
}

function undefinedVariable245() returns int {
    int y = missing245; // @error
    return y + undefinedFunction245(1);
}

function undefinedType245(Missing245 x) returns int { // @error // @warn
    return undefinedVariable245();
}

function run245() returns int => undefinedVariable245();

function undefinedFunction246(int x) returns int {
    return missingFunction246(x); // @error
}

function undefinedVariable246() returns int {
    int y = missing246; // @error
    return y + undefinedFunction246(1);
}

function undefinedType246(Missing246 x) returns int { // @error // @warn
    return undefinedVariable246();
}

function run246() returns int => undefinedVariable246();

function undefinedFunction247(int x) returns int {
    return missingFunction247(x); // @error
}

function undefinedVariable247() returns int {
    int y = missing247; // @error
    return y + undefinedFunction247(1);
}

function undefinedType247(Missing247 x) returns int { // @error // @warn
    return undefinedVariable247();
}

function run247() returns int => undefinedVariable247();

function undefinedFunction248(int x) returns int {
    return missingFunction248(x); // @error
}

function undefinedVariable248() returns int {
    int y = missing248; // @error
    return y + undefinedFunction248(1);
}

function undefinedType248(Missing248 x) returns int { // @error // @warn
    return undefinedVariable248();
}

function run248() returns int => undefinedVariable248();

function undefinedFunction249(int x) returns int {
    return missingFunction249(x); // @error
}

function undefinedVariable249() returns int {
    int y = missing249; // @error
    return y + undefinedFunction249(1);
}

function undefinedType249(Missing249 x) returns int { // @error // @warn
    return undefinedVariable249();
}

function run249() returns int => undefinedVariable249();

function undefinedFunction250(int x) returns int {
    return missingFunction250(x); // @error
}

function undefinedVariable250() returns int {
    int y = missing250; // @error
    return y + undefinedFunction250(1);
}

function undefinedType250(Missing250 x) returns int { // @error // @warn
    return undefinedVariable250();
}

function run250() returns int => undefinedVariable250();

function undefinedFunction251(int x) returns int {
    return missingFunction251(x); // @error
}

function undefinedVariable251() returns int {
    int y = missing251; // @error
    return y + undefinedFunction251(1);
}

function undefinedType251(Missing251 x) returns int { // @error // @warn
    return undefinedVariable251();
}

function run251() returns int => undefinedVariable251();

function undefinedFunction252(int x) returns int {
    return missingFunction252(x); // @error
}

function undefinedVariable252() returns int {
    int y = missing252; // @error
    return y + undefinedFunction252(1);
}

function undefinedType252(Missing252 x) returns int { // @error // @warn
    return undefinedVariable252();
}

function run252() returns int => undefinedVariable252();

function undefinedFunction253(int x) returns int {
    return missingFunction253(x); // @error
}

function undefinedVariable253() returns int {
    int y = missing253; // @error
    return y + undefinedFunction253(1);
}

function undefinedType253(Missing253 x) returns int { // @error // @warn
    return undefinedVariable253();
}

function run253() returns int => undefinedVariable253();

function undefinedFunction254(int x) returns int {
    return missingFunction254(x); // @error
}

function undefinedVariable254() returns int {
    int y = missing254; // @error
    return y + undefinedFunction254(1);
}

function undefinedType254(Missing254 x) returns int { // @error // @warn
    return undefinedVariable254();
}

function run254() returns int => undefinedVariable254();

function undefinedFunction255(int x) returns int {
    return missingFunction255(x); // @error
}

function undefinedVariable255() returns int {
    int y = missing255; // @error
    return y + undefinedFunction255(1);
}

function undefinedType255(Missing255 x) returns int { // @error // @warn
    return undefinedVariable255();
}

function run255() returns int => undefinedVariable255();

function undefinedFunction256(int x) returns int {
    return missingFunction256(x); // @error
}

function undefinedVariable256() returns int {
    int y = missing256; // @error
    return y + undefinedFunction256(1);
}

function undefinedType256(Missing256 x) returns int { // @error // @warn
    return undefinedVariable256();
}

function run256() returns int => undefinedVariable256();

function undefinedFunction257(int x) returns int {
    return missingFunction257(x); // @error
}

function undefinedVariable257() returns int {
    int y = missing257; // @error
    return y + undefinedFunction257(1);
}

function undefinedType257(Missing257 x) returns int { // @error // @warn
    return undefinedVariable257();
}

function run257() returns int => undefinedVariable257();

function undefinedFunction258(int x) returns int {
    return missingFunction258(x); // @error
}

function undefinedVariable258() returns int {
    int y = missing258; // @error
    return y + undefinedFunction258(1);
}

function undefinedType258(Missing258 x) returns int { // @error // @warn
    return undefinedVariable258();
}

function run258() returns int => undefinedVariable258();

function undefinedFunction259(int x) returns int {
    return missingFunction259(x); // @error
}

function undefinedVariable259() returns int {
    int y = missing259; // @error
    return y + undefinedFunction259(1);
}

function undefinedType259(Missing259 x) returns int { // @error // @warn
    return undefinedVariable259();
}

function run259() returns int => undefinedVariable259();

function undefinedFunction260(int x) returns int {
    return missingFunction260(x); // @error
}

function undefinedVariable260() returns int {
    int y = missing260; // @error
    return y + undefinedFunction260(1);
}

function undefinedType260(Missing260 x) returns int { // @error // @warn
    return undefinedVariable260();
}

function run260() returns int => undefinedVariable260();

function undefinedFunction261(int x) returns int {
    return missingFunction261(x); // @error
}

function undefinedVariable261() returns int {
    int y = missing261; // @error
    return y + undefinedFunction261(1);
}

function undefinedType261(Missing261 x) returns int { // @error // @warn
    return undefinedVariable261();
}

function run261() returns int => undefinedVariable261();

function undefinedFunction262(int x) returns int {
    return missingFunction262(x); // @error
}

function undefinedVariable262() returns int {
    int y = missing262; // @error
    return y + undefinedFunction262(1);
}

function undefinedType262(Missing262 x) returns int { // @error // @warn
    return undefinedVariable262();
}

function run262() returns int => undefinedVariable262();

function undefinedFunction263(int x) returns int {
    return missingFunction263(x); // @error
}

function undefinedVariable263() returns int {
    int y = missing263; // @error
    return y + undefinedFunction263(1);
}

function undefinedType263(Missing263 x) returns int { // @error // @warn
    return undefinedVariable263();
}

function run263() returns int => undefinedVariable263();

function undefinedFunction264(int x) returns int {
    return missingFunction264(x); // @error
}

function undefinedVariable264() returns int {
    int y = missing264; // @error
    return y + undefinedFunction264(1);
}

function undefinedType264(Missing264 x) returns int { // @error // @warn
    return undefinedVariable264();
}

function run264() returns int => undefinedVariable264();

function undefinedFunction265(int x) returns int {
    return missingFunction265(x); // @error
}

function undefinedVariable265() returns int {
    int y = missing265; // @error
    return y + undefinedFunction265(1);
}

function undefinedType265(Missing265 x) returns int { // @error // @warn
    return undefinedVariable265();
}

function run265() returns int => undefinedVariable265();

function undefinedFunction266(int x) returns int {
    return missingFunction266(x); // @error
}

function undefinedVariable266() returns int {
    int y = missing266; // @error
    return y + undefinedFunction266(1);
}

function undefinedType266(Missing266 x) returns int { // @error // @warn
    return undefinedVariable266();
}

function run266() returns int => undefinedVariable266();

function undefinedFunction267(int x) returns int {
    return missingFunction267(x); // @error
}

function undefinedVariable267() returns int {
    int y = missing267; // @error
    return y + undefinedFunction267(1);
}

function undefinedType267(Missing267 x) returns int { // @error // @warn
    return undefinedVariable267();
}

function run267() returns int => undefinedVariable267();

function undefinedFunction268(int x) returns int {
    return missingFunction268(x); // @error
}

function undefinedVariable268() returns int {
    int y = missing268; // @error
    return y + undefinedFunction268(1);
}

function undefinedType268(Missing268 x) returns int { // @error // @warn
    return undefinedVariable268();
}

function run268() returns int => undefinedVariable268();

function undefinedFunction269(int x) returns int {
    return missingFunction269(x); // @error
}

function undefinedVariable269() returns int {
    int y = missing269; // @error
    return y + undefinedFunction269(1);
}

function undefinedType269(Missing269 x) returns int { // @error // @warn
    return undefinedVariable269();
}

function run269() returns int => undefinedVariable269();

function undefinedFunction270(int x) returns int {
    return missingFunction270(x); // @error
}

function undefinedVariable270() returns int {
    int y = missing270; // @error
    return y + undefinedFunction270(1);
}

function undefinedType270(Missing270 x) returns int { // @error // @warn
    return undefinedVariable270();
}

function run270() returns int => undefinedVariable270();

function undefinedFunction271(int x) returns int {
    return missingFunction271(x); // @error
}

function undefinedVariable271() returns int {
    int y = missing271; // @error
    return y + undefinedFunction271(1);
}

function undefinedType271(Missing271 x) returns int { // @error // @warn
    return undefinedVariable271();
}

function run271() returns int => undefinedVariable271();

function undefinedFunction272(int x) returns int {
    return missingFunction272(x); // @error
}

function undefinedVariable272() returns int {
    int y = missing272; // @error
    return y + undefinedFunction272(1);
}

function undefinedType272(Missing272 x) returns int { // @error // @warn
    return undefinedVariable272();
}

function run272() returns int => undefinedVariable272();

function undefinedFunction273(int x) returns int {
    return missingFunction273(x); // @error
}

function undefinedVariable273() returns int {
    int y = missing273; // @error
    return y + undefinedFunction273(1);
}

function undefinedType273(Missing273 x) returns int { // @error // @warn
    return undefinedVariable273();
}

function run273() returns int => undefinedVariable273();

function undefinedFunction274(int x) returns int {
    return missingFunction274(x); // @error
}

function undefinedVariable274() returns int {
    int y = missing274; // @error
    return y + undefinedFunction274(1);
}

function undefinedType274(Missing274 x) returns int { // @error // @warn
    return undefinedVariable274();
}

function run274() returns int => undefinedVariable274();

function undefinedFunction275(int x) returns int {
    return missingFunction275(x); // @error
}

function undefinedVariable275() returns int {
    int y = missing275; // @error
    return y + undefinedFunction275(1);
}

function undefinedType275(Missing275 x) returns int { // @error // @warn
    return undefinedVariable275();
}

function run275() returns int => undefinedVariable275();

function undefinedFunction276(int x) returns int {
    return missingFunction276(x); // @error
}

function undefinedVariable276() returns int {
    int y = missing276; // @error
    return y + undefinedFunction276(1);
}

function undefinedType276(Missing276 x) returns int { // @error // @warn
    return undefinedVariable276();
}

function run276() returns int => undefinedVariable276();

function undefinedFunction277(int x) returns int {
    return missingFunction277(x); // @error
}

function undefinedVariable277() returns int {
    int y = missing277; // @error
    return y + undefinedFunction277(1);
}

function undefinedType277(Missing277 x) returns int { // @error // @warn
    return undefinedVariable277();
}

function run277() returns int => undefinedVariable277();

function undefinedFunction278(int x) returns int {
    return missingFunction278(x); // @error
}

function undefinedVariable278() returns int {
    int y = missing278; // @error
    return y + undefinedFunction278(1);
}

function undefinedType278(Missing278 x) returns int { // @error // @warn
    return undefinedVariable278();
}

function run278() returns int => undefinedVariable278();

function undefinedFunction279(int x) returns int {
    return missingFunction279(x); // @error
}

function undefinedVariable279() returns int {
    int y = missing279; // @error
    return y + undefinedFunction279(1);
}

function undefinedType279(Missing279 x) returns int { // @error // @warn
    return undefinedVariable279();
}

function run279() returns int => undefinedVariable279();

function undefinedFunction280(int x) returns int {
    return missingFunction280(x); // @error
}

function undefinedVariable280() returns int {
    int y = missing280; // @error
    return y + undefinedFunction280(1);
}

function undefinedType280(Missing280 x) returns int { // @error // @warn
    return undefinedVariable280();
}

function run280() returns int => undefinedVariable280();

function undefinedFunction281(int x) returns int {
    return missingFunction281(x); // @error
}

function undefinedVariable281() returns int {
    int y = missing281; // @error
    return y + undefinedFunction281(1);
}

function undefinedType281(Missing281 x) returns int { // @error // @warn
    return undefinedVariable281();
}

function run281() returns int => undefinedVariable281();

function undefinedFunction282(int x) returns int {
    return missingFunction282(x); // @error
}

function undefinedVariable282() returns int {
    int y = missing282; // @error
    return y + undefinedFunction282(1);
}

function undefinedType282(Missing282 x) returns int { // @error // @warn
    return undefinedVariable282();
}

function run282() returns int => undefinedVariable282();

function undefinedFunction283(int x) returns int {
    return missingFunction283(x); // @error
}

function undefinedVariable283() returns int {
    int y = missing283; // @error
    return y + undefinedFunction283(1);
}

function undefinedType283(Missing283 x) returns int { // @error // @warn
    return undefinedVariable283();
}

function run283() returns int => undefinedVariable283();

function undefinedFunction284(int x) returns int {
    return missingFunction284(x); // @error
}

function undefinedVariable284() returns int {
    int y = missing284; // @error
    return y + undefinedFunction284(1);
}

function undefinedType284(Missing284 x) returns int { // @error // @warn
    return undefinedVariable284();
}

function run284() returns int => undefinedVariable284();

function undefinedFunction285(int x) returns int {
    return missingFunction285(x); // @error
}

function undefinedVariable285() returns int {
    int y = missing285; // @error
    return y + undefinedFunction285(1);
}

function undefinedType285(Missing285 x) returns int { // @error // @warn
    return undefinedVariable285();
}

function run285() returns int => undefinedVariable285();

function undefinedFunction286(int x) returns int {
    return missingFunction286(x); // @error
}

function undefinedVariable286() returns int {
    int y = missing286; // @error
    return y + undefinedFunction286(1);
}

function undefinedType286(Missing286 x) returns int { // @error // @warn
    return undefinedVariable286();
}

function run286() returns int => undefinedVariable286();

function undefinedFunction287(int x) returns int {
    return missingFunction287(x); // @error
}

function undefinedVariable287() returns int {
    int y = missing287; // @error
    return y + undefinedFunction287(1);
}

function undefinedType287(Missing287 x) returns int { // @error // @warn
    return undefinedVariable287();
}

function run287() returns int => undefinedVariable287();

function undefinedFunction288(int x) returns int {
    return missingFunction288(x); // @error
}

function undefinedVariable288() returns int {
    int y = missing288; // @error
    return y + undefinedFunction288(1);
}

function undefinedType288(Missing288 x) returns int { // @error // @warn
    return undefinedVariable288();
}

function run288() returns int => undefinedVariable288();

function undefinedFunction289(int x) returns int {
    return missingFunction289(x); // @error
}

function undefinedVariable289() returns int {
    int y = missing289; // @error
    return y + undefinedFunction289(1);
}

function undefinedType289(Missing289 x) returns int { // @error // @warn
    return undefinedVariable289();
}

function run289() returns int => undefinedVariable289();

function undefinedFunction290(int x) returns int {
    return missingFunction290(x); // @error
}

function undefinedVariable290() returns int {
    int y = missing290; // @error
    return y + undefinedFunction290(1);
}

function undefinedType290(Missing290 x) returns int { // @error // @warn
    return undefinedVariable290();
}

function run290() returns int => undefinedVariable290();

function undefinedFunction291(int x) returns int {
    return missingFunction291(x); // @error
}

function undefinedVariable291() returns int {
    int y = missing291; // @error
    return y + undefinedFunction291(1);
}

function undefinedType291(Missing291 x) returns int { // @error // @warn
    return undefinedVariable291();
}

function run291() returns int => undefinedVariable291();

function undefinedFunction292(int x) returns int {
    return missingFunction292(x); // @error
}

function undefinedVariable292() returns int {
    int y = missing292; // @error
    return y + undefinedFunction292(1);
}

function undefinedType292(Missing292 x) returns int { // @error // @warn
    return undefinedVariable292();
}

function run292() returns int => undefinedVariable292();

function undefinedFunction293(int x) returns int {
    return missingFunction293(x); // @error
}

function undefinedVariable293() returns int {
    int y = missing293; // @error
    return y + undefinedFunction293(1);
}

function undefinedType293(Missing293 x) returns int { // @error // @warn
    return undefinedVariable293();
}

function run293() returns int => undefinedVariable293();

function undefinedFunction294(int x) returns int {
    return missingFunction294(x); // @error
}

function undefinedVariable294() returns int {
    int y = missing294; // @error
    return y + undefinedFunction294(1);
}

function undefinedType294(Missing294 x) returns int { // @error // @warn
    return undefinedVariable294();
}

function run294() returns int => undefinedVariable294();

function undefinedFunction295(int x) returns int {
    return missingFunction295(x); // @error
}

function undefinedVariable295() returns int {
    int y = missing295; // @error
    return y + undefinedFunction295(1);
}

function undefinedType295(Missing295 x) returns int { // @error // @warn
    return undefinedVariable295();
}

function run295() returns int => undefinedVariable295();

function undefinedFunction296(int x) returns int {
    return missingFunction296(x); // @error
}

function undefinedVariable296() returns int {
    int y = missing296; // @error
    return y + undefinedFunction296(1);
}

function undefinedType296(Missing296 x) returns int { // @error // @warn
    return undefinedVariable296();
}

function run296() returns int => undefinedVariable296();

function undefinedFunction297(int x) returns int {
    return missingFunction297(x); // @error
}

function undefinedVariable297() returns int {
    int y = missing297; // @error
    return y + undefinedFunction297(1);
}

function undefinedType297(Missing297 x) returns int { // @error // @warn
    return undefinedVariable297();
}

function run297() returns int => undefinedVariable297();

function undefinedFunction298(int x) returns int {
    return missingFunction298(x); // @error
}

function undefinedVariable298() returns int {
    int y = missing298; // @error
    return y + undefinedFunction298(1);
}

function undefinedType298(Missing298 x) returns int { // @error // @warn
    return undefinedVariable298();
}

function run298() returns int => undefinedVariable298();

function undefinedFunction299(int x) returns int {
    return missingFunction299(x); // @error
}

function undefinedVariable299() returns int {
    int y = missing299; // @error
    return y + undefinedFunction299(1);
}

function undefinedType299(Missing299 x) returns int { // @error // @warn
    return undefinedVariable299();
}

function run299() returns int => undefinedVariable299();

function undefinedFunction300(int x) returns int {
    return missingFunction300(x); // @error
}

function undefinedVariable300() returns int {
    int y = missing300; // @error
    return y + undefinedFunction300(1);
}

function undefinedType300(Missing300 x) returns int { // @error // @warn
    return undefinedVariable300();
}

function run300() returns int => undefinedVariable300();

function undefinedFunction301(int x) returns int {
    return missingFunction301(x); // @error
}

function undefinedVariable301() returns int {
    int y = missing301; // @error
    return y + undefinedFunction301(1);
}

function undefinedType301(Missing301 x) returns int { // @error // @warn
    return undefinedVariable301();
}

function run301() returns int => undefinedVariable301();

function undefinedFunction302(int x) returns int {
    return missingFunction302(x); // @error
}

function undefinedVariable302() returns int {
    int y = missing302; // @error
    return y + undefinedFunction302(1);
}

function undefinedType302(Missing302 x) returns int { // @error // @warn
    return undefinedVariable302();
}

function run302() returns int => undefinedVariable302();

function undefinedFunction303(int x) returns int {
    return missingFunction303(x); // @error
}

function undefinedVariable303() returns int {
    int y = missing303; // @error
    return y + undefinedFunction303(1);
}

function undefinedType303(Missing303 x) returns int { // @error // @warn
    return undefinedVariable303();
}

function run303() returns int => undefinedVariable303();

function undefinedFunction304(int x) returns int {
    return missingFunction304(x); // @error
}

function undefinedVariable304() returns int {
    int y = missing304; // @error
    return y + undefinedFunction304(1);
}

function undefinedType304(Missing304 x) returns int { // @error // @warn
    return undefinedVariable304();
}

function run304() returns int => undefinedVariable304();

function undefinedFunction305(int x) returns int {
    return missingFunction305(x); // @error
}

function undefinedVariable305() returns int {
    int y = missing305; // @error
    return y + undefinedFunction305(1);
}

function undefinedType305(Missing305 x) returns int { // @error // @warn
    return undefinedVariable305();
}

function run305() returns int => undefinedVariable305();

function undefinedFunction306(int x) returns int {
    return missingFunction306(x); // @error
}

function undefinedVariable306() returns int {
    int y = missing306; // @error
    return y + undefinedFunction306(1);
}

function undefinedType306(Missing306 x) returns int { // @error // @warn
    return undefinedVariable306();
}

function run306() returns int => undefinedVariable306();

function undefinedFunction307(int x) returns int {
    return missingFunction307(x); // @error
}

function undefinedVariable307() returns int {
    int y = missing307; // @error
    return y + undefinedFunction307(1);
}

function undefinedType307(Missing307 x) returns int { // @error // @warn
    return undefinedVariable307();
}

function run307() returns int => undefinedVariable307();

function undefinedFunction308(int x) returns int {
    return missingFunction308(x); // @error
}

function undefinedVariable308() returns int {
    int y = missing308; // @error
    return y + undefinedFunction308(1);
}

function undefinedType308(Missing308 x) returns int { // @error // @warn
    return undefinedVariable308();
}

function run308() returns int => undefinedVariable308();

function undefinedFunction309(int x) returns int {
    return missingFunction309(x); // @error
}

function undefinedVariable309() returns int {
    int y = missing309; // @error
    return y + undefinedFunction309(1);
}

function undefinedType309(Missing309 x) returns int { // @error // @warn
    return undefinedVariable309();
}

function run309() returns int => undefinedVariable309();

function undefinedFunction310(int x) returns int {
    return missingFunction310(x); // @error
}

function undefinedVariable310() returns int {
    int y = missing310; // @error
    return y + undefinedFunction310(1);
}

function undefinedType310(Missing310 x) returns int { // @error // @warn
    return undefinedVariable310();
}

function run310() returns int => undefinedVariable310();

function undefinedFunction311(int x) returns int {
    return missingFunction311(x); // @error
}

function undefinedVariable311() returns int {
    int y = missing311; // @error
    return y + undefinedFunction311(1);
}

function undefinedType311(Missing311 x) returns int { // @error // @warn
    return undefinedVariable311();
}

function run311() returns int => undefinedVariable311();

function undefinedFunction312(int x) returns int {
    return missingFunction312(x); // @error
}

function undefinedVariable312() returns int {
    int y = missing312; // @error
    return y + undefinedFunction312(1);
}

function undefinedType312(Missing312 x) returns int { // @error // @warn
    return undefinedVariable312();
}

function run312() returns int => undefinedVariable312();

function undefinedFunction313(int x) returns int {
    return missingFunction313(x); // @error
}

function undefinedVariable313() returns int {
    int y = missing313; // @error
    return y + undefinedFunction313(1);
}

function undefinedType313(Missing313 x) returns int { // @error // @warn
    return undefinedVariable313();
}

function run313() returns int => undefinedVariable313();

function undefinedFunction314(int x) returns int {
    return missingFunction314(x); // @error
}

function undefinedVariable314() returns int {
    int y = missing314; // @error
    return y + undefinedFunction314(1);
}

function undefinedType314(Missing314 x) returns int { // @error // @warn
    return undefinedVariable314();
}

function run314() returns int => undefinedVariable314();

function undefinedFunction315(int x) returns int {
    return missingFunction315(x); // @error
}

function undefinedVariable315() returns int {
    int y = missing315; // @error
    return y + undefinedFunction315(1);
}

function undefinedType315(Missing315 x) returns int { // @error // @warn
    return undefinedVariable315();
}

function run315() returns int => undefinedVariable315();

function undefinedFunction316(int x) returns int {
    return missingFunction316(x); // @error
}

function undefinedVariable316() returns int {
    int y = missing316; // @error
    return y + undefinedFunction316(1);
}

function undefinedType316(Missing316 x) returns int { // @error // @warn
    return undefinedVariable316();
}

function run316() returns int => undefinedVariable316();

function undefinedFunction317(int x) returns int {
    return missingFunction317(x); // @error
}

function undefinedVariable317() returns int {
    int y = missing317; // @error
    return y + undefinedFunction317(1);
}

function undefinedType317(Missing317 x) returns int { // @error // @warn
    return undefinedVariable317();
}

function run317() returns int => undefinedVariable317();

function undefinedFunction318(int x) returns int {
    return missingFunction318(x); // @error
}

function undefinedVariable318() returns int {
    int y = missing318; // @error
    return y + undefinedFunction318(1);
}

function undefinedType318(Missing318 x) returns int { // @error // @warn
    return undefinedVariable318();
}

function run318() returns int => undefinedVariable318();

function undefinedFunction319(int x) returns int {
    return missingFunction319(x); // @error
}

function undefinedVariable319() returns int {
    int y = missing319; // @error
    return y + undefinedFunction319(1);
}

function undefinedType319(Missing319 x) returns int { // @error // @warn
    return undefinedVariable319();
}

function run319() returns int => undefinedVariable319();

function undefinedFunction320(int x) returns int {
    return missingFunction320(x); // @error
}

function undefinedVariable320() returns int {
    int y = missing320; // @error
    return y + undefinedFunction320(1);
}

function undefinedType320(Missing320 x) returns int { // @error // @warn
    return undefinedVariable320();
}

function run320() returns int => undefinedVariable320();

function undefinedFunction321(int x) returns int {
    return missingFunction321(x); // @error
}

function undefinedVariable321() returns int {
    int y = missing321; // @error
    return y + undefinedFunction321(1);
}

function undefinedType321(Missing321 x) returns int { // @error // @warn
    return undefinedVariable321();
}

function run321() returns int => undefinedVariable321();

function undefinedFunction322(int x) returns int {
    return missingFunction322(x); // @error
}

function undefinedVariable322() returns int {
    int y = missing322; // @error
    return y + undefinedFunction322(1);
}

function undefinedType322(Missing322 x) returns int { // @error // @warn
    return undefinedVariable322();
}

function run322() returns int => undefinedVariable322();

function undefinedFunction323(int x) returns int {
    return missingFunction323(x); // @error
}

function undefinedVariable323() returns int {
    int y = missing323; // @error
    return y + undefinedFunction323(1);
}

function undefinedType323(Missing323 x) returns int { // @error // @warn
    return undefinedVariable323();
}

function run323() returns int => undefinedVariable323();

function undefinedFunction324(int x) returns int {
    return missingFunction324(x); // @error
}

function undefinedVariable324() returns int {
    int y = missing324; // @error
    return y + undefinedFunction324(1);
}

function undefinedType324(Missing324 x) returns int { // @error // @warn
    return undefinedVariable324();
}

function run324() returns int => undefinedVariable324();

function undefinedFunction325(int x) returns int {
    return missingFunction325(x); // @error
}

function undefinedVariable325() returns int {
    int y = missing325; // @error
    return y + undefinedFunction325(1);
}

function undefinedType325(Missing325 x) returns int { // @error // @warn
    return undefinedVariable325();
}

function run325() returns int => undefinedVariable325();

function undefinedFunction326(int x) returns int {
    return missingFunction326(x); // @error
}

function undefinedVariable326() returns int {
    int y = missing326; // @error
    return y + undefinedFunction326(1);
}

function undefinedType326(Missing326 x) returns int { // @error // @warn
    return undefinedVariable326();
}

function run326() returns int => undefinedVariable326();

function undefinedFunction327(int x) returns int {
    return missingFunction327(x); // @error
}

function undefinedVariable327() returns int {
    int y = missing327; // @error
    return y + undefinedFunction327(1);
}

function undefinedType327(Missing327 x) returns int { // @error // @warn
    return undefinedVariable327();
}

function run327() returns int => undefinedVariable327();

function undefinedFunction328(int x) returns int {
    return missingFunction328(x); // @error
}

function undefinedVariable328() returns int {
    int y = missing328; // @error
    return y + undefinedFunction328(1);
}

function undefinedType328(Missing328 x) returns int { // @error // @warn
    return undefinedVariable328();
}

function run328() returns int => undefinedVariable328();

function undefinedFunction329(int x) returns int {
    return missingFunction329(x); // @error
}

function undefinedVariable329() returns int {
    int y = missing329; // @error
    return y + undefinedFunction329(1);
}

function undefinedType329(Missing329 x) returns int { // @error // @warn
    return undefinedVariable329();
}

function run329() returns int => undefinedVariable329();

function undefinedFunction330(int x) returns int {
    return missingFunction330(x); // @error
}

function undefinedVariable330() returns int {
    int y = missing330; // @error
    return y + undefinedFunction330(1);
}

function undefinedType330(Missing330 x) returns int { // @error // @warn
    return undefinedVariable330();
}

function run330() returns int => undefinedVariable330();

function undefinedFunction331(int x) returns int {
    return missingFunction331(x); // @error
}

function undefinedVariable331() returns int {
    int y = missing331; // @error
    return y + undefinedFunction331(1);
}

function undefinedType331(Missing331 x) returns int { // @error // @warn
    return undefinedVariable331();
}

function run331() returns int => undefinedVariable331();

function undefinedFunction332(int x) returns int {
    return missingFunction332(x); // @error
}

function undefinedVariable332() returns int {
    int y = missing332; // @error
    return y + undefinedFunction332(1);
}

function undefinedType332(Missing332 x) returns int { // @error // @warn
    return undefinedVariable332();
}

function run332() returns int => undefinedVariable332();

function undefinedFunction333(int x) returns int {
    return missingFunction333(x); // @error
}

function undefinedVariable333() returns int {
    int y = missing333; // @error
    return y + undefinedFunction333(1);
}

function undefinedType333(Missing333 x) returns int { // @error // @warn
    return undefinedVariable333();
}

function run333() returns int => undefinedVariable333();

function undefinedFunction334(int x) returns int {
    return missingFunction334(x); // @error
}

function undefinedVariable334() returns int {
    int y = missing334; // @error
    return y + undefinedFunction334(1);
}

function undefinedType334(Missing334 x) returns int { // @error // @warn
    return undefinedVariable334();
}

function run334() returns int => undefinedVariable334();

function undefinedFunction335(int x) returns int {
    return missingFunction335(x); // @error
}

function undefinedVariable335() returns int {
    int y = missing335; // @error
    return y + undefinedFunction335(1);
}

function undefinedType335(Missing335 x) returns int { // @error // @warn
    return undefinedVariable335();
}

function run335() returns int => undefinedVariable335();

function undefinedFunction336(int x) returns int {
    return missingFunction336(x); // @error
}

function undefinedVariable336() returns int {
    int y = missing336; // @error
    return y + undefinedFunction336(1);
}

function undefinedType336(Missing336 x) returns int { // @error // @warn
    return undefinedVariable336();
}

function run336() returns int => undefinedVariable336();

function undefinedFunction337(int x) returns int {
    return missingFunction337(x); // @error
}

function undefinedVariable337() returns int {
    int y = missing337; // @error
    return y + undefinedFunction337(1);
}

function undefinedType337(Missing337 x) returns int { // @error // @warn
    return undefinedVariable337();
}

function run337() returns int => undefinedVariable337();

function undefinedFunction338(int x) returns int {
    return missingFunction338(x); // @error
}

function undefinedVariable338() returns int {
    int y = missing338; // @error
    return y + undefinedFunction338(1);
}

function undefinedType338(Missing338 x) returns int { // @error // @warn
    return undefinedVariable338();
}

function run338() returns int => undefinedVariable338();

function undefinedFunction339(int x) returns int {
    return missingFunction339(x); // @error
}

function undefinedVariable339() returns int {
    int y = missing339; // @error
    return y + undefinedFunction339(1);
}

function undefinedType339(Missing339 x) returns int { // @error // @warn
    return undefinedVariable339();
}

function run339() returns int => undefinedVariable339();

function undefinedFunction340(int x) returns int {
    return missingFunction340(x); // @error
}

function undefinedVariable340() returns int {
    int y = missing340; // @error
    return y + undefinedFunction340(1);
}

function undefinedType340(Missing340 x) returns int { // @error // @warn
    return undefinedVariable340();
}

function run340() returns int => undefinedVariable340();

function undefinedFunction341(int x) returns int {
    return missingFunction341(x); // @error
}

function undefinedVariable341() returns int {
    int y = missing341; // @error
    return y + undefinedFunction341(1);
}

function undefinedType341(Missing341 x) returns int { // @error // @warn
    return undefinedVariable341();
}

function run341() returns int => undefinedVariable341();

function undefinedFunction342(int x) returns int {
    return missingFunction342(x); // @error
}

function undefinedVariable342() returns int {
    int y = missing342; // @error
    return y + undefinedFunction342(1);
}

function undefinedType342(Missing342 x) returns int { // @error // @warn
    return undefinedVariable342();
}

function run342() returns int => undefinedVariable342();

function undefinedFunction343(int x) returns int {
    return missingFunction343(x); // @error
}

function undefinedVariable343() returns int {
    int y = missing343; // @error
    return y + undefinedFunction343(1);
}

function undefinedType343(Missing343 x) returns int { // @error // @warn
    return undefinedVariable343();
}

function run343() returns int => undefinedVariable343();

function undefinedFunction344(int x) returns int {
    return missingFunction344(x); // @error
}

function undefinedVariable344() returns int {
    int y = missing344; // @error
    return y + undefinedFunction344(1);
}

function undefinedType344(Missing344 x) returns int { // @error // @warn
    return undefinedVariable344();
}

function run344() returns int => undefinedVariable344();

function undefinedFunction345(int x) returns int {
    return missingFunction345(x); // @error
}

function undefinedVariable345() returns int {
    int y = missing345; // @error
    return y + undefinedFunction345(1);
}

function undefinedType345(Missing345 x) returns int { // @error // @warn
    return undefinedVariable345();
}

function run345() returns int => undefinedVariable345();

function undefinedFunction346(int x) returns int {
    return missingFunction346(x); // @error
}

function undefinedVariable346() returns int {
    int y = missing346; // @error
    return y + undefinedFunction346(1);
}

function undefinedType346(Missing346 x) returns int { // @error // @warn
    return undefinedVariable346();
}

function run346() returns int => undefinedVariable346();

function undefinedFunction347(int x) returns int {
    return missingFunction347(x); // @error
}

function undefinedVariable347() returns int {
    int y = missing347; // @error
    return y + undefinedFunction347(1);
}

function undefinedType347(Missing347 x) returns int { // @error // @warn
    return undefinedVariable347();
}

function run347() returns int => undefinedVariable347();

function undefinedFunction348(int x) returns int {
    return missingFunction348(x); // @error
}

function undefinedVariable348() returns int {
    int y = missing348; // @error
    return y + undefinedFunction348(1);
}

function undefinedType348(Missing348 x) returns int { // @error // @warn
    return undefinedVariable348();
}

function run348() returns int => undefinedVariable348();

function undefinedFunction349(int x) returns int {
    return missingFunction349(x); // @error
}

function undefinedVariable349() returns int {
    int y = missing349; // @error
    return y + undefinedFunction349(1);
}

function undefinedType349(Missing349 x) returns int { // @error // @warn
    return undefinedVariable349();
}

function run349() returns int => undefinedVariable349();

function undefinedFunction350(int x) returns int {
    return missingFunction350(x); // @error
}

function undefinedVariable350() returns int {
    int y = missing350; // @error
    return y + undefinedFunction350(1);
}

function undefinedType350(Missing350 x) returns int { // @error // @warn
    return undefinedVariable350();
}

function run350() returns int => undefinedVariable350();

function undefinedFunction351(int x) returns int {
    return missingFunction351(x); // @error
}

function undefinedVariable351() returns int {
    int y = missing351; // @error
    return y + undefinedFunction351(1);
}

function undefinedType351(Missing351 x) returns int { // @error // @warn
    return undefinedVariable351();
}

function run351() returns int => undefinedVariable351();

function undefinedFunction352(int x) returns int {
    return missingFunction352(x); // @error
}

function undefinedVariable352() returns int {
    int y = missing352; // @error
    return y + undefinedFunction352(1);
}

function undefinedType352(Missing352 x) returns int { // @error // @warn
    return undefinedVariable352();
}

function run352() returns int => undefinedVariable352();

function undefinedFunction353(int x) returns int {
    return missingFunction353(x); // @error
}

function undefinedVariable353() returns int {
    int y = missing353; // @error
    return y + undefinedFunction353(1);
}

function undefinedType353(Missing353 x) returns int { // @error // @warn
    return undefinedVariable353();
}

function run353() returns int => undefinedVariable353();

function undefinedFunction354(int x) returns int {
    return missingFunction354(x); // @error
}

function undefinedVariable354() returns int {
    int y = missing354; // @error
    return y + undefinedFunction354(1);
}

function undefinedType354(Missing354 x) returns int { // @error // @warn
    return undefinedVariable354();
}

function run354() returns int => undefinedVariable354();

function undefinedFunction355(int x) returns int {
    return missingFunction355(x); // @error
}

function undefinedVariable355() returns int {
    int y = missing355; // @error
    return y + undefinedFunction355(1);
}

function undefinedType355(Missing355 x) returns int { // @error // @warn
    return undefinedVariable355();
}

function run355() returns int => undefinedVariable355();

function undefinedFunction356(int x) returns int {
    return missingFunction356(x); // @error
}

function undefinedVariable356() returns int {
    int y = missing356; // @error
    return y + undefinedFunction356(1);
}

function undefinedType356(Missing356 x) returns int { // @error // @warn
    return undefinedVariable356();
}

function run356() returns int => undefinedVariable356();

function undefinedFunction357(int x) returns int {
    return missingFunction357(x); // @error
}

function undefinedVariable357() returns int {
    int y = missing357; // @error
    return y + undefinedFunction357(1);
}

function undefinedType357(Missing357 x) returns int { // @error // @warn
    return undefinedVariable357();
}

function run357() returns int => undefinedVariable357();

function undefinedFunction358(int x) returns int {
    return missingFunction358(x); // @error
}

function undefinedVariable358() returns int {
    int y = missing358; // @error
    return y + undefinedFunction358(1);
}

function undefinedType358(Missing358 x) returns int { // @error // @warn
    return undefinedVariable358();
}

function run358() returns int => undefinedVariable358();

function undefinedFunction359(int x) returns int {
    return missingFunction359(x); // @error
}

function undefinedVariable359() returns int {
    int y = missing359; // @error
    return y + undefinedFunction359(1);
}

function undefinedType359(Missing359 x) returns int { // @error // @warn
    return undefinedVariable359();
}

function run359() returns int => undefinedVariable359();

function undefinedFunction360(int x) returns int {
    return missingFunction360(x); // @error
}

function undefinedVariable360() returns int {
    int y = missing360; // @error
    return y + undefinedFunction360(1);
}

function undefinedType360(Missing360 x) returns int { // @error // @warn
    return undefinedVariable360();
}

function run360() returns int => undefinedVariable360();

function undefinedFunction361(int x) returns int {
    return missingFunction361(x); // @error
}

function undefinedVariable361() returns int {
    int y = missing361; // @error
    return y + undefinedFunction361(1);
}

function undefinedType361(Missing361 x) returns int { // @error // @warn
    return undefinedVariable361();
}

function run361() returns int => undefinedVariable361();

function undefinedFunction362(int x) returns int {
    return missingFunction362(x); // @error
}

function undefinedVariable362() returns int {
    int y = missing362; // @error
    return y + undefinedFunction362(1);
}

function undefinedType362(Missing362 x) returns int { // @error // @warn
    return undefinedVariable362();
}

function run362() returns int => undefinedVariable362();

function undefinedFunction363(int x) returns int {
    return missingFunction363(x); // @error
}

function undefinedVariable363() returns int {
    int y = missing363; // @error
    return y + undefinedFunction363(1);
}

function undefinedType363(Missing363 x) returns int { // @error // @warn
    return undefinedVariable363();
}

function run363() returns int => undefinedVariable363();

function undefinedFunction364(int x) returns int {
    return missingFunction364(x); // @error
}

function undefinedVariable364() returns int {
    int y = missing364; // @error
    return y + undefinedFunction364(1);
}

function undefinedType364(Missing364 x) returns int { // @error // @warn
    return undefinedVariable364();
}

function run364() returns int => undefinedVariable364();

function undefinedFunction365(int x) returns int {
    return missingFunction365(x); // @error
}

function undefinedVariable365() returns int {
    int y = missing365; // @error
    return y + undefinedFunction365(1);
}

function undefinedType365(Missing365 x) returns int { // @error // @warn
    return undefinedVariable365();
}

function run365() returns int => undefinedVariable365();

function undefinedFunction366(int x) returns int {
    return missingFunction366(x); // @error
}

function undefinedVariable366() returns int {
    int y = missing366; // @error
    return y + undefinedFunction366(1);
}

function undefinedType366(Missing366 x) returns int { // @error // @warn
    return undefinedVariable366();
}

function run366() returns int => undefinedVariable366();

function undefinedFunction367(int x) returns int {
    return missingFunction367(x); // @error
}

function undefinedVariable367() returns int {
    int y = missing367; // @error
    return y + undefinedFunction367(1);
}

function undefinedType367(Missing367 x) returns int { // @error // @warn
    return undefinedVariable367();
}

function run367() returns int => undefinedVariable367();

function undefinedFunction368(int x) returns int {
    return missingFunction368(x); // @error
}

function undefinedVariable368() returns int {
    int y = missing368; // @error
    return y + undefinedFunction368(1);
}

function undefinedType368(Missing368 x) returns int { // @error // @warn
    return undefinedVariable368();
}

function run368() returns int => undefinedVariable368();

function undefinedFunction369(int x) returns int {
    return missingFunction369(x); // @error
}

function undefinedVariable369() returns int {
    int y = missing369; // @error
    return y + undefinedFunction369(1);
}

function undefinedType369(Missing369 x) returns int { // @error // @warn
    return undefinedVariable369();
}

function run369() returns int => undefinedVariable369();

function undefinedFunction370(int x) returns int {
    return missingFunction370(x); // @error
}

function undefinedVariable370() returns int {
    int y = missing370; // @error
    return y + undefinedFunction370(1);
}

function undefinedType370(Missing370 x) returns int { // @error // @warn
    return undefinedVariable370();
}

function run370() returns int => undefinedVariable370();

function undefinedFunction371(int x) returns int {
    return missingFunction371(x); // @error
}

function undefinedVariable371() returns int {
    int y = missing371; // @error
    return y + undefinedFunction371(1);
}

function undefinedType371(Missing371 x) returns int { // @error // @warn
    return undefinedVariable371();
}

function run371() returns int => undefinedVariable371();

function undefinedFunction372(int x) returns int {
    return missingFunction372(x); // @error
}

function undefinedVariable372() returns int {
    int y = missing372; // @error
    return y + undefinedFunction372(1);
}

function undefinedType372(Missing372 x) returns int { // @error // @warn
    return undefinedVariable372();
}

function run372() returns int => undefinedVariable372();

function undefinedFunction373(int x) returns int {
    return missingFunction373(x); // @error
}

function undefinedVariable373() returns int {
    int y = missing373; // @error
    return y + undefinedFunction373(1);
}

function undefinedType373(Missing373 x) returns int { // @error // @warn
    return undefinedVariable373();
}

function run373() returns int => undefinedVariable373();

function undefinedFunction374(int x) returns int {
    return missingFunction374(x); // @error
}

function undefinedVariable374() returns int {
    int y = missing374; // @error
    return y + undefinedFunction374(1);
}

function undefinedType374(Missing374 x) returns int { // @error // @warn
    return undefinedVariable374();
}

function run374() returns int => undefinedVariable374();

function undefinedFunction375(int x) returns int {
    return missingFunction375(x); // @error
}

function undefinedVariable375() returns int {
    int y = missing375; // @error
    return y + undefinedFunction375(1);
}

function undefinedType375(Missing375 x) returns int { // @error // @warn
    return undefinedVariable375();
}

function run375() returns int => undefinedVariable375();

function undefinedFunction376(int x) returns int {
    return missingFunction376(x); // @error
}

function undefinedVariable376() returns int {
    int y = missing376; // @error
    return y + undefinedFunction376(1);
}

function undefinedType376(Missing376 x) returns int { // @error // @warn
    return undefinedVariable376();
}

function run376() returns int => undefinedVariable376();

function undefinedFunction377(int x) returns int {
    return missingFunction377(x); // @error
}

function undefinedVariable377() returns int {
    int y = missing377; // @error
    return y + undefinedFunction377(1);
}

function undefinedType377(Missing377 x) returns int { // @error // @warn
    return undefinedVariable377();
}

function run377() returns int => undefinedVariable377();

function undefinedFunction378(int x) returns int {
    return missingFunction378(x); // @error
}

function undefinedVariable378() returns int {
    int y = missing378; // @error
    return y + undefinedFunction378(1);
}

function undefinedType378(Missing378 x) returns int { // @error // @warn
    return undefinedVariable378();
}

function run378() returns int => undefinedVariable378();

function undefinedFunction379(int x) returns int {
    return missingFunction379(x); // @error
}

function undefinedVariable379() returns int {
    int y = missing379; // @error
    return y + undefinedFunction379(1);
}

function undefinedType379(Missing379 x) returns int { // @error // @warn
    return undefinedVariable379();
}

function run379() returns int => undefinedVariable379();

function undefinedFunction380(int x) returns int {
    return missingFunction380(x); // @error
}

function undefinedVariable380() returns int {
    int y = missing380; // @error
    return y + undefinedFunction380(1);
}

function undefinedType380(Missing380 x) returns int { // @error // @warn
    return undefinedVariable380();
}

function run380() returns int => undefinedVariable380();

function undefinedFunction381(int x) returns int {
    return missingFunction381(x); // @error
}

function undefinedVariable381() returns int {
    int y = missing381; // @error
    return y + undefinedFunction381(1);
}

function undefinedType381(Missing381 x) returns int { // @error // @warn
    return undefinedVariable381();
}

function run381() returns int => undefinedVariable381();

function undefinedFunction382(int x) returns int {
    return missingFunction382(x); // @error
}

function undefinedVariable382() returns int {
    int y = missing382; // @error
    return y + undefinedFunction382(1);
}

function undefinedType382(Missing382 x) returns int { // @error // @warn
    return undefinedVariable382();
}

function run382() returns int => undefinedVariable382();

function undefinedFunction383(int x) returns int {
    return missingFunction383(x); // @error
}

function undefinedVariable383() returns int {
    int y = missing383; // @error
    return y + undefinedFunction383(1);
}

function undefinedType383(Missing383 x) returns int { // @error // @warn
    return undefinedVariable383();
}

function run383() returns int => undefinedVariable383();

function undefinedFunction384(int x) returns int {
    return missingFunction384(x); // @error
}

function undefinedVariable384() returns int {
    int y = missing384; // @error
    return y + undefinedFunction384(1);
}

function undefinedType384(Missing384 x) returns int { // @error // @warn
    return undefinedVariable384();
}

function run384() returns int => undefinedVariable384();

function undefinedFunction385(int x) returns int {
    return missingFunction385(x); // @error
}

function undefinedVariable385() returns int {
    int y = missing385; // @error
    return y + undefinedFunction385(1);
}

function undefinedType385(Missing385 x) returns int { // @error // @warn
    return undefinedVariable385();
}

function run385() returns int => undefinedVariable385();

function undefinedFunction386(int x) returns int {
    return missingFunction386(x); // @error
}

function undefinedVariable386() returns int {
    int y = missing386; // @error
    return y + undefinedFunction386(1);
}

function undefinedType386(Missing386 x) returns int { // @error // @warn
    return undefinedVariable386();
}

function run386() returns int => undefinedVariable386();

function undefinedFunction387(int x) returns int {
    return missingFunction387(x); // @error
}

function undefinedVariable387() returns int {
    int y = missing387; // @error
    return y + undefinedFunction387(1);
}

function undefinedType387(Missing387 x) returns int { // @error // @warn
    return undefinedVariable387();
}

function run387() returns int => undefinedVariable387();

function undefinedFunction388(int x) returns int {
    return missingFunction388(x); // @error
}

function undefinedVariable388() returns int {
    int y = missing388; // @error
    return y + undefinedFunction388(1);
}

function undefinedType388(Missing388 x) returns int { // @error // @warn
    return undefinedVariable388();
}

function run388() returns int => undefinedVariable388();

function undefinedFunction389(int x) returns int {
    return missingFunction389(x); // @error
}

function undefinedVariable389() returns int {
    int y = missing389; // @error
    return y + undefinedFunction389(1);
}

function undefinedType389(Missing389 x) returns int { // @error // @warn
    return undefinedVariable389();
}

function run389() returns int => undefinedVariable389();

function undefinedFunction390(int x) returns int {
    return missingFunction390(x); // @error
}

function undefinedVariable390() returns int {
    int y = missing390; // @error
    return y + undefinedFunction390(1);
}

function undefinedType390(Missing390 x) returns int { // @error // @warn
    return undefinedVariable390();
}

function run390() returns int => undefinedVariable390();

function undefinedFunction391(int x) returns int {
    return missingFunction391(x); // @error
}

function undefinedVariable391() returns int {
    int y = missing391; // @error
    return y + undefinedFunction391(1);
}

function undefinedType391(Missing391 x) returns int { // @error // @warn
    return undefinedVariable391();
}

function run391() returns int => undefinedVariable391();

function undefinedFunction392(int x) returns int {
    return missingFunction392(x); // @error
}

function undefinedVariable392() returns int {
    int y = missing392; // @error
    return y + undefinedFunction392(1);
}

function undefinedType392(Missing392 x) returns int { // @error // @warn
    return undefinedVariable392();
}

function run392() returns int => undefinedVariable392();

function undefinedFunction393(int x) returns int {
    return missingFunction393(x); // @error
}

function undefinedVariable393() returns int {
    int y = missing393; // @error
    return y + undefinedFunction393(1);
}

function undefinedType393(Missing393 x) returns int { // @error // @warn
    return undefinedVariable393();
}

function run393() returns int => undefinedVariable393();

function undefinedFunction394(int x) returns int {
    return missingFunction394(x); // @error
}

function undefinedVariable394() returns int {
    int y = missing394; // @error
    return y + undefinedFunction394(1);
}

function undefinedType394(Missing394 x) returns int { // @error // @warn
    return undefinedVariable394();
}

function run394() returns int => undefinedVariable394();

function undefinedFunction395(int x) returns int {
    return missingFunction395(x); // @error
}

function undefinedVariable395() returns int {
    int y = missing395; // @error
    return y + undefinedFunction395(1);
}

function undefinedType395(Missing395 x) returns int { // @error // @warn
    return undefinedVariable395();
}

function run395() returns int => undefinedVariable395();

function undefinedFunction396(int x) returns int {
    return missingFunction396(x); // @error
}

function undefinedVariable396() returns int {
    int y = missing396; // @error
    return y + undefinedFunction396(1);
}

function undefinedType396(Missing396 x) returns int { // @error // @warn
    return undefinedVariable396();
}

function run396() returns int => undefinedVariable396();

function undefinedFunction397(int x) returns int {
    return missingFunction397(x); // @error
}

function undefinedVariable397() returns int {
    int y = missing397; // @error
    return y + undefinedFunction397(1);
}

function undefinedType397(Missing397 x) returns int { // @error // @warn
    return undefinedVariable397();
}

function run397() returns int => undefinedVariable397();

function undefinedFunction398(int x) returns int {
    return missingFunction398(x); // @error
}

function undefinedVariable398() returns int {
    int y = missing398; // @error
    return y + undefinedFunction398(1);
}

function undefinedType398(Missing398 x) returns int { // @error // @warn
    return undefinedVariable398();
}

function run398() returns int => undefinedVariable398();

function undefinedFunction399(int x) returns int {
    return missingFunction399(x); // @error
}

function undefinedVariable399() returns int {
    int y = missing399; // @error
    return y + undefinedFunction399(1);
}

function undefinedType399(Missing399 x) returns int { // @error // @warn
    return undefinedVariable399();
}

function run399() returns int => undefinedVariable399();

function undefinedFunction400(int x) returns int {
    return missingFunction400(x); // @error
}

function undefinedVariable400() returns int {
    int y = missing400; // @error
    return y + undefinedFunction400(1);
}

function undefinedType400(Missing400 x) returns int { // @error // @warn
    return undefinedVariable400();
}

function run400() returns int => undefinedVariable400();

function undefinedFunction401(int x) returns int {
    return missingFunction401(x); // @error
}

function undefinedVariable401() returns int {
    int y = missing401; // @error
    return y + undefinedFunction401(1);
}

function undefinedType401(Missing401 x) returns int { // @error // @warn
    return undefinedVariable401();
}

function run401() returns int => undefinedVariable401();

function undefinedFunction402(int x) returns int {
    return missingFunction402(x); // @error
}

function undefinedVariable402() returns int {
    int y = missing402; // @error
    return y + undefinedFunction402(1);
}

function undefinedType402(Missing402 x) returns int { // @error // @warn
    return undefinedVariable402();
}

function run402() returns int => undefinedVariable402();

function undefinedFunction403(int x) returns int {
    return missingFunction403(x); // @error
}

function undefinedVariable403() returns int {
    int y = missing403; // @error
    return y + undefinedFunction403(1);
}

function undefinedType403(Missing403 x) returns int { // @error // @warn
    return undefinedVariable403();
}

function run403() returns int => undefinedVariable403();

function undefinedFunction404(int x) returns int {
    return missingFunction404(x); // @error
}

function undefinedVariable404() returns int {
    int y = missing404; // @error
    return y + undefinedFunction404(1);
}

function undefinedType404(Missing404 x) returns int { // @error // @warn
    return undefinedVariable404();
}

function run404() returns int => undefinedVariable404();

function undefinedFunction405(int x) returns int {
    return missingFunction405(x); // @error
}

function undefinedVariable405() returns int {
    int y = missing405; // @error
    return y + undefinedFunction405(1);
}

function undefinedType405(Missing405 x) returns int { // @error // @warn
    return undefinedVariable405();
}

function run405() returns int => undefinedVariable405();

function undefinedFunction406(int x) returns int {
    return missingFunction406(x); // @error
}

function undefinedVariable406() returns int {
    int y = missing406; // @error
    return y + undefinedFunction406(1);
}

function undefinedType406(Missing406 x) returns int { // @error // @warn
    return undefinedVariable406();
}

function run406() returns int => undefinedVariable406();

function undefinedFunction407(int x) returns int {
    return missingFunction407(x); // @error
}

function undefinedVariable407() returns int {
    int y = missing407; // @error
    return y + undefinedFunction407(1);
}

function undefinedType407(Missing407 x) returns int { // @error // @warn
    return undefinedVariable407();
}

function run407() returns int => undefinedVariable407();

function undefinedFunction408(int x) returns int {
    return missingFunction408(x); // @error
}

function undefinedVariable408() returns int {
    int y = missing408; // @error
    return y + undefinedFunction408(1);
}

function undefinedType408(Missing408 x) returns int { // @error // @warn
    return undefinedVariable408();
}

function run408() returns int => undefinedVariable408();

function undefinedFunction409(int x) returns int {
    return missingFunction409(x); // @error
}

function undefinedVariable409() returns int {
    int y = missing409; // @error
    return y + undefinedFunction409(1);
}

function undefinedType409(Missing409 x) returns int { // @error // @warn
    return undefinedVariable409();
}

function run409() returns int => undefinedVariable409();

function undefinedFunction410(int x) returns int {
    return missingFunction410(x); // @error
}

function undefinedVariable410() returns int {
    int y = missing410; // @error
    return y + undefinedFunction410(1);
}

function undefinedType410(Missing410 x) returns int { // @error // @warn
    return undefinedVariable410();
}

function run410() returns int => undefinedVariable410();

function undefinedFunction411(int x) returns int {
    return missingFunction411(x); // @error
}

function undefinedVariable411() returns int {
    int y = missing411; // @error
    return y + undefinedFunction411(1);
}

function undefinedType411(Missing411 x) returns int { // @error // @warn
    return undefinedVariable411();
}

function run411() returns int => undefinedVariable411();

function undefinedFunction412(int x) returns int {
    return missingFunction412(x); // @error
}

function undefinedVariable412() returns int {
    int y = missing412; // @error
    return y + undefinedFunction412(1);
}

function undefinedType412(Missing412 x) returns int { // @error // @warn
    return undefinedVariable412();
}

function run412() returns int => undefinedVariable412();

function undefinedFunction413(int x) returns int {
    return missingFunction413(x); // @error
}

function undefinedVariable413() returns int {
    int y = missing413; // @error
    return y + undefinedFunction413(1);
}

function undefinedType413(Missing413 x) returns int { // @error // @warn
    return undefinedVariable413();
}

function run413() returns int => undefinedVariable413();

function undefinedFunction414(int x) returns int {
    return missingFunction414(x); // @error
}

function undefinedVariable414() returns int {
    int y = missing414; // @error
    return y + undefinedFunction414(1);
}

function undefinedType414(Missing414 x) returns int { // @error // @warn
    return undefinedVariable414();
}

function run414() returns int => undefinedVariable414();

function undefinedFunction415(int x) returns int {
    return missingFunction415(x); // @error
}

function undefinedVariable415() returns int {
    int y = missing415; // @error
    return y + undefinedFunction415(1);
}

function undefinedType415(Missing415 x) returns int { // @error // @warn
    return undefinedVariable415();
}

function run415() returns int => undefinedVariable415();

function undefinedFunction416(int x) returns int {
    return missingFunction416(x); // @error
}

function undefinedVariable416() returns int {
    int y = missing416; // @error
    return y + undefinedFunction416(1);
}

function undefinedType416(Missing416 x) returns int { // @error // @warn
    return undefinedVariable416();
}

function run416() returns int => undefinedVariable416();

function undefinedFunction417(int x) returns int {
    return missingFunction417(x); // @error
}

function undefinedVariable417() returns int {
    int y = missing417; // @error
    return y + undefinedFunction417(1);
}

function undefinedType417(Missing417 x) returns int { // @error // @warn
    return undefinedVariable417();
}

function run417() returns int => undefinedVariable417();

function undefinedFunction418(int x) returns int {
    return missingFunction418(x); // @error
}

function undefinedVariable418() returns int {
    int y = missing418; // @error
    return y + undefinedFunction418(1);
}

function undefinedType418(Missing418 x) returns int { // @error // @warn
    return undefinedVariable418();
}

function run418() returns int => undefinedVariable418();

function undefinedFunction419(int x) returns int {
    return missingFunction419(x); // @error
}

function undefinedVariable419() returns int {
    int y = missing419; // @error
    return y + undefinedFunction419(1);
}

function undefinedType419(Missing419 x) returns int { // @error // @warn
    return undefinedVariable419();
}

function run419() returns int => undefinedVariable419();

function undefinedFunction420(int x) returns int {
    return missingFunction420(x); // @error
}

function undefinedVariable420() returns int {
    int y = missing420; // @error
    return y + undefinedFunction420(1);
}

function undefinedType420(Missing420 x) returns int { // @error // @warn
    return undefinedVariable420();
}

function run420() returns int => undefinedVariable420();

function undefinedFunction421(int x) returns int {
    return missingFunction421(x); // @error
}

function undefinedVariable421() returns int {
    int y = missing421; // @error
    return y + undefinedFunction421(1);
}

function undefinedType421(Missing421 x) returns int { // @error // @warn
    return undefinedVariable421();
}

function run421() returns int => undefinedVariable421();

function undefinedFunction422(int x) returns int {
    return missingFunction422(x); // @error
}

function undefinedVariable422() returns int {
    int y = missing422; // @error
    return y + undefinedFunction422(1);
}

function undefinedType422(Missing422 x) returns int { // @error // @warn
    return undefinedVariable422();
}

function run422() returns int => undefinedVariable422();

function undefinedFunction423(int x) returns int {
    return missingFunction423(x); // @error
}

function undefinedVariable423() returns int {
    int y = missing423; // @error
    return y + undefinedFunction423(1);
}

function undefinedType423(Missing423 x) returns int { // @error // @warn
    return undefinedVariable423();
}

function run423() returns int => undefinedVariable423();

function undefinedFunction424(int x) returns int {
    return missingFunction424(x); // @error
}

function undefinedVariable424() returns int {
    int y = missing424; // @error
    return y + undefinedFunction424(1);
}

function undefinedType424(Missing424 x) returns int { // @error // @warn
    return undefinedVariable424();
}

function run424() returns int => undefinedVariable424();

function undefinedFunction425(int x) returns int {
    return missingFunction425(x); // @error
}

function undefinedVariable425() returns int {
    int y = missing425; // @error
    return y + undefinedFunction425(1);
}

function undefinedType425(Missing425 x) returns int { // @error // @warn
    return undefinedVariable425();
}

function run425() returns int => undefinedVariable425();

function undefinedFunction426(int x) returns int {
    return missingFunction426(x); // @error
}

function undefinedVariable426() returns int {
    int y = missing426; // @error
    return y + undefinedFunction426(1);
}

function undefinedType426(Missing426 x) returns int { // @error // @warn
    return undefinedVariable426();
}

function run426() returns int => undefinedVariable426();

function undefinedFunction427(int x) returns int {
    return missingFunction427(x); // @error
}

function undefinedVariable427() returns int {
    int y = missing427; // @error
    return y + undefinedFunction427(1);
}

function undefinedType427(Missing427 x) returns int { // @error // @warn
    return undefinedVariable427();
}

function run427() returns int => undefinedVariable427();

function undefinedFunction428(int x) returns int {
    return missingFunction428(x); // @error
}

function undefinedVariable428() returns int {
    int y = missing428; // @error
    return y + undefinedFunction428(1);
}

function undefinedType428(Missing428 x) returns int { // @error // @warn
    return undefinedVariable428();
}

function run428() returns int => undefinedVariable428();

function undefinedFunction429(int x) returns int {
    return missingFunction429(x); // @error
}

function undefinedVariable429() returns int {
    int y = missing429; // @error
    return y + undefinedFunction429(1);
}

function undefinedType429(Missing429 x) returns int { // @error // @warn
    return undefinedVariable429();
}

function run429() returns int => undefinedVariable429();

function undefinedFunction430(int x) returns int {
    return missingFunction430(x); // @error
}

function undefinedVariable430() returns int {
    int y = missing430; // @error
    return y + undefinedFunction430(1);
}

function undefinedType430(Missing430 x) returns int { // @error // @warn
    return undefinedVariable430();
}

function run430() returns int => undefinedVariable430();

function undefinedFunction431(int x) returns int {
    return missingFunction431(x); // @error
}

function undefinedVariable431() returns int {
    int y = missing431; // @error
    return y + undefinedFunction431(1);
}

function undefinedType431(Missing431 x) returns int { // @error // @warn
    return undefinedVariable431();
}

function run431() returns int => undefinedVariable431();

function undefinedFunction432(int x) returns int {
    return missingFunction432(x); // @error
}

function undefinedVariable432() returns int {
    int y = missing432; // @error
    return y + undefinedFunction432(1);
}

function undefinedType432(Missing432 x) returns int { // @error // @warn
    return undefinedVariable432();
}

function run432() returns int => undefinedVariable432();

function undefinedFunction433(int x) returns int {
    return missingFunction433(x); // @error
}

function undefinedVariable433() returns int {
    int y = missing433; // @error
    return y + undefinedFunction433(1);
}

function undefinedType433(Missing433 x) returns int { // @error // @warn
    return undefinedVariable433();
}

function run433() returns int => undefinedVariable433();

function undefinedFunction434(int x) returns int {
    return missingFunction434(x); // @error
}

function undefinedVariable434() returns int {
    int y = missing434; // @error
    return y + undefinedFunction434(1);
}

function undefinedType434(Missing434 x) returns int { // @error // @warn
    return undefinedVariable434();
}

function run434() returns int => undefinedVariable434();

function undefinedFunction435(int x) returns int {
    return missingFunction435(x); // @error
}

function undefinedVariable435() returns int {
    int y = missing435; // @error
    return y + undefinedFunction435(1);
}

function undefinedType435(Missing435 x) returns int { // @error // @warn
    return undefinedVariable435();
}

function run435() returns int => undefinedVariable435();

function undefinedFunction436(int x) returns int {
    return missingFunction436(x); // @error
}

function undefinedVariable436() returns int {
    int y = missing436; // @error
    return y + undefinedFunction436(1);
}

function undefinedType436(Missing436 x) returns int { // @error // @warn
    return undefinedVariable436();
}

function run436() returns int => undefinedVariable436();

function undefinedFunction437(int x) returns int {
    return missingFunction437(x); // @error
}

function undefinedVariable437() returns int {
    int y = missing437; // @error
    return y + undefinedFunction437(1);
}

function undefinedType437(Missing437 x) returns int { // @error // @warn
    return undefinedVariable437();
}

function run437() returns int => undefinedVariable437();

function undefinedFunction438(int x) returns int {
    return missingFunction438(x); // @error
}

function undefinedVariable438() returns int {
    int y = missing438; // @error
    return y + undefinedFunction438(1);
}

function undefinedType438(Missing438 x) returns int { // @error // @warn
    return undefinedVariable438();
}

function run438() returns int => undefinedVariable438();

function undefinedFunction439(int x) returns int {
    return missingFunction439(x); // @error
}

function undefinedVariable439() returns int {
    int y = missing439; // @error
    return y + undefinedFunction439(1);
}

function undefinedType439(Missing439 x) returns int { // @error // @warn
    return undefinedVariable439();
}

function run439() returns int => undefinedVariable439();

function undefinedFunction440(int x) returns int {
    return missingFunction440(x); // @error
}

function undefinedVariable440() returns int {
    int y = missing440; // @error
    return y + undefinedFunction440(1);
}

function undefinedType440(Missing440 x) returns int { // @error // @warn
    return undefinedVariable440();
}

function run440() returns int => undefinedVariable440();

function undefinedFunction441(int x) returns int {
    return missingFunction441(x); // @error
}

function undefinedVariable441() returns int {
    int y = missing441; // @error
    return y + undefinedFunction441(1);
}

function undefinedType441(Missing441 x) returns int { // @error // @warn
    return undefinedVariable441();
}

function run441() returns int => undefinedVariable441();

function undefinedFunction442(int x) returns int {
    return missingFunction442(x); // @error
}

function undefinedVariable442() returns int {
    int y = missing442; // @error
    return y + undefinedFunction442(1);
}

function undefinedType442(Missing442 x) returns int { // @error // @warn
    return undefinedVariable442();
}

function run442() returns int => undefinedVariable442();

function undefinedFunction443(int x) returns int {
    return missingFunction443(x); // @error
}

function undefinedVariable443() returns int {
    int y = missing443; // @error
    return y + undefinedFunction443(1);
}

function undefinedType443(Missing443 x) returns int { // @error // @warn
    return undefinedVariable443();
}

function run443() returns int => undefinedVariable443();

function undefinedFunction444(int x) returns int {
    return missingFunction444(x); // @error
}

function undefinedVariable444() returns int {
    int y = missing444; // @error
    return y + undefinedFunction444(1);
}

function undefinedType444(Missing444 x) returns int { // @error // @warn
    return undefinedVariable444();
}

function run444() returns int => undefinedVariable444();

function undefinedFunction445(int x) returns int {
    return missingFunction445(x); // @error
}

function undefinedVariable445() returns int {
    int y = missing445; // @error
    return y + undefinedFunction445(1);
}

function undefinedType445(Missing445 x) returns int { // @error // @warn
    return undefinedVariable445();
}

function run445() returns int => undefinedVariable445();

function undefinedFunction446(int x) returns int {
    return missingFunction446(x); // @error
}

function undefinedVariable446() returns int {
    int y = missing446; // @error
    return y + undefinedFunction446(1);
}

function undefinedType446(Missing446 x) returns int { // @error // @warn
    return undefinedVariable446();
}

function run446() returns int => undefinedVariable446();

function undefinedFunction447(int x) returns int {
    return missingFunction447(x); // @error
}

function undefinedVariable447() returns int {
    int y = missing447; // @error
    return y + undefinedFunction447(1);
}

function undefinedType447(Missing447 x) returns int { // @error // @warn
    return undefinedVariable447();
}

function run447() returns int => undefinedVariable447();

function undefinedFunction448(int x) returns int {
    return missingFunction448(x); // @error
}

function undefinedVariable448() returns int {
    int y = missing448; // @error
    return y + undefinedFunction448(1);
}

function undefinedType448(Missing448 x) returns int { // @error // @warn
    return undefinedVariable448();
}

function run448() returns int => undefinedVariable448();

function undefinedFunction449(int x) returns int {
    return missingFunction449(x); // @error
}

function undefinedVariable449() returns int {
    int y = missing449; // @error
    return y + undefinedFunction449(1);
}

function undefinedType449(Missing449 x) returns int { // @error // @warn
    return undefinedVariable449();
}

function run449() returns int => undefinedVariable449();

function undefinedFunction450(int x) returns int {
    return missingFunction450(x); // @error
}

function undefinedVariable450() returns int {
    int y = missing450; // @error
    return y + undefinedFunction450(1);
}

function undefinedType450(Missing450 x) returns int { // @error // @warn
    return undefinedVariable450();
}

function run450() returns int => undefinedVariable450();

function undefinedFunction451(int x) returns int {
    return missingFunction451(x); // @error
}

function undefinedVariable451() returns int {
    int y = missing451; // @error
    return y + undefinedFunction451(1);
}

function undefinedType451(Missing451 x) returns int { // @error // @warn
    return undefinedVariable451();
}

function run451() returns int => undefinedVariable451();

function undefinedFunction452(int x) returns int {
    return missingFunction452(x); // @error
}

function undefinedVariable452() returns int {
    int y = missing452; // @error
    return y + undefinedFunction452(1);
}

function undefinedType452(Missing452 x) returns int { // @error // @warn
    return undefinedVariable452();
}

function run452() returns int => undefinedVariable452();

function undefinedFunction453(int x) returns int {
    return missingFunction453(x); // @error
}

function undefinedVariable453() returns int {
    int y = missing453; // @error
    return y + undefinedFunction453(1);
}

function undefinedType453(Missing453 x) returns int { // @error // @warn
    return undefinedVariable453();
}

function run453() returns int => undefinedVariable453();

function undefinedFunction454(int x) returns int {
    return missingFunction454(x); // @error
}

function undefinedVariable454() returns int {
    int y = missing454; // @error
    return y + undefinedFunction454(1);
}

function undefinedType454(Missing454 x) returns int { // @error // @warn
    return undefinedVariable454();
}

function run454() returns int => undefinedVariable454();

function undefinedFunction455(int x) returns int {
    return missingFunction455(x); // @error
}

function undefinedVariable455() returns int {
    int y = missing455; // @error
    return y + undefinedFunction455(1);
}

function undefinedType455(Missing455 x) returns int { // @error // @warn
    return undefinedVariable455();
}

function run455() returns int => undefinedVariable455();

function undefinedFunction456(int x) returns int {
    return missingFunction456(x); // @error
}

function undefinedVariable456() returns int {
    int y = missing456; // @error
    return y + undefinedFunction456(1);
}

function undefinedType456(Missing456 x) returns int { // @error // @warn
    return undefinedVariable456();
}

function run456() returns int => undefinedVariable456();

function undefinedFunction457(int x) returns int {
    return missingFunction457(x); // @error
}

function undefinedVariable457() returns int {
    int y = missing457; // @error
    return y + undefinedFunction457(1);
}

function undefinedType457(Missing457 x) returns int { // @error // @warn
    return undefinedVariable457();
}

function run457() returns int => undefinedVariable457();

function undefinedFunction458(int x) returns int {
    return missingFunction458(x); // @error
}

function undefinedVariable458() returns int {
    int y = missing458; // @error
    return y + undefinedFunction458(1);
}

function undefinedType458(Missing458 x) returns int { // @error // @warn
    return undefinedVariable458();
}

function run458() returns int => undefinedVariable458();

function undefinedFunction459(int x) returns int {
    return missingFunction459(x); // @error
}

function undefinedVariable459() returns int {
    int y = missing459; // @error
    return y + undefinedFunction459(1);
}

function undefinedType459(Missing459 x) returns int { // @error // @warn
    return undefinedVariable459();
}

function run459() returns int => undefinedVariable459();

function undefinedFunction460(int x) returns int {
    return missingFunction460(x); // @error
}

function undefinedVariable460() returns int {
    int y = missing460; // @error
    return y + undefinedFunction460(1);
}

function undefinedType460(Missing460 x) returns int { // @error // @warn
    return undefinedVariable460();
}

function run460() returns int => undefinedVariable460();

function undefinedFunction461(int x) returns int {
    return missingFunction461(x); // @error
}

function undefinedVariable461() returns int {
    int y = missing461; // @error
    return y + undefinedFunction461(1);
}

function undefinedType461(Missing461 x) returns int { // @error // @warn
    return undefinedVariable461();
}

function run461() returns int => undefinedVariable461();

function undefinedFunction462(int x) returns int {
    return missingFunction462(x); // @error
}

function undefinedVariable462() returns int {
    int y = missing462; // @error
    return y + undefinedFunction462(1);
}

function undefinedType462(Missing462 x) returns int { // @error // @warn
    return undefinedVariable462();
}

function run462() returns int => undefinedVariable462();

function undefinedFunction463(int x) returns int {
    return missingFunction463(x); // @error
}

function undefinedVariable463() returns int {
    int y = missing463; // @error
    return y + undefinedFunction463(1);
}

function undefinedType463(Missing463 x) returns int { // @error // @warn
    return undefinedVariable463();
}

function run463() returns int => undefinedVariable463();

function undefinedFunction464(int x) returns int {
    return missingFunction464(x); // @error
}

function undefinedVariable464() returns int {
    int y = missing464; // @error
    return y + undefinedFunction464(1);
}

function undefinedType464(Missing464 x) returns int { // @error // @warn
    return undefinedVariable464();
}

function run464() returns int => undefinedVariable464();

function undefinedFunction465(int x) returns int {
    return missingFunction465(x); // @error
}

function undefinedVariable465() returns int {
    int y = missing465; // @error
    return y + undefinedFunction465(1);
}

function undefinedType465(Missing465 x) returns int { // @error // @warn
    return undefinedVariable465();
}

function run465() returns int => undefinedVariable465();

function undefinedFunction466(int x) returns int {
    return missingFunction466(x); // @error
}

function undefinedVariable466() returns int {
    int y = missing466; // @error
    return y + undefinedFunction466(1);
}

function undefinedType466(Missing466 x) returns int { // @error // @warn
    return undefinedVariable466();
}

function run466() returns int => undefinedVariable466();

function undefinedFunction467(int x) returns int {
    return missingFunction467(x); // @error
}

function undefinedVariable467() returns int {
    int y = missing467; // @error
    return y + undefinedFunction467(1);
}

function undefinedType467(Missing467 x) returns int { // @error // @warn
    return undefinedVariable467();
}

function run467() returns int => undefinedVariable467();

function undefinedFunction468(int x) returns int {
    return missingFunction468(x); // @error
}

function undefinedVariable468() returns int {
    int y = missing468; // @error
    return y + undefinedFunction468(1);
}

function undefinedType468(Missing468 x) returns int { // @error // @warn
    return undefinedVariable468();
}

function run468() returns int => undefinedVariable468();

function undefinedFunction469(int x) returns int {
    return missingFunction469(x); // @error
}

function undefinedVariable469() returns int {
    int y = missing469; // @error
    return y + undefinedFunction469(1);
}

function undefinedType469(Missing469 x) returns int { // @error // @warn
    return undefinedVariable469();
}

function run469() returns int => undefinedVariable469();

function undefinedFunction470(int x) returns int {
    return missingFunction470(x); // @error
}

function undefinedVariable470() returns int {
    int y = missing470; // @error
    return y + undefinedFunction470(1);
}

function undefinedType470(Missing470 x) returns int { // @error // @warn
    return undefinedVariable470();
}

function run470() returns int => undefinedVariable470();

function undefinedFunction471(int x) returns int {
    return missingFunction471(x); // @error
}

function undefinedVariable471() returns int {
    int y = missing471; // @error
    return y + undefinedFunction471(1);
}

function undefinedType471(Missing471 x) returns int { // @error // @warn
    return undefinedVariable471();
}

function run471() returns int => undefinedVariable471();

function undefinedFunction472(int x) returns int {
    return missingFunction472(x); // @error
}

function undefinedVariable472() returns int {
    int y = missing472; // @error
    return y + undefinedFunction472(1);
}

function undefinedType472(Missing472 x) returns int { // @error // @warn
    return undefinedVariable472();
}

function run472() returns int => undefinedVariable472();

function undefinedFunction473(int x) returns int {
    return missingFunction473(x); // @error
}

function undefinedVariable473() returns int {
    int y = missing473; // @error
    return y + undefinedFunction473(1);
}

function undefinedType473(Missing473 x) returns int { // @error // @warn
    return undefinedVariable473();
}

function run473() returns int => undefinedVariable473();

function undefinedFunction474(int x) returns int {
    return missingFunction474(x); // @error
}

function undefinedVariable474() returns int {
    int y = missing474; // @error
    return y + undefinedFunction474(1);
}

function undefinedType474(Missing474 x) returns int { // @error // @warn
    return undefinedVariable474();
}

function run474() returns int => undefinedVariable474();

function undefinedFunction475(int x) returns int {
    return missingFunction475(x); // @error
}

function undefinedVariable475() returns int {
    int y = missing475; // @error
    return y + undefinedFunction475(1);
}

function undefinedType475(Missing475 x) returns int { // @error // @warn
    return undefinedVariable475();
}

function run475() returns int => undefinedVariable475();

function undefinedFunction476(int x) returns int {
    return missingFunction476(x); // @error
}

function undefinedVariable476() returns int {
    int y = missing476; // @error
    return y + undefinedFunction476(1);
}

function undefinedType476(Missing476 x) returns int { // @error // @warn
    return undefinedVariable476();
}

function run476() returns int => undefinedVariable476();

function undefinedFunction477(int x) returns int {
    return missingFunction477(x); // @error
}

function undefinedVariable477() returns int {
    int y = missing477; // @error
    return y + undefinedFunction477(1);
}

function undefinedType477(Missing477 x) returns int { // @error // @warn
    return undefinedVariable477();
}

function run477() returns int => undefinedVariable477();

function undefinedFunction478(int x) returns int {
    return missingFunction478(x); // @error
}

function undefinedVariable478() returns int {
    int y = missing478; // @error
    return y + undefinedFunction478(1);
}

function undefinedType478(Missing478 x) returns int { // @error // @warn
    return undefinedVariable478();
}

function run478() returns int => undefinedVariable478();

function undefinedFunction479(int x) returns int {
    return missingFunction479(x); // @error
}

function undefinedVariable479() returns int {
    int y = missing479; // @error
    return y + undefinedFunction479(1);
}

function undefinedType479(Missing479 x) returns int { // @error // @warn
    return undefinedVariable479();
}

function run479() returns int => undefinedVariable479();

function undefinedFunction480(int x) returns int {
    return missingFunction480(x); // @error
}

function undefinedVariable480() returns int {
    int y = missing480; // @error
    return y + undefinedFunction480(1);
}

function undefinedType480(Missing480 x) returns int { // @error // @warn
    return undefinedVariable480();
}

function run480() returns int => undefinedVariable480();

function undefinedFunction481(int x) returns int {
    return missingFunction481(x); // @error
}

function undefinedVariable481() returns int {
    int y = missing481; // @error
    return y + undefinedFunction481(1);
}

function undefinedType481(Missing481 x) returns int { // @error // @warn
    return undefinedVariable481();
}

function run481() returns int => undefinedVariable481();

function undefinedFunction482(int x) returns int {
    return missingFunction482(x); // @error
}

function undefinedVariable482() returns int {
    int y = missing482; // @error
    return y + undefinedFunction482(1);
}

function undefinedType482(Missing482 x) returns int { // @error // @warn
    return undefinedVariable482();
}

function run482() returns int => undefinedVariable482();

function undefinedFunction483(int x) returns int {
    return missingFunction483(x); // @error
}

function undefinedVariable483() returns int {
    int y = missing483; // @error
    return y + undefinedFunction483(1);
}

function undefinedType483(Missing483 x) returns int { // @error // @warn
    return undefinedVariable483();
}

function run483() returns int => undefinedVariable483();

function undefinedFunction484(int x) returns int {
    return missingFunction484(x); // @error
}

function undefinedVariable484() returns int {
    int y = missing484; // @error
    return y + undefinedFunction484(1);
}

function undefinedType484(Missing484 x) returns int { // @error // @warn
    return undefinedVariable484();
}

function run484() returns int => undefinedVariable484();

function undefinedFunction485(int x) returns int {
    return missingFunction485(x); // @error
}

function undefinedVariable485() returns int {
    int y = missing485; // @error
    return y + undefinedFunction485(1);
}

function undefinedType485(Missing485 x) returns int { // @error // @warn
    return undefinedVariable485();
}

function run485() returns int => undefinedVariable485();

function undefinedFunction486(int x) returns int {
    return missingFunction486(x); // @error
}

function undefinedVariable486() returns int {
    int y = missing486; // @error
    return y + undefinedFunction486(1);
}

function undefinedType486(Missing486 x) returns int { // @error // @warn
    return undefinedVariable486();
}

function run486() returns int => undefinedVariable486();

function undefinedFunction487(int x) returns int {
    return missingFunction487(x); // @error
}

function undefinedVariable487() returns int {
    int y = missing487; // @error
    return y + undefinedFunction487(1);
}

function undefinedType487(Missing487 x) returns int { // @error // @warn
    return undefinedVariable487();
}

function run487() returns int => undefinedVariable487();

function undefinedFunction488(int x) returns int {
    return missingFunction488(x); // @error
}

function undefinedVariable488() returns int {
    int y = missing488; // @error
    return y + undefinedFunction488(1);
}

function undefinedType488(Missing488 x) returns int { // @error // @warn
    return undefinedVariable488();
}

function run488() returns int => undefinedVariable488();

function undefinedFunction489(int x) returns int {
    return missingFunction489(x); // @error
}

function undefinedVariable489() returns int {
    int y = missing489; // @error
    return y + undefinedFunction489(1);
}

function undefinedType489(Missing489 x) returns int { // @error // @warn
    return undefinedVariable489();
}

function run489() returns int => undefinedVariable489();

function undefinedFunction490(int x) returns int {
    return missingFunction490(x); // @error
}

function undefinedVariable490() returns int {
    int y = missing490; // @error
    return y + undefinedFunction490(1);
}

function undefinedType490(Missing490 x) returns int { // @error // @warn
    return undefinedVariable490();
}

function run490() returns int => undefinedVariable490();

function undefinedFunction491(int x) returns int {
    return missingFunction491(x); // @error
}

function undefinedVariable491() returns int {
    int y = missing491; // @error
    return y + undefinedFunction491(1);
}

function undefinedType491(Missing491 x) returns int { // @error // @warn
    return undefinedVariable491();
}

function run491() returns int => undefinedVariable491();

function undefinedFunction492(int x) returns int {
    return missingFunction492(x); // @error
}

function undefinedVariable492() returns int {
    int y = missing492; // @error
    return y + undefinedFunction492(1);
}

function undefinedType492(Missing492 x) returns int { // @error // @warn
    return undefinedVariable492();
}

function run492() returns int => undefinedVariable492();

function undefinedFunction493(int x) returns int {
    return missingFunction493(x); // @error
}

function undefinedVariable493() returns int {
    int y = missing493; // @error
    return y + undefinedFunction493(1);
}

function undefinedType493(Missing493 x) returns int { // @error // @warn
    return undefinedVariable493();
}

function run493() returns int => undefinedVariable493();

function undefinedFunction494(int x) returns int {
    return missingFunction494(x); // @error
}

function undefinedVariable494() returns int {
    int y = missing494; // @error
    return y + undefinedFunction494(1);
}

function undefinedType494(Missing494 x) returns int { // @error // @warn
    return undefinedVariable494();
}

function run494() returns int => undefinedVariable494();

function undefinedFunction495(int x) returns int {
    return missingFunction495(x); // @error
}

function undefinedVariable495() returns int {
    int y = missing495; // @error
    return y + undefinedFunction495(1);
}

function undefinedType495(Missing495 x) returns int { // @error // @warn
    return undefinedVariable495();
}

function run495() returns int => undefinedVariable495();

function undefinedFunction496(int x) returns int {
    return missingFunction496(x); // @error
}

function undefinedVariable496() returns int {
    int y = missing496; // @error
    return y + undefinedFunction496(1);
}

function undefinedType496(Missing496 x) returns int { // @error // @warn
    return undefinedVariable496();
}

function run496() returns int => undefinedVariable496();

function undefinedFunction497(int x) returns int {
    return missingFunction497(x); // @error
}

function undefinedVariable497() returns int {
    int y = missing497; // @error
    return y + undefinedFunction497(1);
}

function undefinedType497(Missing497 x) returns int { // @error // @warn
    return undefinedVariable497();
}

function run497() returns int => undefinedVariable497();

function undefinedFunction498(int x) returns int {
    return missingFunction498(x); // @error
}

function undefinedVariable498() returns int {
    int y = missing498; // @error
    return y + undefinedFunction498(1);
}

function undefinedType498(Missing498 x) returns int { // @error // @warn
    return undefinedVariable498();
}

function run498() returns int => undefinedVariable498();

function undefinedFunction499(int x) returns int {
    return missingFunction499(x); // @error
}

function undefinedVariable499() returns int {
    int y = missing499; // @error
    return y + undefinedFunction499(1);
}

function undefinedType499(Missing499 x) returns int { // @error // @warn
    return undefinedVariable499();
}

function run499() returns int => undefinedVariable499();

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

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    total += chunk2();
    total += chunk3();
    total += chunk4();
    io:println(total);
}
