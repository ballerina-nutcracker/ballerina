// Copyright (c) 2027, WSO2 LLC. (http://www.wso2.com).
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


function missingCloseBrace0(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function missingOpenBrace0(int x) returns int {
    if x > 0
        return x; // @error
    }
    return 0;
}

function extraCloseBrace0(int x) returns int {
    return x;
}
}

function run0() returns int => missingCloseBrace0(1); // @error

function missingCloseBrace1(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function missingOpenBrace1(int x) returns int {
    if x > 0
        return x; // @error
    }
    return 0;
}

function extraCloseBrace1(int x) returns int {
    return x;
}
}

function run1() returns int => missingCloseBrace1(1); // @error

function missingCloseBrace2(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function missingOpenBrace2(int x) returns int {
    if x > 0
        return x; // @error
    }
    return 0;
}

function extraCloseBrace2(int x) returns int {
    return x;
}
}

function run2() returns int => missingCloseBrace2(1); // @error

function missingCloseBrace3(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function missingOpenBrace3(int x) returns int {
    if x > 0
        return x; // @error
    }
    return 0;
}

function extraCloseBrace3(int x) returns int {
    return x;
}
}

function run3() returns int => missingCloseBrace3(1); // @error

function missingCloseBrace4(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function missingOpenBrace4(int x) returns int {
    if x > 0
        return x; // @error
    }
    return 0;
}

function extraCloseBrace4(int x) returns int {
    return x;
}
}

function run4() returns int => missingCloseBrace4(1); // @error

function missingCloseBrace5(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace5(int x) returns int {
    return x;
}
}

function run5() returns int => missingCloseBrace5(1); // @error

function missingCloseBrace6(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace6(int x) returns int {
    return x;
}
}

function run6() returns int => missingCloseBrace6(1); // @error

function missingCloseBrace7(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace7(int x) returns int {
    return x;
}
}

function run7() returns int => missingCloseBrace7(1); // @error

function missingCloseBrace8(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace8(int x) returns int {
    return x;
}
}

function run8() returns int => missingCloseBrace8(1); // @error

function missingCloseBrace9(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace9(int x) returns int {
    return x;
}
}

function run9() returns int => missingCloseBrace9(1); // @error

function missingCloseBrace10(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace10(int x) returns int {
    return x;
}
}

function run10() returns int => missingCloseBrace10(1); // @error

function missingCloseBrace11(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace11(int x) returns int {
    return x;
}
}

function run11() returns int => missingCloseBrace11(1); // @error

function missingCloseBrace12(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace12(int x) returns int {
    return x;
}
}

function run12() returns int => missingCloseBrace12(1); // @error

function missingCloseBrace13(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace13(int x) returns int {
    return x;
}
}

function run13() returns int => missingCloseBrace13(1); // @error

function missingCloseBrace14(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace14(int x) returns int {
    return x;
}
}

function run14() returns int => missingCloseBrace14(1); // @error

function missingCloseBrace15(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace15(int x) returns int {
    return x;
}
}

function run15() returns int => missingCloseBrace15(1); // @error

function missingCloseBrace16(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace16(int x) returns int {
    return x;
}
}

function run16() returns int => missingCloseBrace16(1); // @error

function missingCloseBrace17(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace17(int x) returns int {
    return x;
}
}

function run17() returns int => missingCloseBrace17(1); // @error

function missingCloseBrace18(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace18(int x) returns int {
    return x;
}
}

function run18() returns int => missingCloseBrace18(1); // @error

function missingCloseBrace19(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function extraCloseBrace19(int x) returns int {
    return x;
}
}

function run19() returns int => missingCloseBrace19(1); // @error

