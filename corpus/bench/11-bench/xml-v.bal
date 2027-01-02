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

xmlns "http://example.com/ns" as ns;

function build0(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run0() returns int {
    return build0("a", 0).length();
}

function build1(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run1() returns int {
    return build1("a", 1).length();
}

function build2(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run2() returns int {
    return build2("a", 2).length();
}

function build3(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run3() returns int {
    return build3("a", 3).length();
}

function build4(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run4() returns int {
    return build4("a", 4).length();
}

function build5(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run5() returns int {
    return build5("a", 5).length();
}

function build6(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run6() returns int {
    return build6("a", 6).length();
}

function build7(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run7() returns int {
    return build7("a", 7).length();
}

function build8(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run8() returns int {
    return build8("a", 8).length();
}

function build9(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run9() returns int {
    return build9("a", 9).length();
}

function build10(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run10() returns int {
    return build10("a", 10).length();
}

function build11(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run11() returns int {
    return build11("a", 11).length();
}

function build12(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run12() returns int {
    return build12("a", 12).length();
}

function build13(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run13() returns int {
    return build13("a", 13).length();
}

function build14(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run14() returns int {
    return build14("a", 14).length();
}

function build15(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run15() returns int {
    return build15("a", 15).length();
}

function build16(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run16() returns int {
    return build16("a", 16).length();
}

function build17(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run17() returns int {
    return build17("a", 17).length();
}

function build18(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run18() returns int {
    return build18("a", 18).length();
}

function build19(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run19() returns int {
    return build19("a", 19).length();
}

function build20(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run20() returns int {
    return build20("a", 20).length();
}

function build21(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run21() returns int {
    return build21("a", 21).length();
}

function build22(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run22() returns int {
    return build22("a", 22).length();
}

function build23(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run23() returns int {
    return build23("a", 23).length();
}

function build24(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run24() returns int {
    return build24("a", 24).length();
}

function build25(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run25() returns int {
    return build25("a", 25).length();
}

function build26(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run26() returns int {
    return build26("a", 26).length();
}

function build27(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run27() returns int {
    return build27("a", 27).length();
}

function build28(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run28() returns int {
    return build28("a", 28).length();
}

function build29(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run29() returns int {
    return build29("a", 29).length();
}

function build30(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run30() returns int {
    return build30("a", 30).length();
}

function build31(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run31() returns int {
    return build31("a", 31).length();
}

function build32(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run32() returns int {
    return build32("a", 32).length();
}

function build33(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run33() returns int {
    return build33("a", 33).length();
}

function build34(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run34() returns int {
    return build34("a", 34).length();
}

function build35(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run35() returns int {
    return build35("a", 35).length();
}

function build36(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run36() returns int {
    return build36("a", 36).length();
}

function build37(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run37() returns int {
    return build37("a", 37).length();
}

function build38(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run38() returns int {
    return build38("a", 38).length();
}

function build39(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run39() returns int {
    return build39("a", 39).length();
}

function build40(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run40() returns int {
    return build40("a", 40).length();
}

function build41(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run41() returns int {
    return build41("a", 41).length();
}

function build42(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run42() returns int {
    return build42("a", 42).length();
}

function build43(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run43() returns int {
    return build43("a", 43).length();
}

function build44(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run44() returns int {
    return build44("a", 44).length();
}

function build45(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run45() returns int {
    return build45("a", 45).length();
}

function build46(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run46() returns int {
    return build46("a", 46).length();
}

function build47(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run47() returns int {
    return build47("a", 47).length();
}

function build48(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run48() returns int {
    return build48("a", 48).length();
}

function build49(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run49() returns int {
    return build49("a", 49).length();
}

function build50(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run50() returns int {
    return build50("a", 50).length();
}

function build51(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run51() returns int {
    return build51("a", 51).length();
}

function build52(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run52() returns int {
    return build52("a", 52).length();
}

function build53(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run53() returns int {
    return build53("a", 53).length();
}

function build54(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run54() returns int {
    return build54("a", 54).length();
}

function build55(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run55() returns int {
    return build55("a", 55).length();
}

function build56(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run56() returns int {
    return build56("a", 56).length();
}

function build57(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run57() returns int {
    return build57("a", 57).length();
}

function build58(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run58() returns int {
    return build58("a", 58).length();
}

function build59(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run59() returns int {
    return build59("a", 59).length();
}

function build60(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run60() returns int {
    return build60("a", 60).length();
}

function build61(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run61() returns int {
    return build61("a", 61).length();
}

function build62(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run62() returns int {
    return build62("a", 62).length();
}

function build63(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run63() returns int {
    return build63("a", 63).length();
}

function build64(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run64() returns int {
    return build64("a", 64).length();
}

function build65(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run65() returns int {
    return build65("a", 65).length();
}

function build66(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run66() returns int {
    return build66("a", 66).length();
}

function build67(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run67() returns int {
    return build67("a", 67).length();
}

function build68(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run68() returns int {
    return build68("a", 68).length();
}

function build69(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run69() returns int {
    return build69("a", 69).length();
}

function build70(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run70() returns int {
    return build70("a", 70).length();
}

function build71(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run71() returns int {
    return build71("a", 71).length();
}

function build72(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run72() returns int {
    return build72("a", 72).length();
}

function build73(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run73() returns int {
    return build73("a", 73).length();
}

function build74(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run74() returns int {
    return build74("a", 74).length();
}

function build75(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run75() returns int {
    return build75("a", 75).length();
}

function build76(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run76() returns int {
    return build76("a", 76).length();
}

function build77(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run77() returns int {
    return build77("a", 77).length();
}

function build78(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run78() returns int {
    return build78("a", 78).length();
}

function build79(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run79() returns int {
    return build79("a", 79).length();
}

function build80(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run80() returns int {
    return build80("a", 80).length();
}

function build81(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run81() returns int {
    return build81("a", 81).length();
}

function build82(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run82() returns int {
    return build82("a", 82).length();
}

function build83(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run83() returns int {
    return build83("a", 83).length();
}

function build84(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run84() returns int {
    return build84("a", 84).length();
}

function build85(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run85() returns int {
    return build85("a", 85).length();
}

function build86(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run86() returns int {
    return build86("a", 86).length();
}

function build87(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run87() returns int {
    return build87("a", 87).length();
}

function build88(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run88() returns int {
    return build88("a", 88).length();
}

function build89(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run89() returns int {
    return build89("a", 89).length();
}

function build90(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run90() returns int {
    return build90("a", 90).length();
}

function build91(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run91() returns int {
    return build91("a", 91).length();
}

function build92(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run92() returns int {
    return build92("a", 92).length();
}

function build93(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run93() returns int {
    return build93("a", 93).length();
}

function build94(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run94() returns int {
    return build94("a", 94).length();
}

function build95(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run95() returns int {
    return build95("a", 95).length();
}

function build96(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run96() returns int {
    return build96("a", 96).length();
}

function build97(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run97() returns int {
    return build97("a", 97).length();
}

function build98(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run98() returns int {
    return build98("a", 98).length();
}

function build99(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run99() returns int {
    return build99("a", 99).length();
}

function build100(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run100() returns int {
    return build100("a", 100).length();
}

function build101(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run101() returns int {
    return build101("a", 101).length();
}

function build102(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run102() returns int {
    return build102("a", 102).length();
}

function build103(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run103() returns int {
    return build103("a", 103).length();
}

function build104(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run104() returns int {
    return build104("a", 104).length();
}

function build105(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run105() returns int {
    return build105("a", 105).length();
}

function build106(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run106() returns int {
    return build106("a", 106).length();
}

function build107(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run107() returns int {
    return build107("a", 107).length();
}

function build108(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run108() returns int {
    return build108("a", 108).length();
}

function build109(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run109() returns int {
    return build109("a", 109).length();
}

function build110(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run110() returns int {
    return build110("a", 110).length();
}

function build111(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run111() returns int {
    return build111("a", 111).length();
}

function build112(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run112() returns int {
    return build112("a", 112).length();
}

function build113(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run113() returns int {
    return build113("a", 113).length();
}

function build114(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run114() returns int {
    return build114("a", 114).length();
}

function build115(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run115() returns int {
    return build115("a", 115).length();
}

function build116(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run116() returns int {
    return build116("a", 116).length();
}

function build117(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run117() returns int {
    return build117("a", 117).length();
}

function build118(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run118() returns int {
    return build118("a", 118).length();
}

function build119(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run119() returns int {
    return build119("a", 119).length();
}

function build120(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run120() returns int {
    return build120("a", 120).length();
}

function build121(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run121() returns int {
    return build121("a", 121).length();
}

function build122(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run122() returns int {
    return build122("a", 122).length();
}

function build123(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run123() returns int {
    return build123("a", 123).length();
}

function build124(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run124() returns int {
    return build124("a", 124).length();
}

function build125(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run125() returns int {
    return build125("a", 125).length();
}

function build126(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run126() returns int {
    return build126("a", 126).length();
}

function build127(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run127() returns int {
    return build127("a", 127).length();
}

function build128(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run128() returns int {
    return build128("a", 128).length();
}

function build129(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run129() returns int {
    return build129("a", 129).length();
}

function build130(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run130() returns int {
    return build130("a", 130).length();
}

function build131(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run131() returns int {
    return build131("a", 131).length();
}

function build132(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run132() returns int {
    return build132("a", 132).length();
}

function build133(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run133() returns int {
    return build133("a", 133).length();
}

function build134(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run134() returns int {
    return build134("a", 134).length();
}

function build135(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run135() returns int {
    return build135("a", 135).length();
}

function build136(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run136() returns int {
    return build136("a", 136).length();
}

function build137(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run137() returns int {
    return build137("a", 137).length();
}

function build138(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run138() returns int {
    return build138("a", 138).length();
}

function build139(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run139() returns int {
    return build139("a", 139).length();
}

function build140(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run140() returns int {
    return build140("a", 140).length();
}

function build141(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run141() returns int {
    return build141("a", 141).length();
}

function build142(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run142() returns int {
    return build142("a", 142).length();
}

function build143(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run143() returns int {
    return build143("a", 143).length();
}

function build144(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run144() returns int {
    return build144("a", 144).length();
}

function build145(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run145() returns int {
    return build145("a", 145).length();
}

function build146(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run146() returns int {
    return build146("a", 146).length();
}

function build147(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run147() returns int {
    return build147("a", 147).length();
}

function build148(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run148() returns int {
    return build148("a", 148).length();
}

function build149(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run149() returns int {
    return build149("a", 149).length();
}

function build150(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run150() returns int {
    return build150("a", 150).length();
}

function build151(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run151() returns int {
    return build151("a", 151).length();
}

function build152(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run152() returns int {
    return build152("a", 152).length();
}

function build153(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run153() returns int {
    return build153("a", 153).length();
}

function build154(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run154() returns int {
    return build154("a", 154).length();
}

function build155(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run155() returns int {
    return build155("a", 155).length();
}

function build156(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run156() returns int {
    return build156("a", 156).length();
}

function build157(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run157() returns int {
    return build157("a", 157).length();
}

function build158(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run158() returns int {
    return build158("a", 158).length();
}

function build159(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run159() returns int {
    return build159("a", 159).length();
}

function build160(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run160() returns int {
    return build160("a", 160).length();
}

function build161(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run161() returns int {
    return build161("a", 161).length();
}

function build162(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run162() returns int {
    return build162("a", 162).length();
}

function build163(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run163() returns int {
    return build163("a", 163).length();
}

function build164(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run164() returns int {
    return build164("a", 164).length();
}

function build165(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run165() returns int {
    return build165("a", 165).length();
}

function build166(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run166() returns int {
    return build166("a", 166).length();
}

function build167(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run167() returns int {
    return build167("a", 167).length();
}

function build168(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run168() returns int {
    return build168("a", 168).length();
}

function build169(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run169() returns int {
    return build169("a", 169).length();
}

function build170(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run170() returns int {
    return build170("a", 170).length();
}

function build171(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run171() returns int {
    return build171("a", 171).length();
}

function build172(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run172() returns int {
    return build172("a", 172).length();
}

function build173(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run173() returns int {
    return build173("a", 173).length();
}

function build174(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run174() returns int {
    return build174("a", 174).length();
}

function build175(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run175() returns int {
    return build175("a", 175).length();
}

function build176(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run176() returns int {
    return build176("a", 176).length();
}

function build177(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run177() returns int {
    return build177("a", 177).length();
}

function build178(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run178() returns int {
    return build178("a", 178).length();
}

function build179(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run179() returns int {
    return build179("a", 179).length();
}

function build180(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run180() returns int {
    return build180("a", 180).length();
}

function build181(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run181() returns int {
    return build181("a", 181).length();
}

function build182(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run182() returns int {
    return build182("a", 182).length();
}

function build183(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run183() returns int {
    return build183("a", 183).length();
}

function build184(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run184() returns int {
    return build184("a", 184).length();
}

function build185(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run185() returns int {
    return build185("a", 185).length();
}

function build186(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run186() returns int {
    return build186("a", 186).length();
}

function build187(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run187() returns int {
    return build187("a", 187).length();
}

function build188(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run188() returns int {
    return build188("a", 188).length();
}

function build189(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run189() returns int {
    return build189("a", 189).length();
}

function build190(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run190() returns int {
    return build190("a", 190).length();
}

function build191(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run191() returns int {
    return build191("a", 191).length();
}

function build192(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run192() returns int {
    return build192("a", 192).length();
}

function build193(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run193() returns int {
    return build193("a", 193).length();
}

function build194(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run194() returns int {
    return build194("a", 194).length();
}

function build195(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run195() returns int {
    return build195("a", 195).length();
}

function build196(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run196() returns int {
    return build196("a", 196).length();
}

function build197(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run197() returns int {
    return build197("a", 197).length();
}

function build198(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run198() returns int {
    return build198("a", 198).length();
}

function build199(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run199() returns int {
    return build199("a", 199).length();
}

function build200(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run200() returns int {
    return build200("a", 200).length();
}

function build201(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run201() returns int {
    return build201("a", 201).length();
}

function build202(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run202() returns int {
    return build202("a", 202).length();
}

function build203(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run203() returns int {
    return build203("a", 203).length();
}

function build204(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run204() returns int {
    return build204("a", 204).length();
}

function build205(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run205() returns int {
    return build205("a", 205).length();
}

function build206(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run206() returns int {
    return build206("a", 206).length();
}

function build207(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run207() returns int {
    return build207("a", 207).length();
}

function build208(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run208() returns int {
    return build208("a", 208).length();
}

function build209(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run209() returns int {
    return build209("a", 209).length();
}

function build210(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run210() returns int {
    return build210("a", 210).length();
}

function build211(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run211() returns int {
    return build211("a", 211).length();
}

function build212(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run212() returns int {
    return build212("a", 212).length();
}

function build213(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run213() returns int {
    return build213("a", 213).length();
}

function build214(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run214() returns int {
    return build214("a", 214).length();
}

function build215(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run215() returns int {
    return build215("a", 215).length();
}

function build216(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run216() returns int {
    return build216("a", 216).length();
}

function build217(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run217() returns int {
    return build217("a", 217).length();
}

function build218(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run218() returns int {
    return build218("a", 218).length();
}

function build219(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run219() returns int {
    return build219("a", 219).length();
}

function build220(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run220() returns int {
    return build220("a", 220).length();
}

function build221(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run221() returns int {
    return build221("a", 221).length();
}

function build222(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run222() returns int {
    return build222("a", 222).length();
}

function build223(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run223() returns int {
    return build223("a", 223).length();
}

function build224(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run224() returns int {
    return build224("a", 224).length();
}

function build225(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run225() returns int {
    return build225("a", 225).length();
}

function build226(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run226() returns int {
    return build226("a", 226).length();
}

function build227(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run227() returns int {
    return build227("a", 227).length();
}

function build228(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run228() returns int {
    return build228("a", 228).length();
}

function build229(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run229() returns int {
    return build229("a", 229).length();
}

function build230(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run230() returns int {
    return build230("a", 230).length();
}

function build231(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run231() returns int {
    return build231("a", 231).length();
}

function build232(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run232() returns int {
    return build232("a", 232).length();
}

function build233(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run233() returns int {
    return build233("a", 233).length();
}

function build234(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run234() returns int {
    return build234("a", 234).length();
}

function build235(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run235() returns int {
    return build235("a", 235).length();
}

function build236(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run236() returns int {
    return build236("a", 236).length();
}

function build237(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run237() returns int {
    return build237("a", 237).length();
}

function build238(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run238() returns int {
    return build238("a", 238).length();
}

function build239(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run239() returns int {
    return build239("a", 239).length();
}

function build240(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run240() returns int {
    return build240("a", 240).length();
}

function build241(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run241() returns int {
    return build241("a", 241).length();
}

function build242(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run242() returns int {
    return build242("a", 242).length();
}

function build243(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run243() returns int {
    return build243("a", 243).length();
}

function build244(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run244() returns int {
    return build244("a", 244).length();
}

function build245(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run245() returns int {
    return build245("a", 245).length();
}

function build246(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run246() returns int {
    return build246("a", 246).length();
}

function build247(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run247() returns int {
    return build247("a", 247).length();
}

function build248(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run248() returns int {
    return build248("a", 248).length();
}

function build249(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run249() returns int {
    return build249("a", 249).length();
}

function build250(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run250() returns int {
    return build250("a", 250).length();
}

function build251(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run251() returns int {
    return build251("a", 251).length();
}

function build252(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run252() returns int {
    return build252("a", 252).length();
}

function build253(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run253() returns int {
    return build253("a", 253).length();
}

function build254(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run254() returns int {
    return build254("a", 254).length();
}

function build255(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run255() returns int {
    return build255("a", 255).length();
}

function build256(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run256() returns int {
    return build256("a", 256).length();
}

function build257(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run257() returns int {
    return build257("a", 257).length();
}

function build258(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run258() returns int {
    return build258("a", 258).length();
}

function build259(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run259() returns int {
    return build259("a", 259).length();
}

function build260(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run260() returns int {
    return build260("a", 260).length();
}

function build261(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run261() returns int {
    return build261("a", 261).length();
}

function build262(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run262() returns int {
    return build262("a", 262).length();
}

function build263(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run263() returns int {
    return build263("a", 263).length();
}

function build264(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run264() returns int {
    return build264("a", 264).length();
}

function build265(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run265() returns int {
    return build265("a", 265).length();
}

function build266(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run266() returns int {
    return build266("a", 266).length();
}

function build267(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run267() returns int {
    return build267("a", 267).length();
}

function build268(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run268() returns int {
    return build268("a", 268).length();
}

function build269(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run269() returns int {
    return build269("a", 269).length();
}

function build270(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run270() returns int {
    return build270("a", 270).length();
}

function build271(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run271() returns int {
    return build271("a", 271).length();
}

function build272(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run272() returns int {
    return build272("a", 272).length();
}

function build273(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run273() returns int {
    return build273("a", 273).length();
}

function build274(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run274() returns int {
    return build274("a", 274).length();
}

function build275(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run275() returns int {
    return build275("a", 275).length();
}

function build276(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run276() returns int {
    return build276("a", 276).length();
}

function build277(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run277() returns int {
    return build277("a", 277).length();
}

function build278(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run278() returns int {
    return build278("a", 278).length();
}

function build279(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run279() returns int {
    return build279("a", 279).length();
}

function build280(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run280() returns int {
    return build280("a", 280).length();
}

function build281(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run281() returns int {
    return build281("a", 281).length();
}

function build282(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run282() returns int {
    return build282("a", 282).length();
}

function build283(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run283() returns int {
    return build283("a", 283).length();
}

function build284(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run284() returns int {
    return build284("a", 284).length();
}

function build285(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run285() returns int {
    return build285("a", 285).length();
}

function build286(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run286() returns int {
    return build286("a", 286).length();
}

function build287(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run287() returns int {
    return build287("a", 287).length();
}

function build288(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run288() returns int {
    return build288("a", 288).length();
}

function build289(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run289() returns int {
    return build289("a", 289).length();
}

function build290(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run290() returns int {
    return build290("a", 290).length();
}

function build291(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run291() returns int {
    return build291("a", 291).length();
}

function build292(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run292() returns int {
    return build292("a", 292).length();
}

function build293(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run293() returns int {
    return build293("a", 293).length();
}

function build294(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run294() returns int {
    return build294("a", 294).length();
}

function build295(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run295() returns int {
    return build295("a", 295).length();
}

function build296(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run296() returns int {
    return build296("a", 296).length();
}

function build297(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run297() returns int {
    return build297("a", 297).length();
}

function build298(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run298() returns int {
    return build298("a", 298).length();
}

function build299(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run299() returns int {
    return build299("a", 299).length();
}

function build300(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run300() returns int {
    return build300("a", 300).length();
}

function build301(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run301() returns int {
    return build301("a", 301).length();
}

function build302(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run302() returns int {
    return build302("a", 302).length();
}

function build303(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run303() returns int {
    return build303("a", 303).length();
}

function build304(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run304() returns int {
    return build304("a", 304).length();
}

function build305(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run305() returns int {
    return build305("a", 305).length();
}

function build306(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run306() returns int {
    return build306("a", 306).length();
}

function build307(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run307() returns int {
    return build307("a", 307).length();
}

function build308(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run308() returns int {
    return build308("a", 308).length();
}

function build309(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run309() returns int {
    return build309("a", 309).length();
}

function build310(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run310() returns int {
    return build310("a", 310).length();
}

function build311(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run311() returns int {
    return build311("a", 311).length();
}

function build312(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run312() returns int {
    return build312("a", 312).length();
}

function build313(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run313() returns int {
    return build313("a", 313).length();
}

function build314(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run314() returns int {
    return build314("a", 314).length();
}

function build315(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run315() returns int {
    return build315("a", 315).length();
}

function build316(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run316() returns int {
    return build316("a", 316).length();
}

function build317(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run317() returns int {
    return build317("a", 317).length();
}

function build318(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run318() returns int {
    return build318("a", 318).length();
}

function build319(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run319() returns int {
    return build319("a", 319).length();
}

function build320(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run320() returns int {
    return build320("a", 320).length();
}

function build321(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run321() returns int {
    return build321("a", 321).length();
}

function build322(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run322() returns int {
    return build322("a", 322).length();
}

function build323(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run323() returns int {
    return build323("a", 323).length();
}

function build324(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run324() returns int {
    return build324("a", 324).length();
}

function build325(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run325() returns int {
    return build325("a", 325).length();
}

function build326(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run326() returns int {
    return build326("a", 326).length();
}

function build327(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run327() returns int {
    return build327("a", 327).length();
}

function build328(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run328() returns int {
    return build328("a", 328).length();
}

function build329(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run329() returns int {
    return build329("a", 329).length();
}

function build330(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run330() returns int {
    return build330("a", 330).length();
}

function build331(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run331() returns int {
    return build331("a", 331).length();
}

function build332(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run332() returns int {
    return build332("a", 332).length();
}

function build333(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run333() returns int {
    return build333("a", 333).length();
}

function build334(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run334() returns int {
    return build334("a", 334).length();
}

function build335(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run335() returns int {
    return build335("a", 335).length();
}

function build336(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run336() returns int {
    return build336("a", 336).length();
}

function build337(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run337() returns int {
    return build337("a", 337).length();
}

function build338(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run338() returns int {
    return build338("a", 338).length();
}

function build339(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run339() returns int {
    return build339("a", 339).length();
}

function build340(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run340() returns int {
    return build340("a", 340).length();
}

function build341(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run341() returns int {
    return build341("a", 341).length();
}

function build342(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run342() returns int {
    return build342("a", 342).length();
}

function build343(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run343() returns int {
    return build343("a", 343).length();
}

function build344(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run344() returns int {
    return build344("a", 344).length();
}

function build345(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run345() returns int {
    return build345("a", 345).length();
}

function build346(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run346() returns int {
    return build346("a", 346).length();
}

function build347(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run347() returns int {
    return build347("a", 347).length();
}

function build348(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run348() returns int {
    return build348("a", 348).length();
}

function build349(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run349() returns int {
    return build349("a", 349).length();
}

function build350(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run350() returns int {
    return build350("a", 350).length();
}

function build351(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run351() returns int {
    return build351("a", 351).length();
}

function build352(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run352() returns int {
    return build352("a", 352).length();
}

function build353(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run353() returns int {
    return build353("a", 353).length();
}

function build354(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run354() returns int {
    return build354("a", 354).length();
}

function build355(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run355() returns int {
    return build355("a", 355).length();
}

function build356(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run356() returns int {
    return build356("a", 356).length();
}

function build357(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run357() returns int {
    return build357("a", 357).length();
}

function build358(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run358() returns int {
    return build358("a", 358).length();
}

function build359(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run359() returns int {
    return build359("a", 359).length();
}

function build360(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run360() returns int {
    return build360("a", 360).length();
}

function build361(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run361() returns int {
    return build361("a", 361).length();
}

function build362(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run362() returns int {
    return build362("a", 362).length();
}

function build363(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run363() returns int {
    return build363("a", 363).length();
}

function build364(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run364() returns int {
    return build364("a", 364).length();
}

function build365(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run365() returns int {
    return build365("a", 365).length();
}

function build366(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run366() returns int {
    return build366("a", 366).length();
}

function build367(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run367() returns int {
    return build367("a", 367).length();
}

function build368(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run368() returns int {
    return build368("a", 368).length();
}

function build369(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run369() returns int {
    return build369("a", 369).length();
}

function build370(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run370() returns int {
    return build370("a", 370).length();
}

function build371(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run371() returns int {
    return build371("a", 371).length();
}

function build372(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run372() returns int {
    return build372("a", 372).length();
}

function build373(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run373() returns int {
    return build373("a", 373).length();
}

function build374(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run374() returns int {
    return build374("a", 374).length();
}

function build375(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run375() returns int {
    return build375("a", 375).length();
}

function build376(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run376() returns int {
    return build376("a", 376).length();
}

function build377(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run377() returns int {
    return build377("a", 377).length();
}

function build378(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run378() returns int {
    return build378("a", 378).length();
}

function build379(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run379() returns int {
    return build379("a", 379).length();
}

function build380(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run380() returns int {
    return build380("a", 380).length();
}

function build381(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run381() returns int {
    return build381("a", 381).length();
}

function build382(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run382() returns int {
    return build382("a", 382).length();
}

function build383(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run383() returns int {
    return build383("a", 383).length();
}

function build384(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run384() returns int {
    return build384("a", 384).length();
}

function build385(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run385() returns int {
    return build385("a", 385).length();
}

function build386(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run386() returns int {
    return build386("a", 386).length();
}

function build387(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run387() returns int {
    return build387("a", 387).length();
}

function build388(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run388() returns int {
    return build388("a", 388).length();
}

function build389(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run389() returns int {
    return build389("a", 389).length();
}

function build390(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run390() returns int {
    return build390("a", 390).length();
}

function build391(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run391() returns int {
    return build391("a", 391).length();
}

function build392(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run392() returns int {
    return build392("a", 392).length();
}

function build393(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run393() returns int {
    return build393("a", 393).length();
}

function build394(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run394() returns int {
    return build394("a", 394).length();
}

function build395(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run395() returns int {
    return build395("a", 395).length();
}

function build396(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run396() returns int {
    return build396("a", 396).length();
}

function build397(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run397() returns int {
    return build397("a", 397).length();
}

function build398(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run398() returns int {
    return build398("a", 398).length();
}

function build399(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run399() returns int {
    return build399("a", 399).length();
}

function build400(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run400() returns int {
    return build400("a", 400).length();
}

function build401(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run401() returns int {
    return build401("a", 401).length();
}

function build402(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run402() returns int {
    return build402("a", 402).length();
}

function build403(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run403() returns int {
    return build403("a", 403).length();
}

function build404(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run404() returns int {
    return build404("a", 404).length();
}

function build405(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run405() returns int {
    return build405("a", 405).length();
}

function build406(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run406() returns int {
    return build406("a", 406).length();
}

function build407(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run407() returns int {
    return build407("a", 407).length();
}

function build408(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run408() returns int {
    return build408("a", 408).length();
}

function build409(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run409() returns int {
    return build409("a", 409).length();
}

function build410(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run410() returns int {
    return build410("a", 410).length();
}

function build411(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run411() returns int {
    return build411("a", 411).length();
}

function build412(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run412() returns int {
    return build412("a", 412).length();
}

function build413(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run413() returns int {
    return build413("a", 413).length();
}

function build414(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run414() returns int {
    return build414("a", 414).length();
}

function build415(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run415() returns int {
    return build415("a", 415).length();
}

function build416(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run416() returns int {
    return build416("a", 416).length();
}

function build417(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run417() returns int {
    return build417("a", 417).length();
}

function build418(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run418() returns int {
    return build418("a", 418).length();
}

function build419(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run419() returns int {
    return build419("a", 419).length();
}

function build420(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run420() returns int {
    return build420("a", 420).length();
}

function build421(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run421() returns int {
    return build421("a", 421).length();
}

function build422(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run422() returns int {
    return build422("a", 422).length();
}

function build423(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run423() returns int {
    return build423("a", 423).length();
}

function build424(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run424() returns int {
    return build424("a", 424).length();
}

function build425(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run425() returns int {
    return build425("a", 425).length();
}

function build426(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run426() returns int {
    return build426("a", 426).length();
}

function build427(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run427() returns int {
    return build427("a", 427).length();
}

function build428(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run428() returns int {
    return build428("a", 428).length();
}

function build429(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run429() returns int {
    return build429("a", 429).length();
}

function build430(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run430() returns int {
    return build430("a", 430).length();
}

function build431(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run431() returns int {
    return build431("a", 431).length();
}

function build432(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run432() returns int {
    return build432("a", 432).length();
}

function build433(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run433() returns int {
    return build433("a", 433).length();
}

function build434(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run434() returns int {
    return build434("a", 434).length();
}

function build435(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run435() returns int {
    return build435("a", 435).length();
}

function build436(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run436() returns int {
    return build436("a", 436).length();
}

function build437(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run437() returns int {
    return build437("a", 437).length();
}

function build438(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run438() returns int {
    return build438("a", 438).length();
}

function build439(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run439() returns int {
    return build439("a", 439).length();
}

function build440(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run440() returns int {
    return build440("a", 440).length();
}

function build441(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run441() returns int {
    return build441("a", 441).length();
}

function build442(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run442() returns int {
    return build442("a", 442).length();
}

function build443(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run443() returns int {
    return build443("a", 443).length();
}

function build444(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run444() returns int {
    return build444("a", 444).length();
}

function build445(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run445() returns int {
    return build445("a", 445).length();
}

function build446(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run446() returns int {
    return build446("a", 446).length();
}

function build447(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run447() returns int {
    return build447("a", 447).length();
}

function build448(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run448() returns int {
    return build448("a", 448).length();
}

function build449(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run449() returns int {
    return build449("a", 449).length();
}

function build450(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run450() returns int {
    return build450("a", 450).length();
}

function build451(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run451() returns int {
    return build451("a", 451).length();
}

function build452(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run452() returns int {
    return build452("a", 452).length();
}

function build453(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run453() returns int {
    return build453("a", 453).length();
}

function build454(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run454() returns int {
    return build454("a", 454).length();
}

function build455(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run455() returns int {
    return build455("a", 455).length();
}

function build456(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run456() returns int {
    return build456("a", 456).length();
}

function build457(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run457() returns int {
    return build457("a", 457).length();
}

function build458(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run458() returns int {
    return build458("a", 458).length();
}

function build459(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run459() returns int {
    return build459("a", 459).length();
}

function build460(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run460() returns int {
    return build460("a", 460).length();
}

function build461(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run461() returns int {
    return build461("a", 461).length();
}

function build462(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run462() returns int {
    return build462("a", 462).length();
}

function build463(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run463() returns int {
    return build463("a", 463).length();
}

function build464(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run464() returns int {
    return build464("a", 464).length();
}

function build465(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run465() returns int {
    return build465("a", 465).length();
}

function build466(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run466() returns int {
    return build466("a", 466).length();
}

function build467(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run467() returns int {
    return build467("a", 467).length();
}

function build468(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run468() returns int {
    return build468("a", 468).length();
}

function build469(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run469() returns int {
    return build469("a", 469).length();
}

function build470(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run470() returns int {
    return build470("a", 470).length();
}

function build471(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run471() returns int {
    return build471("a", 471).length();
}

function build472(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run472() returns int {
    return build472("a", 472).length();
}

function build473(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run473() returns int {
    return build473("a", 473).length();
}

function build474(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run474() returns int {
    return build474("a", 474).length();
}

function build475(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run475() returns int {
    return build475("a", 475).length();
}

function build476(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run476() returns int {
    return build476("a", 476).length();
}

function build477(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run477() returns int {
    return build477("a", 477).length();
}

function build478(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run478() returns int {
    return build478("a", 478).length();
}

function build479(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run479() returns int {
    return build479("a", 479).length();
}

function build480(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run480() returns int {
    return build480("a", 480).length();
}

function build481(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run481() returns int {
    return build481("a", 481).length();
}

function build482(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run482() returns int {
    return build482("a", 482).length();
}

function build483(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run483() returns int {
    return build483("a", 483).length();
}

function build484(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run484() returns int {
    return build484("a", 484).length();
}

function build485(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run485() returns int {
    return build485("a", 485).length();
}

function build486(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run486() returns int {
    return build486("a", 486).length();
}

function build487(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run487() returns int {
    return build487("a", 487).length();
}

function build488(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run488() returns int {
    return build488("a", 488).length();
}

function build489(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run489() returns int {
    return build489("a", 489).length();
}

function build490(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run490() returns int {
    return build490("a", 490).length();
}

function build491(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run491() returns int {
    return build491("a", 491).length();
}

function build492(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run492() returns int {
    return build492("a", 492).length();
}

function build493(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run493() returns int {
    return build493("a", 493).length();
}

function build494(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run494() returns int {
    return build494("a", 494).length();
}

function build495(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run495() returns int {
    return build495("a", 495).length();
}

function build496(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run496() returns int {
    return build496("a", 496).length();
}

function build497(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run497() returns int {
    return build497("a", 497).length();
}

function build498(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run498() returns int {
    return build498("a", 498).length();
}

function build499(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run499() returns int {
    return build499("a", 499).length();
}

function build500(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run500() returns int {
    return build500("a", 500).length();
}

function build501(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run501() returns int {
    return build501("a", 501).length();
}

function build502(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run502() returns int {
    return build502("a", 502).length();
}

function build503(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run503() returns int {
    return build503("a", 503).length();
}

function build504(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run504() returns int {
    return build504("a", 504).length();
}

function build505(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run505() returns int {
    return build505("a", 505).length();
}

function build506(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run506() returns int {
    return build506("a", 506).length();
}

function build507(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run507() returns int {
    return build507("a", 507).length();
}

function build508(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run508() returns int {
    return build508("a", 508).length();
}

function build509(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run509() returns int {
    return build509("a", 509).length();
}

function build510(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run510() returns int {
    return build510("a", 510).length();
}

function build511(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run511() returns int {
    return build511("a", 511).length();
}

function build512(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run512() returns int {
    return build512("a", 512).length();
}

function build513(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run513() returns int {
    return build513("a", 513).length();
}

function build514(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run514() returns int {
    return build514("a", 514).length();
}

function build515(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run515() returns int {
    return build515("a", 515).length();
}

function build516(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run516() returns int {
    return build516("a", 516).length();
}

function build517(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run517() returns int {
    return build517("a", 517).length();
}

function build518(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run518() returns int {
    return build518("a", 518).length();
}

function build519(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run519() returns int {
    return build519("a", 519).length();
}

function build520(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run520() returns int {
    return build520("a", 520).length();
}

function build521(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run521() returns int {
    return build521("a", 521).length();
}

function build522(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run522() returns int {
    return build522("a", 522).length();
}

function build523(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run523() returns int {
    return build523("a", 523).length();
}

function build524(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run524() returns int {
    return build524("a", 524).length();
}

function build525(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run525() returns int {
    return build525("a", 525).length();
}

function build526(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run526() returns int {
    return build526("a", 526).length();
}

function build527(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run527() returns int {
    return build527("a", 527).length();
}

function build528(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run528() returns int {
    return build528("a", 528).length();
}

function build529(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run529() returns int {
    return build529("a", 529).length();
}

function build530(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run530() returns int {
    return build530("a", 530).length();
}

function build531(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run531() returns int {
    return build531("a", 531).length();
}

function build532(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run532() returns int {
    return build532("a", 532).length();
}

function build533(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run533() returns int {
    return build533("a", 533).length();
}

function build534(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run534() returns int {
    return build534("a", 534).length();
}

function build535(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run535() returns int {
    return build535("a", 535).length();
}

function build536(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run536() returns int {
    return build536("a", 536).length();
}

function build537(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run537() returns int {
    return build537("a", 537).length();
}

function build538(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run538() returns int {
    return build538("a", 538).length();
}

function build539(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run539() returns int {
    return build539("a", 539).length();
}

function build540(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run540() returns int {
    return build540("a", 540).length();
}

function build541(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run541() returns int {
    return build541("a", 541).length();
}

function build542(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run542() returns int {
    return build542("a", 542).length();
}

function build543(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run543() returns int {
    return build543("a", 543).length();
}

function build544(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run544() returns int {
    return build544("a", 544).length();
}

function build545(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run545() returns int {
    return build545("a", 545).length();
}

function build546(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run546() returns int {
    return build546("a", 546).length();
}

function build547(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run547() returns int {
    return build547("a", 547).length();
}

function build548(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run548() returns int {
    return build548("a", 548).length();
}

function build549(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run549() returns int {
    return build549("a", 549).length();
}

function build550(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run550() returns int {
    return build550("a", 550).length();
}

function build551(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run551() returns int {
    return build551("a", 551).length();
}

function build552(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run552() returns int {
    return build552("a", 552).length();
}

function build553(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run553() returns int {
    return build553("a", 553).length();
}

function build554(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run554() returns int {
    return build554("a", 554).length();
}

function build555(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run555() returns int {
    return build555("a", 555).length();
}

function build556(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run556() returns int {
    return build556("a", 556).length();
}

function build557(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run557() returns int {
    return build557("a", 557).length();
}

function build558(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run558() returns int {
    return build558("a", 558).length();
}

function build559(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run559() returns int {
    return build559("a", 559).length();
}

function build560(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run560() returns int {
    return build560("a", 560).length();
}

function build561(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run561() returns int {
    return build561("a", 561).length();
}

function build562(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run562() returns int {
    return build562("a", 562).length();
}

function build563(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run563() returns int {
    return build563("a", 563).length();
}

function build564(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run564() returns int {
    return build564("a", 564).length();
}

function build565(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run565() returns int {
    return build565("a", 565).length();
}

function build566(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run566() returns int {
    return build566("a", 566).length();
}

function build567(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run567() returns int {
    return build567("a", 567).length();
}

function build568(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run568() returns int {
    return build568("a", 568).length();
}

function build569(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run569() returns int {
    return build569("a", 569).length();
}

function build570(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run570() returns int {
    return build570("a", 570).length();
}

function build571(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run571() returns int {
    return build571("a", 571).length();
}

function build572(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run572() returns int {
    return build572("a", 572).length();
}

function build573(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run573() returns int {
    return build573("a", 573).length();
}

function build574(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run574() returns int {
    return build574("a", 574).length();
}

function build575(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run575() returns int {
    return build575("a", 575).length();
}

function build576(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run576() returns int {
    return build576("a", 576).length();
}

function build577(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run577() returns int {
    return build577("a", 577).length();
}

function build578(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run578() returns int {
    return build578("a", 578).length();
}

function build579(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run579() returns int {
    return build579("a", 579).length();
}

function build580(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run580() returns int {
    return build580("a", 580).length();
}

function build581(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run581() returns int {
    return build581("a", 581).length();
}

function build582(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run582() returns int {
    return build582("a", 582).length();
}

function build583(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run583() returns int {
    return build583("a", 583).length();
}

function build584(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run584() returns int {
    return build584("a", 584).length();
}

function build585(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run585() returns int {
    return build585("a", 585).length();
}

function build586(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run586() returns int {
    return build586("a", 586).length();
}

function build587(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run587() returns int {
    return build587("a", 587).length();
}

function build588(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run588() returns int {
    return build588("a", 588).length();
}

function build589(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run589() returns int {
    return build589("a", 589).length();
}

function build590(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run590() returns int {
    return build590("a", 590).length();
}

function build591(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run591() returns int {
    return build591("a", 591).length();
}

function build592(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run592() returns int {
    return build592("a", 592).length();
}

function build593(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run593() returns int {
    return build593("a", 593).length();
}

function build594(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run594() returns int {
    return build594("a", 594).length();
}

function build595(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run595() returns int {
    return build595("a", 595).length();
}

function build596(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run596() returns int {
    return build596("a", 596).length();
}

function build597(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run597() returns int {
    return build597("a", 597).length();
}

function build598(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run598() returns int {
    return build598("a", 598).length();
}

function build599(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run599() returns int {
    return build599("a", 599).length();
}

function build600(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run600() returns int {
    return build600("a", 600).length();
}

function build601(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run601() returns int {
    return build601("a", 601).length();
}

function build602(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run602() returns int {
    return build602("a", 602).length();
}

function build603(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run603() returns int {
    return build603("a", 603).length();
}

function build604(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run604() returns int {
    return build604("a", 604).length();
}

function build605(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run605() returns int {
    return build605("a", 605).length();
}

function build606(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run606() returns int {
    return build606("a", 606).length();
}

function build607(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run607() returns int {
    return build607("a", 607).length();
}

function build608(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run608() returns int {
    return build608("a", 608).length();
}

function build609(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run609() returns int {
    return build609("a", 609).length();
}

function build610(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run610() returns int {
    return build610("a", 610).length();
}

function build611(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run611() returns int {
    return build611("a", 611).length();
}

function build612(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run612() returns int {
    return build612("a", 612).length();
}

function build613(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run613() returns int {
    return build613("a", 613).length();
}

function build614(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run614() returns int {
    return build614("a", 614).length();
}

function build615(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run615() returns int {
    return build615("a", 615).length();
}

function build616(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run616() returns int {
    return build616("a", 616).length();
}

function build617(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run617() returns int {
    return build617("a", 617).length();
}

function build618(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run618() returns int {
    return build618("a", 618).length();
}

function build619(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run619() returns int {
    return build619("a", 619).length();
}

function build620(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run620() returns int {
    return build620("a", 620).length();
}

function build621(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run621() returns int {
    return build621("a", 621).length();
}

function build622(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run622() returns int {
    return build622("a", 622).length();
}

function build623(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run623() returns int {
    return build623("a", 623).length();
}

function build624(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run624() returns int {
    return build624("a", 624).length();
}

function build625(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run625() returns int {
    return build625("a", 625).length();
}

function build626(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run626() returns int {
    return build626("a", 626).length();
}

function build627(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run627() returns int {
    return build627("a", 627).length();
}

function build628(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run628() returns int {
    return build628("a", 628).length();
}

function build629(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run629() returns int {
    return build629("a", 629).length();
}

function build630(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run630() returns int {
    return build630("a", 630).length();
}

function build631(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run631() returns int {
    return build631("a", 631).length();
}

function build632(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run632() returns int {
    return build632("a", 632).length();
}

function build633(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run633() returns int {
    return build633("a", 633).length();
}

function build634(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run634() returns int {
    return build634("a", 634).length();
}

function build635(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run635() returns int {
    return build635("a", 635).length();
}

function build636(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run636() returns int {
    return build636("a", 636).length();
}

function build637(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run637() returns int {
    return build637("a", 637).length();
}

function build638(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run638() returns int {
    return build638("a", 638).length();
}

function build639(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run639() returns int {
    return build639("a", 639).length();
}

function build640(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run640() returns int {
    return build640("a", 640).length();
}

function build641(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run641() returns int {
    return build641("a", 641).length();
}

function build642(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run642() returns int {
    return build642("a", 642).length();
}

function build643(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run643() returns int {
    return build643("a", 643).length();
}

function build644(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run644() returns int {
    return build644("a", 644).length();
}

function build645(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run645() returns int {
    return build645("a", 645).length();
}

function build646(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run646() returns int {
    return build646("a", 646).length();
}

function build647(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run647() returns int {
    return build647("a", 647).length();
}

function build648(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run648() returns int {
    return build648("a", 648).length();
}

function build649(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run649() returns int {
    return build649("a", 649).length();
}

function build650(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run650() returns int {
    return build650("a", 650).length();
}

function build651(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run651() returns int {
    return build651("a", 651).length();
}

function build652(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run652() returns int {
    return build652("a", 652).length();
}

function build653(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run653() returns int {
    return build653("a", 653).length();
}

function build654(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run654() returns int {
    return build654("a", 654).length();
}

function build655(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run655() returns int {
    return build655("a", 655).length();
}

function build656(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run656() returns int {
    return build656("a", 656).length();
}

function build657(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run657() returns int {
    return build657("a", 657).length();
}

function build658(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run658() returns int {
    return build658("a", 658).length();
}

function build659(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run659() returns int {
    return build659("a", 659).length();
}

function build660(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run660() returns int {
    return build660("a", 660).length();
}

function build661(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run661() returns int {
    return build661("a", 661).length();
}

function build662(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run662() returns int {
    return build662("a", 662).length();
}

function build663(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run663() returns int {
    return build663("a", 663).length();
}

function build664(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run664() returns int {
    return build664("a", 664).length();
}

function build665(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run665() returns int {
    return build665("a", 665).length();
}

function build666(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run666() returns int {
    return build666("a", 666).length();
}

function build667(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run667() returns int {
    return build667("a", 667).length();
}

function build668(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run668() returns int {
    return build668("a", 668).length();
}

function build669(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run669() returns int {
    return build669("a", 669).length();
}

function build670(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run670() returns int {
    return build670("a", 670).length();
}

function build671(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run671() returns int {
    return build671("a", 671).length();
}

function build672(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run672() returns int {
    return build672("a", 672).length();
}

function build673(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run673() returns int {
    return build673("a", 673).length();
}

function build674(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run674() returns int {
    return build674("a", 674).length();
}

function build675(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run675() returns int {
    return build675("a", 675).length();
}

function build676(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run676() returns int {
    return build676("a", 676).length();
}

function build677(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run677() returns int {
    return build677("a", 677).length();
}

function build678(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run678() returns int {
    return build678("a", 678).length();
}

function build679(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run679() returns int {
    return build679("a", 679).length();
}

function build680(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run680() returns int {
    return build680("a", 680).length();
}

function build681(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run681() returns int {
    return build681("a", 681).length();
}

function build682(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run682() returns int {
    return build682("a", 682).length();
}

function build683(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run683() returns int {
    return build683("a", 683).length();
}

function build684(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run684() returns int {
    return build684("a", 684).length();
}

function build685(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run685() returns int {
    return build685("a", 685).length();
}

function build686(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run686() returns int {
    return build686("a", 686).length();
}

function build687(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run687() returns int {
    return build687("a", 687).length();
}

function build688(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run688() returns int {
    return build688("a", 688).length();
}

function build689(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run689() returns int {
    return build689("a", 689).length();
}

function build690(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run690() returns int {
    return build690("a", 690).length();
}

function build691(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run691() returns int {
    return build691("a", 691).length();
}

function build692(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run692() returns int {
    return build692("a", 692).length();
}

function build693(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run693() returns int {
    return build693("a", 693).length();
}

function build694(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run694() returns int {
    return build694("a", 694).length();
}

function build695(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run695() returns int {
    return build695("a", 695).length();
}

function build696(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run696() returns int {
    return build696("a", 696).length();
}

function build697(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run697() returns int {
    return build697("a", 697).length();
}

function build698(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run698() returns int {
    return build698("a", 698).length();
}

function build699(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run699() returns int {
    return build699("a", 699).length();
}

function build700(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run700() returns int {
    return build700("a", 700).length();
}

function build701(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run701() returns int {
    return build701("a", 701).length();
}

function build702(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run702() returns int {
    return build702("a", 702).length();
}

function build703(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run703() returns int {
    return build703("a", 703).length();
}

function build704(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run704() returns int {
    return build704("a", 704).length();
}

function build705(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run705() returns int {
    return build705("a", 705).length();
}

function build706(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run706() returns int {
    return build706("a", 706).length();
}

function build707(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run707() returns int {
    return build707("a", 707).length();
}

function build708(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run708() returns int {
    return build708("a", 708).length();
}

function build709(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run709() returns int {
    return build709("a", 709).length();
}

function build710(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run710() returns int {
    return build710("a", 710).length();
}

function build711(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run711() returns int {
    return build711("a", 711).length();
}

function build712(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run712() returns int {
    return build712("a", 712).length();
}

function build713(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run713() returns int {
    return build713("a", 713).length();
}

function build714(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run714() returns int {
    return build714("a", 714).length();
}

function build715(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run715() returns int {
    return build715("a", 715).length();
}

function build716(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run716() returns int {
    return build716("a", 716).length();
}

function build717(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run717() returns int {
    return build717("a", 717).length();
}

function build718(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run718() returns int {
    return build718("a", 718).length();
}

function build719(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run719() returns int {
    return build719("a", 719).length();
}

function build720(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run720() returns int {
    return build720("a", 720).length();
}

function build721(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run721() returns int {
    return build721("a", 721).length();
}

function build722(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run722() returns int {
    return build722("a", 722).length();
}

function build723(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run723() returns int {
    return build723("a", 723).length();
}

function build724(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run724() returns int {
    return build724("a", 724).length();
}

function build725(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run725() returns int {
    return build725("a", 725).length();
}

function build726(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run726() returns int {
    return build726("a", 726).length();
}

function build727(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run727() returns int {
    return build727("a", 727).length();
}

function build728(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run728() returns int {
    return build728("a", 728).length();
}

function build729(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run729() returns int {
    return build729("a", 729).length();
}

function build730(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run730() returns int {
    return build730("a", 730).length();
}

function build731(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run731() returns int {
    return build731("a", 731).length();
}

function build732(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run732() returns int {
    return build732("a", 732).length();
}

function build733(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run733() returns int {
    return build733("a", 733).length();
}

function build734(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run734() returns int {
    return build734("a", 734).length();
}

function build735(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run735() returns int {
    return build735("a", 735).length();
}

function build736(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run736() returns int {
    return build736("a", 736).length();
}

function build737(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run737() returns int {
    return build737("a", 737).length();
}

function build738(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run738() returns int {
    return build738("a", 738).length();
}

function build739(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run739() returns int {
    return build739("a", 739).length();
}

function build740(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run740() returns int {
    return build740("a", 740).length();
}

function build741(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run741() returns int {
    return build741("a", 741).length();
}

function build742(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run742() returns int {
    return build742("a", 742).length();
}

function build743(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run743() returns int {
    return build743("a", 743).length();
}

function build744(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run744() returns int {
    return build744("a", 744).length();
}

function build745(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run745() returns int {
    return build745("a", 745).length();
}

function build746(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run746() returns int {
    return build746("a", 746).length();
}

function build747(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run747() returns int {
    return build747("a", 747).length();
}

function build748(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run748() returns int {
    return build748("a", 748).length();
}

function build749(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run749() returns int {
    return build749("a", 749).length();
}

function build750(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run750() returns int {
    return build750("a", 750).length();
}

function build751(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run751() returns int {
    return build751("a", 751).length();
}

function build752(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run752() returns int {
    return build752("a", 752).length();
}

function build753(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run753() returns int {
    return build753("a", 753).length();
}

function build754(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run754() returns int {
    return build754("a", 754).length();
}

function build755(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run755() returns int {
    return build755("a", 755).length();
}

function build756(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run756() returns int {
    return build756("a", 756).length();
}

function build757(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run757() returns int {
    return build757("a", 757).length();
}

function build758(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run758() returns int {
    return build758("a", 758).length();
}

function build759(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run759() returns int {
    return build759("a", 759).length();
}

function build760(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run760() returns int {
    return build760("a", 760).length();
}

function build761(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run761() returns int {
    return build761("a", 761).length();
}

function build762(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run762() returns int {
    return build762("a", 762).length();
}

function build763(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run763() returns int {
    return build763("a", 763).length();
}

function build764(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run764() returns int {
    return build764("a", 764).length();
}

function build765(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run765() returns int {
    return build765("a", 765).length();
}

function build766(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run766() returns int {
    return build766("a", 766).length();
}

function build767(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run767() returns int {
    return build767("a", 767).length();
}

function build768(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run768() returns int {
    return build768("a", 768).length();
}

function build769(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run769() returns int {
    return build769("a", 769).length();
}

function build770(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run770() returns int {
    return build770("a", 770).length();
}

function build771(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run771() returns int {
    return build771("a", 771).length();
}

function build772(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run772() returns int {
    return build772("a", 772).length();
}

function build773(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run773() returns int {
    return build773("a", 773).length();
}

function build774(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run774() returns int {
    return build774("a", 774).length();
}

function build775(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run775() returns int {
    return build775("a", 775).length();
}

function build776(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run776() returns int {
    return build776("a", 776).length();
}

function build777(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run777() returns int {
    return build777("a", 777).length();
}

function build778(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run778() returns int {
    return build778("a", 778).length();
}

function build779(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run779() returns int {
    return build779("a", 779).length();
}

function build780(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run780() returns int {
    return build780("a", 780).length();
}

function build781(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run781() returns int {
    return build781("a", 781).length();
}

function build782(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run782() returns int {
    return build782("a", 782).length();
}

function build783(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run783() returns int {
    return build783("a", 783).length();
}

function build784(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run784() returns int {
    return build784("a", 784).length();
}

function build785(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run785() returns int {
    return build785("a", 785).length();
}

function build786(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run786() returns int {
    return build786("a", 786).length();
}

function build787(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run787() returns int {
    return build787("a", 787).length();
}

function build788(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run788() returns int {
    return build788("a", 788).length();
}

function build789(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run789() returns int {
    return build789("a", 789).length();
}

function build790(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run790() returns int {
    return build790("a", 790).length();
}

function build791(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run791() returns int {
    return build791("a", 791).length();
}

function build792(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run792() returns int {
    return build792("a", 792).length();
}

function build793(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run793() returns int {
    return build793("a", 793).length();
}

function build794(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run794() returns int {
    return build794("a", 794).length();
}

function build795(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run795() returns int {
    return build795("a", 795).length();
}

function build796(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run796() returns int {
    return build796("a", 796).length();
}

function build797(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run797() returns int {
    return build797("a", 797).length();
}

function build798(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run798() returns int {
    return build798("a", 798).length();
}

function build799(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run799() returns int {
    return build799("a", 799).length();
}

function build800(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run800() returns int {
    return build800("a", 800).length();
}

function build801(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run801() returns int {
    return build801("a", 801).length();
}

function build802(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run802() returns int {
    return build802("a", 802).length();
}

function build803(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run803() returns int {
    return build803("a", 803).length();
}

function build804(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run804() returns int {
    return build804("a", 804).length();
}

function build805(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run805() returns int {
    return build805("a", 805).length();
}

function build806(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run806() returns int {
    return build806("a", 806).length();
}

function build807(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run807() returns int {
    return build807("a", 807).length();
}

function build808(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run808() returns int {
    return build808("a", 808).length();
}

function build809(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run809() returns int {
    return build809("a", 809).length();
}

function build810(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run810() returns int {
    return build810("a", 810).length();
}

function build811(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run811() returns int {
    return build811("a", 811).length();
}

function build812(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run812() returns int {
    return build812("a", 812).length();
}

function build813(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run813() returns int {
    return build813("a", 813).length();
}

function build814(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run814() returns int {
    return build814("a", 814).length();
}

function build815(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run815() returns int {
    return build815("a", 815).length();
}

function build816(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run816() returns int {
    return build816("a", 816).length();
}

function build817(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run817() returns int {
    return build817("a", 817).length();
}

function build818(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run818() returns int {
    return build818("a", 818).length();
}

function build819(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run819() returns int {
    return build819("a", 819).length();
}

function build820(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run820() returns int {
    return build820("a", 820).length();
}

function build821(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run821() returns int {
    return build821("a", 821).length();
}

function build822(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run822() returns int {
    return build822("a", 822).length();
}

function build823(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run823() returns int {
    return build823("a", 823).length();
}

function build824(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run824() returns int {
    return build824("a", 824).length();
}

function build825(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run825() returns int {
    return build825("a", 825).length();
}

function build826(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run826() returns int {
    return build826("a", 826).length();
}

function build827(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run827() returns int {
    return build827("a", 827).length();
}

function build828(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run828() returns int {
    return build828("a", 828).length();
}

function build829(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run829() returns int {
    return build829("a", 829).length();
}

function build830(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run830() returns int {
    return build830("a", 830).length();
}

function build831(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run831() returns int {
    return build831("a", 831).length();
}

function build832(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run832() returns int {
    return build832("a", 832).length();
}

function build833(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run833() returns int {
    return build833("a", 833).length();
}

function build834(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run834() returns int {
    return build834("a", 834).length();
}

function build835(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run835() returns int {
    return build835("a", 835).length();
}

function build836(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run836() returns int {
    return build836("a", 836).length();
}

function build837(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run837() returns int {
    return build837("a", 837).length();
}

function build838(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run838() returns int {
    return build838("a", 838).length();
}

function build839(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run839() returns int {
    return build839("a", 839).length();
}

function build840(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run840() returns int {
    return build840("a", 840).length();
}

function build841(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run841() returns int {
    return build841("a", 841).length();
}

function build842(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run842() returns int {
    return build842("a", 842).length();
}

function build843(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run843() returns int {
    return build843("a", 843).length();
}

function build844(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run844() returns int {
    return build844("a", 844).length();
}

function build845(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run845() returns int {
    return build845("a", 845).length();
}

function build846(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run846() returns int {
    return build846("a", 846).length();
}

function build847(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run847() returns int {
    return build847("a", 847).length();
}

function build848(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run848() returns int {
    return build848("a", 848).length();
}

function build849(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run849() returns int {
    return build849("a", 849).length();
}

function build850(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run850() returns int {
    return build850("a", 850).length();
}

function build851(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run851() returns int {
    return build851("a", 851).length();
}

function build852(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run852() returns int {
    return build852("a", 852).length();
}

function build853(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run853() returns int {
    return build853("a", 853).length();
}

function build854(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run854() returns int {
    return build854("a", 854).length();
}

function build855(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run855() returns int {
    return build855("a", 855).length();
}

function build856(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run856() returns int {
    return build856("a", 856).length();
}

function build857(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run857() returns int {
    return build857("a", 857).length();
}

function build858(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run858() returns int {
    return build858("a", 858).length();
}

function build859(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run859() returns int {
    return build859("a", 859).length();
}

function build860(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run860() returns int {
    return build860("a", 860).length();
}

function build861(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run861() returns int {
    return build861("a", 861).length();
}

function build862(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run862() returns int {
    return build862("a", 862).length();
}

function build863(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run863() returns int {
    return build863("a", 863).length();
}

function build864(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run864() returns int {
    return build864("a", 864).length();
}

function build865(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run865() returns int {
    return build865("a", 865).length();
}

function build866(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run866() returns int {
    return build866("a", 866).length();
}

function build867(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run867() returns int {
    return build867("a", 867).length();
}

function build868(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run868() returns int {
    return build868("a", 868).length();
}

function build869(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run869() returns int {
    return build869("a", 869).length();
}

function build870(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run870() returns int {
    return build870("a", 870).length();
}

function build871(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run871() returns int {
    return build871("a", 871).length();
}

function build872(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run872() returns int {
    return build872("a", 872).length();
}

function build873(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run873() returns int {
    return build873("a", 873).length();
}

function build874(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run874() returns int {
    return build874("a", 874).length();
}

function build875(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run875() returns int {
    return build875("a", 875).length();
}

function build876(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run876() returns int {
    return build876("a", 876).length();
}

function build877(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run877() returns int {
    return build877("a", 877).length();
}

function build878(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run878() returns int {
    return build878("a", 878).length();
}

function build879(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run879() returns int {
    return build879("a", 879).length();
}

function build880(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run880() returns int {
    return build880("a", 880).length();
}

function build881(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run881() returns int {
    return build881("a", 881).length();
}

function build882(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run882() returns int {
    return build882("a", 882).length();
}

function build883(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run883() returns int {
    return build883("a", 883).length();
}

function build884(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run884() returns int {
    return build884("a", 884).length();
}

function build885(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run885() returns int {
    return build885("a", 885).length();
}

function build886(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run886() returns int {
    return build886("a", 886).length();
}

function build887(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run887() returns int {
    return build887("a", 887).length();
}

function build888(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run888() returns int {
    return build888("a", 888).length();
}

function build889(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run889() returns int {
    return build889("a", 889).length();
}

function build890(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run890() returns int {
    return build890("a", 890).length();
}

function build891(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run891() returns int {
    return build891("a", 891).length();
}

function build892(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run892() returns int {
    return build892("a", 892).length();
}

function build893(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run893() returns int {
    return build893("a", 893).length();
}

function build894(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run894() returns int {
    return build894("a", 894).length();
}

function build895(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run895() returns int {
    return build895("a", 895).length();
}

function build896(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run896() returns int {
    return build896("a", 896).length();
}

function build897(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run897() returns int {
    return build897("a", 897).length();
}

function build898(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run898() returns int {
    return build898("a", 898).length();
}

function build899(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run899() returns int {
    return build899("a", 899).length();
}

function build900(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run900() returns int {
    return build900("a", 900).length();
}

function build901(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run901() returns int {
    return build901("a", 901).length();
}

function build902(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run902() returns int {
    return build902("a", 902).length();
}

function build903(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run903() returns int {
    return build903("a", 903).length();
}

function build904(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run904() returns int {
    return build904("a", 904).length();
}

function build905(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run905() returns int {
    return build905("a", 905).length();
}

function build906(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run906() returns int {
    return build906("a", 906).length();
}

function build907(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run907() returns int {
    return build907("a", 907).length();
}

function build908(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run908() returns int {
    return build908("a", 908).length();
}

function build909(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run909() returns int {
    return build909("a", 909).length();
}

function build910(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run910() returns int {
    return build910("a", 910).length();
}

function build911(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run911() returns int {
    return build911("a", 911).length();
}

function build912(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run912() returns int {
    return build912("a", 912).length();
}

function build913(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run913() returns int {
    return build913("a", 913).length();
}

function build914(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run914() returns int {
    return build914("a", 914).length();
}

function build915(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run915() returns int {
    return build915("a", 915).length();
}

function build916(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run916() returns int {
    return build916("a", 916).length();
}

function build917(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run917() returns int {
    return build917("a", 917).length();
}

function build918(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run918() returns int {
    return build918("a", 918).length();
}

function build919(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run919() returns int {
    return build919("a", 919).length();
}

function build920(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run920() returns int {
    return build920("a", 920).length();
}

function build921(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run921() returns int {
    return build921("a", 921).length();
}

function build922(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run922() returns int {
    return build922("a", 922).length();
}

function build923(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run923() returns int {
    return build923("a", 923).length();
}

function build924(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run924() returns int {
    return build924("a", 924).length();
}

function build925(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run925() returns int {
    return build925("a", 925).length();
}

function build926(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run926() returns int {
    return build926("a", 926).length();
}

function build927(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run927() returns int {
    return build927("a", 927).length();
}

function build928(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run928() returns int {
    return build928("a", 928).length();
}

function build929(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run929() returns int {
    return build929("a", 929).length();
}

function build930(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run930() returns int {
    return build930("a", 930).length();
}

function build931(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run931() returns int {
    return build931("a", 931).length();
}

function build932(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run932() returns int {
    return build932("a", 932).length();
}

function build933(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run933() returns int {
    return build933("a", 933).length();
}

function build934(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run934() returns int {
    return build934("a", 934).length();
}

function build935(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run935() returns int {
    return build935("a", 935).length();
}

function build936(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run936() returns int {
    return build936("a", 936).length();
}

function build937(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run937() returns int {
    return build937("a", 937).length();
}

function build938(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run938() returns int {
    return build938("a", 938).length();
}

function build939(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run939() returns int {
    return build939("a", 939).length();
}

function build940(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run940() returns int {
    return build940("a", 940).length();
}

function build941(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run941() returns int {
    return build941("a", 941).length();
}

function build942(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run942() returns int {
    return build942("a", 942).length();
}

function build943(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run943() returns int {
    return build943("a", 943).length();
}

function build944(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run944() returns int {
    return build944("a", 944).length();
}

function build945(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run945() returns int {
    return build945("a", 945).length();
}

function build946(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run946() returns int {
    return build946("a", 946).length();
}

function build947(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run947() returns int {
    return build947("a", 947).length();
}

function build948(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run948() returns int {
    return build948("a", 948).length();
}

function build949(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run949() returns int {
    return build949("a", 949).length();
}

function build950(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run950() returns int {
    return build950("a", 950).length();
}

function build951(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run951() returns int {
    return build951("a", 951).length();
}

function build952(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run952() returns int {
    return build952("a", 952).length();
}

function build953(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run953() returns int {
    return build953("a", 953).length();
}

function build954(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run954() returns int {
    return build954("a", 954).length();
}

function build955(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run955() returns int {
    return build955("a", 955).length();
}

function build956(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run956() returns int {
    return build956("a", 956).length();
}

function build957(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run957() returns int {
    return build957("a", 957).length();
}

function build958(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run958() returns int {
    return build958("a", 958).length();
}

function build959(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run959() returns int {
    return build959("a", 959).length();
}

function build960(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run960() returns int {
    return build960("a", 960).length();
}

function build961(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run961() returns int {
    return build961("a", 961).length();
}

function build962(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run962() returns int {
    return build962("a", 962).length();
}

function build963(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run963() returns int {
    return build963("a", 963).length();
}

function build964(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run964() returns int {
    return build964("a", 964).length();
}

function build965(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run965() returns int {
    return build965("a", 965).length();
}

function build966(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run966() returns int {
    return build966("a", 966).length();
}

function build967(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run967() returns int {
    return build967("a", 967).length();
}

function build968(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run968() returns int {
    return build968("a", 968).length();
}

function build969(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run969() returns int {
    return build969("a", 969).length();
}

function build970(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run970() returns int {
    return build970("a", 970).length();
}

function build971(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run971() returns int {
    return build971("a", 971).length();
}

function build972(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run972() returns int {
    return build972("a", 972).length();
}

function build973(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run973() returns int {
    return build973("a", 973).length();
}

function build974(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run974() returns int {
    return build974("a", 974).length();
}

function build975(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run975() returns int {
    return build975("a", 975).length();
}

function build976(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run976() returns int {
    return build976("a", 976).length();
}

function build977(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run977() returns int {
    return build977("a", 977).length();
}

function build978(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run978() returns int {
    return build978("a", 978).length();
}

function build979(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run979() returns int {
    return build979("a", 979).length();
}

function build980(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run980() returns int {
    return build980("a", 980).length();
}

function build981(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run981() returns int {
    return build981("a", 981).length();
}

function build982(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run982() returns int {
    return build982("a", 982).length();
}

function build983(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run983() returns int {
    return build983("a", 983).length();
}

function build984(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run984() returns int {
    return build984("a", 984).length();
}

function build985(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run985() returns int {
    return build985("a", 985).length();
}

function build986(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run986() returns int {
    return build986("a", 986).length();
}

function build987(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run987() returns int {
    return build987("a", 987).length();
}

function build988(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run988() returns int {
    return build988("a", 988).length();
}

function build989(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run989() returns int {
    return build989("a", 989).length();
}

function build990(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run990() returns int {
    return build990("a", 990).length();
}

function build991(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run991() returns int {
    return build991("a", 991).length();
}

function build992(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run992() returns int {
    return build992("a", 992).length();
}

function build993(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run993() returns int {
    return build993("a", 993).length();
}

function build994(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run994() returns int {
    return build994("a", 994).length();
}

function build995(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run995() returns int {
    return build995("a", 995).length();
}

function build996(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run996() returns int {
    return build996("a", 996).length();
}

function build997(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run997() returns int {
    return build997("a", 997).length();
}

function build998(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run998() returns int {
    return build998("a", 998).length();
}

function build999(string name, int id) returns xml {
    xmlns "http://example.com/local" as l;
    xml item = xml `<ns:item id="${id}"><l:name>${name}</l:name><!-- c --><?pi data?></ns:item>`;
    xml names = item/<l:name>;
    xml all = item/**/<*>;
    xml filtered = item.<ns:item>;
    xml children = item/*;
    return names + all + filtered + children;
}

function run999() returns int {
    return build999("a", 999).length();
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