function missingCloseBrace20(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run20() returns int => missingCloseBrace20(1);

function missingCloseBrace21(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run21() returns int => missingCloseBrace21(1);

function missingCloseBrace22(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run22() returns int => missingCloseBrace22(1);

function missingCloseBrace23(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run23() returns int => missingCloseBrace23(1);

function missingCloseBrace24(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run24() returns int => missingCloseBrace24(1);

function missingCloseBrace25(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run25() returns int => missingCloseBrace25(1);

function missingCloseBrace26(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run26() returns int => missingCloseBrace26(1);

function missingCloseBrace27(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run27() returns int => missingCloseBrace27(1);

function missingCloseBrace28(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run28() returns int => missingCloseBrace28(1);

function missingCloseBrace29(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run29() returns int => missingCloseBrace29(1);

function missingCloseBrace30(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run30() returns int => missingCloseBrace30(1);

function missingCloseBrace31(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run31() returns int => missingCloseBrace31(1);

function missingCloseBrace32(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run32() returns int => missingCloseBrace32(1);

function missingCloseBrace33(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run33() returns int => missingCloseBrace33(1);

function missingCloseBrace34(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run34() returns int => missingCloseBrace34(1);

function missingCloseBrace35(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run35() returns int => missingCloseBrace35(1);

function missingCloseBrace36(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run36() returns int => missingCloseBrace36(1);

function missingCloseBrace37(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run37() returns int => missingCloseBrace37(1);

function missingCloseBrace38(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run38() returns int => missingCloseBrace38(1);

function missingCloseBrace39(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run39() returns int => missingCloseBrace39(1);

function missingCloseBrace40(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run40() returns int => missingCloseBrace40(1);

function missingCloseBrace41(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run41() returns int => missingCloseBrace41(1);

function missingCloseBrace42(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run42() returns int => missingCloseBrace42(1);

function missingCloseBrace43(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run43() returns int => missingCloseBrace43(1);

function missingCloseBrace44(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run44() returns int => missingCloseBrace44(1);

function missingCloseBrace45(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run45() returns int => missingCloseBrace45(1);

function missingCloseBrace46(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run46() returns int => missingCloseBrace46(1);

function missingCloseBrace47(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run47() returns int => missingCloseBrace47(1);

function missingCloseBrace48(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run48() returns int => missingCloseBrace48(1);

function missingCloseBrace49(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run49() returns int => missingCloseBrace49(1);

function missingCloseBrace50(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run50() returns int => missingCloseBrace50(1);

function missingCloseBrace51(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run51() returns int => missingCloseBrace51(1);

function missingCloseBrace52(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run52() returns int => missingCloseBrace52(1);

function missingCloseBrace53(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run53() returns int => missingCloseBrace53(1);

function missingCloseBrace54(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run54() returns int => missingCloseBrace54(1);

function missingCloseBrace55(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run55() returns int => missingCloseBrace55(1);

function missingCloseBrace56(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run56() returns int => missingCloseBrace56(1);

function missingCloseBrace57(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run57() returns int => missingCloseBrace57(1);

function missingCloseBrace58(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run58() returns int => missingCloseBrace58(1);

function missingCloseBrace59(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run59() returns int => missingCloseBrace59(1);

function missingCloseBrace60(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run60() returns int => missingCloseBrace60(1);

function missingCloseBrace61(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run61() returns int => missingCloseBrace61(1);

function missingCloseBrace62(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run62() returns int => missingCloseBrace62(1);

function missingCloseBrace63(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run63() returns int => missingCloseBrace63(1);

function missingCloseBrace64(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run64() returns int => missingCloseBrace64(1);

function missingCloseBrace65(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run65() returns int => missingCloseBrace65(1);

function missingCloseBrace66(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run66() returns int => missingCloseBrace66(1);

function missingCloseBrace67(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run67() returns int => missingCloseBrace67(1);

function missingCloseBrace68(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run68() returns int => missingCloseBrace68(1);

function missingCloseBrace69(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run69() returns int => missingCloseBrace69(1);

function missingCloseBrace70(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run70() returns int => missingCloseBrace70(1);

function missingCloseBrace71(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run71() returns int => missingCloseBrace71(1);

function missingCloseBrace72(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run72() returns int => missingCloseBrace72(1);

function missingCloseBrace73(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run73() returns int => missingCloseBrace73(1);

function missingCloseBrace74(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run74() returns int => missingCloseBrace74(1);

function missingCloseBrace75(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run75() returns int => missingCloseBrace75(1);

function missingCloseBrace76(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run76() returns int => missingCloseBrace76(1);

function missingCloseBrace77(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run77() returns int => missingCloseBrace77(1);

function missingCloseBrace78(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run78() returns int => missingCloseBrace78(1);

function missingCloseBrace79(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run79() returns int => missingCloseBrace79(1);

function missingCloseBrace80(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run80() returns int => missingCloseBrace80(1);

function missingCloseBrace81(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run81() returns int => missingCloseBrace81(1);

function missingCloseBrace82(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run82() returns int => missingCloseBrace82(1);

function missingCloseBrace83(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run83() returns int => missingCloseBrace83(1);

function missingCloseBrace84(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run84() returns int => missingCloseBrace84(1);

function missingCloseBrace85(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run85() returns int => missingCloseBrace85(1);

function missingCloseBrace86(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run86() returns int => missingCloseBrace86(1);

function missingCloseBrace87(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run87() returns int => missingCloseBrace87(1);

function missingCloseBrace88(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run88() returns int => missingCloseBrace88(1);

function missingCloseBrace89(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run89() returns int => missingCloseBrace89(1);

function missingCloseBrace90(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run90() returns int => missingCloseBrace90(1);

function missingCloseBrace91(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run91() returns int => missingCloseBrace91(1);

function missingCloseBrace92(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run92() returns int => missingCloseBrace92(1);

function missingCloseBrace93(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run93() returns int => missingCloseBrace93(1);

function missingCloseBrace94(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run94() returns int => missingCloseBrace94(1);

function missingCloseBrace95(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run95() returns int => missingCloseBrace95(1);

function missingCloseBrace96(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run96() returns int => missingCloseBrace96(1);

function missingCloseBrace97(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run97() returns int => missingCloseBrace97(1);

function missingCloseBrace98(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run98() returns int => missingCloseBrace98(1);

function missingCloseBrace99(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run99() returns int => missingCloseBrace99(1);

function missingCloseBrace100(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run100() returns int => missingCloseBrace100(1);

function missingCloseBrace101(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run101() returns int => missingCloseBrace101(1);

function missingCloseBrace102(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run102() returns int => missingCloseBrace102(1);

function missingCloseBrace103(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run103() returns int => missingCloseBrace103(1);

function missingCloseBrace104(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run104() returns int => missingCloseBrace104(1);

function missingCloseBrace105(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run105() returns int => missingCloseBrace105(1);

function missingCloseBrace106(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run106() returns int => missingCloseBrace106(1);

function missingCloseBrace107(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run107() returns int => missingCloseBrace107(1);

function missingCloseBrace108(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run108() returns int => missingCloseBrace108(1);

function missingCloseBrace109(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run109() returns int => missingCloseBrace109(1);

function missingCloseBrace110(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run110() returns int => missingCloseBrace110(1);

function missingCloseBrace111(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run111() returns int => missingCloseBrace111(1);

function missingCloseBrace112(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run112() returns int => missingCloseBrace112(1);

function missingCloseBrace113(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run113() returns int => missingCloseBrace113(1);

function missingCloseBrace114(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run114() returns int => missingCloseBrace114(1);

function missingCloseBrace115(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run115() returns int => missingCloseBrace115(1);

function missingCloseBrace116(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run116() returns int => missingCloseBrace116(1);

function missingCloseBrace117(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run117() returns int => missingCloseBrace117(1);

function missingCloseBrace118(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run118() returns int => missingCloseBrace118(1);

function missingCloseBrace119(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run119() returns int => missingCloseBrace119(1);

function missingCloseBrace120(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run120() returns int => missingCloseBrace120(1);

function missingCloseBrace121(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run121() returns int => missingCloseBrace121(1);

function missingCloseBrace122(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run122() returns int => missingCloseBrace122(1);

function missingCloseBrace123(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run123() returns int => missingCloseBrace123(1);

function missingCloseBrace124(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run124() returns int => missingCloseBrace124(1);

function missingCloseBrace125(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run125() returns int => missingCloseBrace125(1);

function missingCloseBrace126(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run126() returns int => missingCloseBrace126(1);

function missingCloseBrace127(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run127() returns int => missingCloseBrace127(1);

function missingCloseBrace128(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run128() returns int => missingCloseBrace128(1);

function missingCloseBrace129(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run129() returns int => missingCloseBrace129(1);

function missingCloseBrace130(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run130() returns int => missingCloseBrace130(1);

function missingCloseBrace131(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run131() returns int => missingCloseBrace131(1);

function missingCloseBrace132(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run132() returns int => missingCloseBrace132(1);

function missingCloseBrace133(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run133() returns int => missingCloseBrace133(1);

function missingCloseBrace134(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run134() returns int => missingCloseBrace134(1);

function missingCloseBrace135(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run135() returns int => missingCloseBrace135(1);

function missingCloseBrace136(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run136() returns int => missingCloseBrace136(1);

function missingCloseBrace137(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run137() returns int => missingCloseBrace137(1);

function missingCloseBrace138(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run138() returns int => missingCloseBrace138(1);

function missingCloseBrace139(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run139() returns int => missingCloseBrace139(1);

function missingCloseBrace140(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run140() returns int => missingCloseBrace140(1);

function missingCloseBrace141(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run141() returns int => missingCloseBrace141(1);

function missingCloseBrace142(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run142() returns int => missingCloseBrace142(1);

function missingCloseBrace143(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run143() returns int => missingCloseBrace143(1);

function missingCloseBrace144(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run144() returns int => missingCloseBrace144(1);

function missingCloseBrace145(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run145() returns int => missingCloseBrace145(1);

function missingCloseBrace146(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run146() returns int => missingCloseBrace146(1);

function missingCloseBrace147(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run147() returns int => missingCloseBrace147(1);

function missingCloseBrace148(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run148() returns int => missingCloseBrace148(1);

function missingCloseBrace149(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run149() returns int => missingCloseBrace149(1);

function missingCloseBrace150(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run150() returns int => missingCloseBrace150(1);

function missingCloseBrace151(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run151() returns int => missingCloseBrace151(1);

function missingCloseBrace152(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run152() returns int => missingCloseBrace152(1);

function missingCloseBrace153(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run153() returns int => missingCloseBrace153(1);

function missingCloseBrace154(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run154() returns int => missingCloseBrace154(1);

function missingCloseBrace155(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run155() returns int => missingCloseBrace155(1);

function missingCloseBrace156(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run156() returns int => missingCloseBrace156(1);

function missingCloseBrace157(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run157() returns int => missingCloseBrace157(1);

function missingCloseBrace158(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run158() returns int => missingCloseBrace158(1);

function missingCloseBrace159(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run159() returns int => missingCloseBrace159(1);

function missingCloseBrace160(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run160() returns int => missingCloseBrace160(1);

function missingCloseBrace161(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run161() returns int => missingCloseBrace161(1);

function missingCloseBrace162(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run162() returns int => missingCloseBrace162(1);

function missingCloseBrace163(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run163() returns int => missingCloseBrace163(1);

function missingCloseBrace164(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run164() returns int => missingCloseBrace164(1);

function missingCloseBrace165(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run165() returns int => missingCloseBrace165(1);

function missingCloseBrace166(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run166() returns int => missingCloseBrace166(1);

function missingCloseBrace167(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run167() returns int => missingCloseBrace167(1);

function missingCloseBrace168(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run168() returns int => missingCloseBrace168(1);

function missingCloseBrace169(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run169() returns int => missingCloseBrace169(1);

function missingCloseBrace170(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run170() returns int => missingCloseBrace170(1);

function missingCloseBrace171(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run171() returns int => missingCloseBrace171(1);

function missingCloseBrace172(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run172() returns int => missingCloseBrace172(1);

function missingCloseBrace173(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run173() returns int => missingCloseBrace173(1);

function missingCloseBrace174(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run174() returns int => missingCloseBrace174(1);

function missingCloseBrace175(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run175() returns int => missingCloseBrace175(1);

function missingCloseBrace176(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run176() returns int => missingCloseBrace176(1);

function missingCloseBrace177(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run177() returns int => missingCloseBrace177(1);

function missingCloseBrace178(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run178() returns int => missingCloseBrace178(1);

function missingCloseBrace179(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run179() returns int => missingCloseBrace179(1);

function missingCloseBrace180(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run180() returns int => missingCloseBrace180(1);

function missingCloseBrace181(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run181() returns int => missingCloseBrace181(1);

function missingCloseBrace182(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run182() returns int => missingCloseBrace182(1);

function missingCloseBrace183(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run183() returns int => missingCloseBrace183(1);

function missingCloseBrace184(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run184() returns int => missingCloseBrace184(1);

function missingCloseBrace185(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run185() returns int => missingCloseBrace185(1);

function missingCloseBrace186(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run186() returns int => missingCloseBrace186(1);

function missingCloseBrace187(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run187() returns int => missingCloseBrace187(1);

function missingCloseBrace188(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run188() returns int => missingCloseBrace188(1);

function missingCloseBrace189(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run189() returns int => missingCloseBrace189(1);

function missingCloseBrace190(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run190() returns int => missingCloseBrace190(1);

function missingCloseBrace191(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run191() returns int => missingCloseBrace191(1);

function missingCloseBrace192(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run192() returns int => missingCloseBrace192(1);

function missingCloseBrace193(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run193() returns int => missingCloseBrace193(1);

function missingCloseBrace194(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run194() returns int => missingCloseBrace194(1);

function missingCloseBrace195(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run195() returns int => missingCloseBrace195(1);

function missingCloseBrace196(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run196() returns int => missingCloseBrace196(1);

function missingCloseBrace197(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run197() returns int => missingCloseBrace197(1);

function missingCloseBrace198(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run198() returns int => missingCloseBrace198(1);

function missingCloseBrace199(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run199() returns int => missingCloseBrace199(1);

function missingCloseBrace200(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run200() returns int => missingCloseBrace200(1);

function missingCloseBrace201(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run201() returns int => missingCloseBrace201(1);

function missingCloseBrace202(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run202() returns int => missingCloseBrace202(1);

function missingCloseBrace203(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run203() returns int => missingCloseBrace203(1);

function missingCloseBrace204(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run204() returns int => missingCloseBrace204(1);

function missingCloseBrace205(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run205() returns int => missingCloseBrace205(1);

function missingCloseBrace206(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run206() returns int => missingCloseBrace206(1);

function missingCloseBrace207(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run207() returns int => missingCloseBrace207(1);

function missingCloseBrace208(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run208() returns int => missingCloseBrace208(1);

function missingCloseBrace209(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run209() returns int => missingCloseBrace209(1);

function missingCloseBrace210(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run210() returns int => missingCloseBrace210(1);

function missingCloseBrace211(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run211() returns int => missingCloseBrace211(1);

function missingCloseBrace212(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run212() returns int => missingCloseBrace212(1);

function missingCloseBrace213(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run213() returns int => missingCloseBrace213(1);

function missingCloseBrace214(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run214() returns int => missingCloseBrace214(1);

function missingCloseBrace215(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run215() returns int => missingCloseBrace215(1);

function missingCloseBrace216(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run216() returns int => missingCloseBrace216(1);

function missingCloseBrace217(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run217() returns int => missingCloseBrace217(1);

function missingCloseBrace218(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run218() returns int => missingCloseBrace218(1);

function missingCloseBrace219(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run219() returns int => missingCloseBrace219(1);

function missingCloseBrace220(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run220() returns int => missingCloseBrace220(1);

function missingCloseBrace221(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run221() returns int => missingCloseBrace221(1);

function missingCloseBrace222(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run222() returns int => missingCloseBrace222(1);

function missingCloseBrace223(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run223() returns int => missingCloseBrace223(1);

function missingCloseBrace224(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run224() returns int => missingCloseBrace224(1);

function missingCloseBrace225(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run225() returns int => missingCloseBrace225(1);

function missingCloseBrace226(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run226() returns int => missingCloseBrace226(1);

function missingCloseBrace227(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run227() returns int => missingCloseBrace227(1);

function missingCloseBrace228(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run228() returns int => missingCloseBrace228(1);

function missingCloseBrace229(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run229() returns int => missingCloseBrace229(1);

function missingCloseBrace230(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run230() returns int => missingCloseBrace230(1);

function missingCloseBrace231(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run231() returns int => missingCloseBrace231(1);

function missingCloseBrace232(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run232() returns int => missingCloseBrace232(1);

function missingCloseBrace233(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run233() returns int => missingCloseBrace233(1);

function missingCloseBrace234(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run234() returns int => missingCloseBrace234(1);

function missingCloseBrace235(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run235() returns int => missingCloseBrace235(1);

function missingCloseBrace236(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run236() returns int => missingCloseBrace236(1);

function missingCloseBrace237(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run237() returns int => missingCloseBrace237(1);

function missingCloseBrace238(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run238() returns int => missingCloseBrace238(1);

function missingCloseBrace239(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run239() returns int => missingCloseBrace239(1);

function missingCloseBrace240(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run240() returns int => missingCloseBrace240(1);

function missingCloseBrace241(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run241() returns int => missingCloseBrace241(1);

function missingCloseBrace242(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run242() returns int => missingCloseBrace242(1);

function missingCloseBrace243(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run243() returns int => missingCloseBrace243(1);

function missingCloseBrace244(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run244() returns int => missingCloseBrace244(1);

function missingCloseBrace245(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run245() returns int => missingCloseBrace245(1);

function missingCloseBrace246(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run246() returns int => missingCloseBrace246(1);

function missingCloseBrace247(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run247() returns int => missingCloseBrace247(1);

function missingCloseBrace248(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run248() returns int => missingCloseBrace248(1);

function missingCloseBrace249(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run249() returns int => missingCloseBrace249(1);

function missingCloseBrace250(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run250() returns int => missingCloseBrace250(1);

function missingCloseBrace251(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run251() returns int => missingCloseBrace251(1);

function missingCloseBrace252(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run252() returns int => missingCloseBrace252(1);

function missingCloseBrace253(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run253() returns int => missingCloseBrace253(1);

function missingCloseBrace254(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run254() returns int => missingCloseBrace254(1);

function missingCloseBrace255(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run255() returns int => missingCloseBrace255(1);

function missingCloseBrace256(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run256() returns int => missingCloseBrace256(1);

function missingCloseBrace257(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run257() returns int => missingCloseBrace257(1);

function missingCloseBrace258(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run258() returns int => missingCloseBrace258(1);

function missingCloseBrace259(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run259() returns int => missingCloseBrace259(1);

function missingCloseBrace260(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run260() returns int => missingCloseBrace260(1);

function missingCloseBrace261(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run261() returns int => missingCloseBrace261(1);

function missingCloseBrace262(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run262() returns int => missingCloseBrace262(1);

function missingCloseBrace263(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run263() returns int => missingCloseBrace263(1);

function missingCloseBrace264(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run264() returns int => missingCloseBrace264(1);

function missingCloseBrace265(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run265() returns int => missingCloseBrace265(1);

function missingCloseBrace266(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run266() returns int => missingCloseBrace266(1);

function missingCloseBrace267(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run267() returns int => missingCloseBrace267(1);

function missingCloseBrace268(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run268() returns int => missingCloseBrace268(1);

function missingCloseBrace269(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run269() returns int => missingCloseBrace269(1);

function missingCloseBrace270(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run270() returns int => missingCloseBrace270(1);

function missingCloseBrace271(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run271() returns int => missingCloseBrace271(1);

function missingCloseBrace272(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run272() returns int => missingCloseBrace272(1);

function missingCloseBrace273(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run273() returns int => missingCloseBrace273(1);

function missingCloseBrace274(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run274() returns int => missingCloseBrace274(1);

function missingCloseBrace275(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run275() returns int => missingCloseBrace275(1);

function missingCloseBrace276(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run276() returns int => missingCloseBrace276(1);

function missingCloseBrace277(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run277() returns int => missingCloseBrace277(1);

function missingCloseBrace278(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run278() returns int => missingCloseBrace278(1);

function missingCloseBrace279(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run279() returns int => missingCloseBrace279(1);

function missingCloseBrace280(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run280() returns int => missingCloseBrace280(1);

function missingCloseBrace281(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run281() returns int => missingCloseBrace281(1);

function missingCloseBrace282(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run282() returns int => missingCloseBrace282(1);

function missingCloseBrace283(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run283() returns int => missingCloseBrace283(1);

function missingCloseBrace284(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run284() returns int => missingCloseBrace284(1);

function missingCloseBrace285(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run285() returns int => missingCloseBrace285(1);

function missingCloseBrace286(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run286() returns int => missingCloseBrace286(1);

function missingCloseBrace287(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run287() returns int => missingCloseBrace287(1);

function missingCloseBrace288(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run288() returns int => missingCloseBrace288(1);

function missingCloseBrace289(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run289() returns int => missingCloseBrace289(1);

function missingCloseBrace290(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run290() returns int => missingCloseBrace290(1);

function missingCloseBrace291(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run291() returns int => missingCloseBrace291(1);

function missingCloseBrace292(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run292() returns int => missingCloseBrace292(1);

function missingCloseBrace293(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run293() returns int => missingCloseBrace293(1);

function missingCloseBrace294(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run294() returns int => missingCloseBrace294(1);

function missingCloseBrace295(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run295() returns int => missingCloseBrace295(1);

function missingCloseBrace296(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run296() returns int => missingCloseBrace296(1);

function missingCloseBrace297(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run297() returns int => missingCloseBrace297(1);

function missingCloseBrace298(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run298() returns int => missingCloseBrace298(1);

function missingCloseBrace299(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run299() returns int => missingCloseBrace299(1);

function missingCloseBrace300(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run300() returns int => missingCloseBrace300(1);

function missingCloseBrace301(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run301() returns int => missingCloseBrace301(1);

function missingCloseBrace302(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run302() returns int => missingCloseBrace302(1);

function missingCloseBrace303(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run303() returns int => missingCloseBrace303(1);

function missingCloseBrace304(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run304() returns int => missingCloseBrace304(1);

function missingCloseBrace305(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run305() returns int => missingCloseBrace305(1);

function missingCloseBrace306(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run306() returns int => missingCloseBrace306(1);

function missingCloseBrace307(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run307() returns int => missingCloseBrace307(1);

function missingCloseBrace308(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run308() returns int => missingCloseBrace308(1);

function missingCloseBrace309(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run309() returns int => missingCloseBrace309(1);

function missingCloseBrace310(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run310() returns int => missingCloseBrace310(1);

function missingCloseBrace311(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run311() returns int => missingCloseBrace311(1);

function missingCloseBrace312(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run312() returns int => missingCloseBrace312(1);

function missingCloseBrace313(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run313() returns int => missingCloseBrace313(1);

function missingCloseBrace314(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run314() returns int => missingCloseBrace314(1);

function missingCloseBrace315(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run315() returns int => missingCloseBrace315(1);

function missingCloseBrace316(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run316() returns int => missingCloseBrace316(1);

function missingCloseBrace317(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run317() returns int => missingCloseBrace317(1);

function missingCloseBrace318(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run318() returns int => missingCloseBrace318(1);

function missingCloseBrace319(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run319() returns int => missingCloseBrace319(1);

function missingCloseBrace320(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run320() returns int => missingCloseBrace320(1);

function missingCloseBrace321(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run321() returns int => missingCloseBrace321(1);

function missingCloseBrace322(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run322() returns int => missingCloseBrace322(1);

function missingCloseBrace323(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run323() returns int => missingCloseBrace323(1);

function missingCloseBrace324(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run324() returns int => missingCloseBrace324(1);

function missingCloseBrace325(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run325() returns int => missingCloseBrace325(1);

function missingCloseBrace326(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run326() returns int => missingCloseBrace326(1);

function missingCloseBrace327(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run327() returns int => missingCloseBrace327(1);

function missingCloseBrace328(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run328() returns int => missingCloseBrace328(1);

function missingCloseBrace329(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run329() returns int => missingCloseBrace329(1);

function missingCloseBrace330(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run330() returns int => missingCloseBrace330(1);

function missingCloseBrace331(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run331() returns int => missingCloseBrace331(1);

function missingCloseBrace332(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run332() returns int => missingCloseBrace332(1);

function missingCloseBrace333(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run333() returns int => missingCloseBrace333(1);

function missingCloseBrace334(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run334() returns int => missingCloseBrace334(1);

function missingCloseBrace335(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run335() returns int => missingCloseBrace335(1);

function missingCloseBrace336(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run336() returns int => missingCloseBrace336(1);

function missingCloseBrace337(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run337() returns int => missingCloseBrace337(1);

function missingCloseBrace338(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run338() returns int => missingCloseBrace338(1);

function missingCloseBrace339(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run339() returns int => missingCloseBrace339(1);

function missingCloseBrace340(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run340() returns int => missingCloseBrace340(1);

function missingCloseBrace341(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run341() returns int => missingCloseBrace341(1);

function missingCloseBrace342(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run342() returns int => missingCloseBrace342(1);

function missingCloseBrace343(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run343() returns int => missingCloseBrace343(1);

function missingCloseBrace344(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run344() returns int => missingCloseBrace344(1);

function missingCloseBrace345(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run345() returns int => missingCloseBrace345(1);

function missingCloseBrace346(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run346() returns int => missingCloseBrace346(1);

function missingCloseBrace347(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run347() returns int => missingCloseBrace347(1);

function missingCloseBrace348(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run348() returns int => missingCloseBrace348(1);

function missingCloseBrace349(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run349() returns int => missingCloseBrace349(1);

function missingCloseBrace350(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run350() returns int => missingCloseBrace350(1);

function missingCloseBrace351(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run351() returns int => missingCloseBrace351(1);

function missingCloseBrace352(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run352() returns int => missingCloseBrace352(1);

function missingCloseBrace353(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run353() returns int => missingCloseBrace353(1);

function missingCloseBrace354(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run354() returns int => missingCloseBrace354(1);

function missingCloseBrace355(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run355() returns int => missingCloseBrace355(1);

function missingCloseBrace356(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run356() returns int => missingCloseBrace356(1);

function missingCloseBrace357(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run357() returns int => missingCloseBrace357(1);

function missingCloseBrace358(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run358() returns int => missingCloseBrace358(1);

function missingCloseBrace359(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run359() returns int => missingCloseBrace359(1);

function missingCloseBrace360(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run360() returns int => missingCloseBrace360(1);

function missingCloseBrace361(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run361() returns int => missingCloseBrace361(1);

function missingCloseBrace362(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run362() returns int => missingCloseBrace362(1);

function missingCloseBrace363(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run363() returns int => missingCloseBrace363(1);

function missingCloseBrace364(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run364() returns int => missingCloseBrace364(1);

function missingCloseBrace365(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run365() returns int => missingCloseBrace365(1);

function missingCloseBrace366(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run366() returns int => missingCloseBrace366(1);

function missingCloseBrace367(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run367() returns int => missingCloseBrace367(1);

function missingCloseBrace368(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run368() returns int => missingCloseBrace368(1);

function missingCloseBrace369(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run369() returns int => missingCloseBrace369(1);

function missingCloseBrace370(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run370() returns int => missingCloseBrace370(1);

function missingCloseBrace371(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run371() returns int => missingCloseBrace371(1);

function missingCloseBrace372(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run372() returns int => missingCloseBrace372(1);

function missingCloseBrace373(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run373() returns int => missingCloseBrace373(1);

function missingCloseBrace374(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run374() returns int => missingCloseBrace374(1);

function missingCloseBrace375(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run375() returns int => missingCloseBrace375(1);

function missingCloseBrace376(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run376() returns int => missingCloseBrace376(1);

function missingCloseBrace377(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run377() returns int => missingCloseBrace377(1);

function missingCloseBrace378(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run378() returns int => missingCloseBrace378(1);

function missingCloseBrace379(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run379() returns int => missingCloseBrace379(1);

function missingCloseBrace380(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run380() returns int => missingCloseBrace380(1);

function missingCloseBrace381(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run381() returns int => missingCloseBrace381(1);

function missingCloseBrace382(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run382() returns int => missingCloseBrace382(1);

function missingCloseBrace383(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run383() returns int => missingCloseBrace383(1);

function missingCloseBrace384(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run384() returns int => missingCloseBrace384(1);

function missingCloseBrace385(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run385() returns int => missingCloseBrace385(1);

function missingCloseBrace386(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run386() returns int => missingCloseBrace386(1);

function missingCloseBrace387(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run387() returns int => missingCloseBrace387(1);

function missingCloseBrace388(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run388() returns int => missingCloseBrace388(1);

function missingCloseBrace389(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run389() returns int => missingCloseBrace389(1);

function missingCloseBrace390(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run390() returns int => missingCloseBrace390(1);

function missingCloseBrace391(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run391() returns int => missingCloseBrace391(1);

function missingCloseBrace392(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run392() returns int => missingCloseBrace392(1);

function missingCloseBrace393(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run393() returns int => missingCloseBrace393(1);

function missingCloseBrace394(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run394() returns int => missingCloseBrace394(1);

function missingCloseBrace395(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run395() returns int => missingCloseBrace395(1);

function missingCloseBrace396(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run396() returns int => missingCloseBrace396(1);

function missingCloseBrace397(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run397() returns int => missingCloseBrace397(1);

function missingCloseBrace398(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run398() returns int => missingCloseBrace398(1);

function missingCloseBrace399(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run399() returns int => missingCloseBrace399(1);

function missingCloseBrace400(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run400() returns int => missingCloseBrace400(1);

function missingCloseBrace401(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run401() returns int => missingCloseBrace401(1);

function missingCloseBrace402(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run402() returns int => missingCloseBrace402(1);

function missingCloseBrace403(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run403() returns int => missingCloseBrace403(1);

function missingCloseBrace404(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run404() returns int => missingCloseBrace404(1);

function missingCloseBrace405(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run405() returns int => missingCloseBrace405(1);

function missingCloseBrace406(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run406() returns int => missingCloseBrace406(1);

function missingCloseBrace407(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run407() returns int => missingCloseBrace407(1);

function missingCloseBrace408(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run408() returns int => missingCloseBrace408(1);

function missingCloseBrace409(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run409() returns int => missingCloseBrace409(1);

function missingCloseBrace410(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run410() returns int => missingCloseBrace410(1);

function missingCloseBrace411(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run411() returns int => missingCloseBrace411(1);

function missingCloseBrace412(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run412() returns int => missingCloseBrace412(1);

function missingCloseBrace413(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run413() returns int => missingCloseBrace413(1);

function missingCloseBrace414(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run414() returns int => missingCloseBrace414(1);

function missingCloseBrace415(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run415() returns int => missingCloseBrace415(1);

function missingCloseBrace416(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run416() returns int => missingCloseBrace416(1);

function missingCloseBrace417(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run417() returns int => missingCloseBrace417(1);

function missingCloseBrace418(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run418() returns int => missingCloseBrace418(1);

function missingCloseBrace419(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run419() returns int => missingCloseBrace419(1);

function missingCloseBrace420(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run420() returns int => missingCloseBrace420(1);

function missingCloseBrace421(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run421() returns int => missingCloseBrace421(1);

function missingCloseBrace422(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run422() returns int => missingCloseBrace422(1);

function missingCloseBrace423(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run423() returns int => missingCloseBrace423(1);

function missingCloseBrace424(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run424() returns int => missingCloseBrace424(1);

function missingCloseBrace425(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run425() returns int => missingCloseBrace425(1);

function missingCloseBrace426(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run426() returns int => missingCloseBrace426(1);

function missingCloseBrace427(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run427() returns int => missingCloseBrace427(1);

function missingCloseBrace428(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run428() returns int => missingCloseBrace428(1);

function missingCloseBrace429(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run429() returns int => missingCloseBrace429(1);

function missingCloseBrace430(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run430() returns int => missingCloseBrace430(1);

function missingCloseBrace431(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run431() returns int => missingCloseBrace431(1);

function missingCloseBrace432(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run432() returns int => missingCloseBrace432(1);

function missingCloseBrace433(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run433() returns int => missingCloseBrace433(1);

function missingCloseBrace434(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run434() returns int => missingCloseBrace434(1);

function missingCloseBrace435(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run435() returns int => missingCloseBrace435(1);

function missingCloseBrace436(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run436() returns int => missingCloseBrace436(1);

function missingCloseBrace437(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run437() returns int => missingCloseBrace437(1);

function missingCloseBrace438(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run438() returns int => missingCloseBrace438(1);

function missingCloseBrace439(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run439() returns int => missingCloseBrace439(1);

function missingCloseBrace440(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run440() returns int => missingCloseBrace440(1);

function missingCloseBrace441(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run441() returns int => missingCloseBrace441(1);

function missingCloseBrace442(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run442() returns int => missingCloseBrace442(1);

function missingCloseBrace443(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run443() returns int => missingCloseBrace443(1);

function missingCloseBrace444(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run444() returns int => missingCloseBrace444(1);

function missingCloseBrace445(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run445() returns int => missingCloseBrace445(1);

function missingCloseBrace446(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run446() returns int => missingCloseBrace446(1);

function missingCloseBrace447(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run447() returns int => missingCloseBrace447(1);

function missingCloseBrace448(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run448() returns int => missingCloseBrace448(1);

function missingCloseBrace449(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run449() returns int => missingCloseBrace449(1);

function missingCloseBrace450(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run450() returns int => missingCloseBrace450(1);

function missingCloseBrace451(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run451() returns int => missingCloseBrace451(1);

function missingCloseBrace452(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run452() returns int => missingCloseBrace452(1);

function missingCloseBrace453(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run453() returns int => missingCloseBrace453(1);

function missingCloseBrace454(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run454() returns int => missingCloseBrace454(1);

function missingCloseBrace455(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run455() returns int => missingCloseBrace455(1);

function missingCloseBrace456(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run456() returns int => missingCloseBrace456(1);

function missingCloseBrace457(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run457() returns int => missingCloseBrace457(1);

function missingCloseBrace458(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run458() returns int => missingCloseBrace458(1);

function missingCloseBrace459(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run459() returns int => missingCloseBrace459(1);

function missingCloseBrace460(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run460() returns int => missingCloseBrace460(1);

function missingCloseBrace461(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run461() returns int => missingCloseBrace461(1);

function missingCloseBrace462(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run462() returns int => missingCloseBrace462(1);

function missingCloseBrace463(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run463() returns int => missingCloseBrace463(1);

function missingCloseBrace464(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run464() returns int => missingCloseBrace464(1);

function missingCloseBrace465(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run465() returns int => missingCloseBrace465(1);

function missingCloseBrace466(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run466() returns int => missingCloseBrace466(1);

function missingCloseBrace467(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run467() returns int => missingCloseBrace467(1);

function missingCloseBrace468(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run468() returns int => missingCloseBrace468(1);

function missingCloseBrace469(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run469() returns int => missingCloseBrace469(1);

function missingCloseBrace470(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run470() returns int => missingCloseBrace470(1);

function missingCloseBrace471(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run471() returns int => missingCloseBrace471(1);

function missingCloseBrace472(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run472() returns int => missingCloseBrace472(1);

function missingCloseBrace473(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run473() returns int => missingCloseBrace473(1);

function missingCloseBrace474(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run474() returns int => missingCloseBrace474(1);

function missingCloseBrace475(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run475() returns int => missingCloseBrace475(1);

function missingCloseBrace476(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run476() returns int => missingCloseBrace476(1);

function missingCloseBrace477(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run477() returns int => missingCloseBrace477(1);

function missingCloseBrace478(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run478() returns int => missingCloseBrace478(1);

function missingCloseBrace479(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run479() returns int => missingCloseBrace479(1);

function missingCloseBrace480(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run480() returns int => missingCloseBrace480(1);

function missingCloseBrace481(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run481() returns int => missingCloseBrace481(1);

function missingCloseBrace482(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run482() returns int => missingCloseBrace482(1);

function missingCloseBrace483(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run483() returns int => missingCloseBrace483(1);

function missingCloseBrace484(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run484() returns int => missingCloseBrace484(1);

function missingCloseBrace485(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run485() returns int => missingCloseBrace485(1);

function missingCloseBrace486(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run486() returns int => missingCloseBrace486(1);

function missingCloseBrace487(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run487() returns int => missingCloseBrace487(1);

function missingCloseBrace488(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run488() returns int => missingCloseBrace488(1);

function missingCloseBrace489(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run489() returns int => missingCloseBrace489(1);

function missingCloseBrace490(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run490() returns int => missingCloseBrace490(1);

function missingCloseBrace491(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run491() returns int => missingCloseBrace491(1);

function missingCloseBrace492(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run492() returns int => missingCloseBrace492(1);

function missingCloseBrace493(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run493() returns int => missingCloseBrace493(1);

function missingCloseBrace494(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run494() returns int => missingCloseBrace494(1);

function missingCloseBrace495(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run495() returns int => missingCloseBrace495(1);

function missingCloseBrace496(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run496() returns int => missingCloseBrace496(1);

function missingCloseBrace497(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run497() returns int => missingCloseBrace497(1);

function missingCloseBrace498(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run498() returns int => missingCloseBrace498(1);

function missingCloseBrace499(int x) returns int {
    if x > 0 {
        return x;
    return 0;
}
// @error
function run499() returns int => missingCloseBrace499(1);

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
