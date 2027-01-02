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


type Emp0 record {|
    int id;
    string dept;
    int salary;
|};

type Dept0 record {|
    string name;
    int floor;
|};

function join0(Emp0[] emps, Dept0[] depts) returns [string, int, int][] {
    return from Emp0 e in emps
        join Dept0 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin0(Emp0[] emps, Dept0[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group0(Emp0[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect0(Emp0[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map0(Emp0[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested0(Emp0[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run0() returns int {
    Emp0[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept0[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map0(emps);
    int mapped = m is error ? 0 : m.length();
    return join0(emps, depts).length() + outerJoin0(emps, depts).length() + group0(emps).length()
        + collect0(emps) + nested0(emps).length() + mapped;
}

type Emp1 record {|
    int id;
    string dept;
    int salary;
|};

type Dept1 record {|
    string name;
    int floor;
|};

function join1(Emp1[] emps, Dept1[] depts) returns [string, int, int][] {
    return from Emp1 e in emps
        join Dept1 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin1(Emp1[] emps, Dept1[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group1(Emp1[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect1(Emp1[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map1(Emp1[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested1(Emp1[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run1() returns int {
    Emp1[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept1[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map1(emps);
    int mapped = m is error ? 0 : m.length();
    return join1(emps, depts).length() + outerJoin1(emps, depts).length() + group1(emps).length()
        + collect1(emps) + nested1(emps).length() + mapped;
}

type Emp2 record {|
    int id;
    string dept;
    int salary;
|};

type Dept2 record {|
    string name;
    int floor;
|};

function join2(Emp2[] emps, Dept2[] depts) returns [string, int, int][] {
    return from Emp2 e in emps
        join Dept2 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin2(Emp2[] emps, Dept2[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group2(Emp2[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect2(Emp2[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map2(Emp2[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested2(Emp2[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run2() returns int {
    Emp2[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept2[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map2(emps);
    int mapped = m is error ? 0 : m.length();
    return join2(emps, depts).length() + outerJoin2(emps, depts).length() + group2(emps).length()
        + collect2(emps) + nested2(emps).length() + mapped;
}

type Emp3 record {|
    int id;
    string dept;
    int salary;
|};

type Dept3 record {|
    string name;
    int floor;
|};

function join3(Emp3[] emps, Dept3[] depts) returns [string, int, int][] {
    return from Emp3 e in emps
        join Dept3 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin3(Emp3[] emps, Dept3[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group3(Emp3[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect3(Emp3[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map3(Emp3[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested3(Emp3[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run3() returns int {
    Emp3[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept3[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map3(emps);
    int mapped = m is error ? 0 : m.length();
    return join3(emps, depts).length() + outerJoin3(emps, depts).length() + group3(emps).length()
        + collect3(emps) + nested3(emps).length() + mapped;
}

type Emp4 record {|
    int id;
    string dept;
    int salary;
|};

type Dept4 record {|
    string name;
    int floor;
|};

function join4(Emp4[] emps, Dept4[] depts) returns [string, int, int][] {
    return from Emp4 e in emps
        join Dept4 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin4(Emp4[] emps, Dept4[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group4(Emp4[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect4(Emp4[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map4(Emp4[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested4(Emp4[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run4() returns int {
    Emp4[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept4[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map4(emps);
    int mapped = m is error ? 0 : m.length();
    return join4(emps, depts).length() + outerJoin4(emps, depts).length() + group4(emps).length()
        + collect4(emps) + nested4(emps).length() + mapped;
}

type Emp5 record {|
    int id;
    string dept;
    int salary;
|};

type Dept5 record {|
    string name;
    int floor;
|};

function join5(Emp5[] emps, Dept5[] depts) returns [string, int, int][] {
    return from Emp5 e in emps
        join Dept5 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin5(Emp5[] emps, Dept5[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group5(Emp5[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect5(Emp5[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map5(Emp5[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested5(Emp5[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run5() returns int {
    Emp5[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept5[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map5(emps);
    int mapped = m is error ? 0 : m.length();
    return join5(emps, depts).length() + outerJoin5(emps, depts).length() + group5(emps).length()
        + collect5(emps) + nested5(emps).length() + mapped;
}

type Emp6 record {|
    int id;
    string dept;
    int salary;
|};

type Dept6 record {|
    string name;
    int floor;
|};

function join6(Emp6[] emps, Dept6[] depts) returns [string, int, int][] {
    return from Emp6 e in emps
        join Dept6 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin6(Emp6[] emps, Dept6[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group6(Emp6[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect6(Emp6[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map6(Emp6[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested6(Emp6[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run6() returns int {
    Emp6[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept6[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map6(emps);
    int mapped = m is error ? 0 : m.length();
    return join6(emps, depts).length() + outerJoin6(emps, depts).length() + group6(emps).length()
        + collect6(emps) + nested6(emps).length() + mapped;
}

type Emp7 record {|
    int id;
    string dept;
    int salary;
|};

type Dept7 record {|
    string name;
    int floor;
|};

function join7(Emp7[] emps, Dept7[] depts) returns [string, int, int][] {
    return from Emp7 e in emps
        join Dept7 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin7(Emp7[] emps, Dept7[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group7(Emp7[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect7(Emp7[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map7(Emp7[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested7(Emp7[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run7() returns int {
    Emp7[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept7[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map7(emps);
    int mapped = m is error ? 0 : m.length();
    return join7(emps, depts).length() + outerJoin7(emps, depts).length() + group7(emps).length()
        + collect7(emps) + nested7(emps).length() + mapped;
}

type Emp8 record {|
    int id;
    string dept;
    int salary;
|};

type Dept8 record {|
    string name;
    int floor;
|};

function join8(Emp8[] emps, Dept8[] depts) returns [string, int, int][] {
    return from Emp8 e in emps
        join Dept8 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin8(Emp8[] emps, Dept8[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group8(Emp8[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect8(Emp8[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map8(Emp8[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested8(Emp8[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run8() returns int {
    Emp8[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept8[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map8(emps);
    int mapped = m is error ? 0 : m.length();
    return join8(emps, depts).length() + outerJoin8(emps, depts).length() + group8(emps).length()
        + collect8(emps) + nested8(emps).length() + mapped;
}

type Emp9 record {|
    int id;
    string dept;
    int salary;
|};

type Dept9 record {|
    string name;
    int floor;
|};

function join9(Emp9[] emps, Dept9[] depts) returns [string, int, int][] {
    return from Emp9 e in emps
        join Dept9 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin9(Emp9[] emps, Dept9[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group9(Emp9[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect9(Emp9[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map9(Emp9[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested9(Emp9[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run9() returns int {
    Emp9[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept9[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map9(emps);
    int mapped = m is error ? 0 : m.length();
    return join9(emps, depts).length() + outerJoin9(emps, depts).length() + group9(emps).length()
        + collect9(emps) + nested9(emps).length() + mapped;
}

type Emp10 record {|
    int id;
    string dept;
    int salary;
|};

type Dept10 record {|
    string name;
    int floor;
|};

function join10(Emp10[] emps, Dept10[] depts) returns [string, int, int][] {
    return from Emp10 e in emps
        join Dept10 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin10(Emp10[] emps, Dept10[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group10(Emp10[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect10(Emp10[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map10(Emp10[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested10(Emp10[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run10() returns int {
    Emp10[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept10[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map10(emps);
    int mapped = m is error ? 0 : m.length();
    return join10(emps, depts).length() + outerJoin10(emps, depts).length() + group10(emps).length()
        + collect10(emps) + nested10(emps).length() + mapped;
}

type Emp11 record {|
    int id;
    string dept;
    int salary;
|};

type Dept11 record {|
    string name;
    int floor;
|};

function join11(Emp11[] emps, Dept11[] depts) returns [string, int, int][] {
    return from Emp11 e in emps
        join Dept11 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin11(Emp11[] emps, Dept11[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group11(Emp11[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect11(Emp11[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map11(Emp11[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested11(Emp11[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run11() returns int {
    Emp11[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept11[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map11(emps);
    int mapped = m is error ? 0 : m.length();
    return join11(emps, depts).length() + outerJoin11(emps, depts).length() + group11(emps).length()
        + collect11(emps) + nested11(emps).length() + mapped;
}

type Emp12 record {|
    int id;
    string dept;
    int salary;
|};

type Dept12 record {|
    string name;
    int floor;
|};

function join12(Emp12[] emps, Dept12[] depts) returns [string, int, int][] {
    return from Emp12 e in emps
        join Dept12 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin12(Emp12[] emps, Dept12[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group12(Emp12[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect12(Emp12[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map12(Emp12[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested12(Emp12[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run12() returns int {
    Emp12[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept12[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map12(emps);
    int mapped = m is error ? 0 : m.length();
    return join12(emps, depts).length() + outerJoin12(emps, depts).length() + group12(emps).length()
        + collect12(emps) + nested12(emps).length() + mapped;
}

type Emp13 record {|
    int id;
    string dept;
    int salary;
|};

type Dept13 record {|
    string name;
    int floor;
|};

function join13(Emp13[] emps, Dept13[] depts) returns [string, int, int][] {
    return from Emp13 e in emps
        join Dept13 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin13(Emp13[] emps, Dept13[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group13(Emp13[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect13(Emp13[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map13(Emp13[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested13(Emp13[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run13() returns int {
    Emp13[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept13[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map13(emps);
    int mapped = m is error ? 0 : m.length();
    return join13(emps, depts).length() + outerJoin13(emps, depts).length() + group13(emps).length()
        + collect13(emps) + nested13(emps).length() + mapped;
}

type Emp14 record {|
    int id;
    string dept;
    int salary;
|};

type Dept14 record {|
    string name;
    int floor;
|};

function join14(Emp14[] emps, Dept14[] depts) returns [string, int, int][] {
    return from Emp14 e in emps
        join Dept14 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin14(Emp14[] emps, Dept14[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group14(Emp14[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect14(Emp14[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map14(Emp14[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested14(Emp14[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run14() returns int {
    Emp14[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept14[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map14(emps);
    int mapped = m is error ? 0 : m.length();
    return join14(emps, depts).length() + outerJoin14(emps, depts).length() + group14(emps).length()
        + collect14(emps) + nested14(emps).length() + mapped;
}

type Emp15 record {|
    int id;
    string dept;
    int salary;
|};

type Dept15 record {|
    string name;
    int floor;
|};

function join15(Emp15[] emps, Dept15[] depts) returns [string, int, int][] {
    return from Emp15 e in emps
        join Dept15 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin15(Emp15[] emps, Dept15[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group15(Emp15[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect15(Emp15[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map15(Emp15[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested15(Emp15[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run15() returns int {
    Emp15[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept15[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map15(emps);
    int mapped = m is error ? 0 : m.length();
    return join15(emps, depts).length() + outerJoin15(emps, depts).length() + group15(emps).length()
        + collect15(emps) + nested15(emps).length() + mapped;
}

type Emp16 record {|
    int id;
    string dept;
    int salary;
|};

type Dept16 record {|
    string name;
    int floor;
|};

function join16(Emp16[] emps, Dept16[] depts) returns [string, int, int][] {
    return from Emp16 e in emps
        join Dept16 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin16(Emp16[] emps, Dept16[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group16(Emp16[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect16(Emp16[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map16(Emp16[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested16(Emp16[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run16() returns int {
    Emp16[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept16[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map16(emps);
    int mapped = m is error ? 0 : m.length();
    return join16(emps, depts).length() + outerJoin16(emps, depts).length() + group16(emps).length()
        + collect16(emps) + nested16(emps).length() + mapped;
}

type Emp17 record {|
    int id;
    string dept;
    int salary;
|};

type Dept17 record {|
    string name;
    int floor;
|};

function join17(Emp17[] emps, Dept17[] depts) returns [string, int, int][] {
    return from Emp17 e in emps
        join Dept17 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin17(Emp17[] emps, Dept17[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group17(Emp17[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect17(Emp17[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map17(Emp17[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested17(Emp17[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run17() returns int {
    Emp17[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept17[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map17(emps);
    int mapped = m is error ? 0 : m.length();
    return join17(emps, depts).length() + outerJoin17(emps, depts).length() + group17(emps).length()
        + collect17(emps) + nested17(emps).length() + mapped;
}

type Emp18 record {|
    int id;
    string dept;
    int salary;
|};

type Dept18 record {|
    string name;
    int floor;
|};

function join18(Emp18[] emps, Dept18[] depts) returns [string, int, int][] {
    return from Emp18 e in emps
        join Dept18 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin18(Emp18[] emps, Dept18[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group18(Emp18[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect18(Emp18[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map18(Emp18[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested18(Emp18[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run18() returns int {
    Emp18[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept18[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map18(emps);
    int mapped = m is error ? 0 : m.length();
    return join18(emps, depts).length() + outerJoin18(emps, depts).length() + group18(emps).length()
        + collect18(emps) + nested18(emps).length() + mapped;
}

type Emp19 record {|
    int id;
    string dept;
    int salary;
|};

type Dept19 record {|
    string name;
    int floor;
|};

function join19(Emp19[] emps, Dept19[] depts) returns [string, int, int][] {
    return from Emp19 e in emps
        join Dept19 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin19(Emp19[] emps, Dept19[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group19(Emp19[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect19(Emp19[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map19(Emp19[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested19(Emp19[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run19() returns int {
    Emp19[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept19[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map19(emps);
    int mapped = m is error ? 0 : m.length();
    return join19(emps, depts).length() + outerJoin19(emps, depts).length() + group19(emps).length()
        + collect19(emps) + nested19(emps).length() + mapped;
}

type Emp20 record {|
    int id;
    string dept;
    int salary;
|};

type Dept20 record {|
    string name;
    int floor;
|};

function join20(Emp20[] emps, Dept20[] depts) returns [string, int, int][] {
    return from Emp20 e in emps
        join Dept20 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin20(Emp20[] emps, Dept20[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group20(Emp20[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect20(Emp20[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map20(Emp20[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested20(Emp20[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run20() returns int {
    Emp20[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept20[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map20(emps);
    int mapped = m is error ? 0 : m.length();
    return join20(emps, depts).length() + outerJoin20(emps, depts).length() + group20(emps).length()
        + collect20(emps) + nested20(emps).length() + mapped;
}

type Emp21 record {|
    int id;
    string dept;
    int salary;
|};

type Dept21 record {|
    string name;
    int floor;
|};

function join21(Emp21[] emps, Dept21[] depts) returns [string, int, int][] {
    return from Emp21 e in emps
        join Dept21 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin21(Emp21[] emps, Dept21[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group21(Emp21[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect21(Emp21[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map21(Emp21[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested21(Emp21[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run21() returns int {
    Emp21[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept21[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map21(emps);
    int mapped = m is error ? 0 : m.length();
    return join21(emps, depts).length() + outerJoin21(emps, depts).length() + group21(emps).length()
        + collect21(emps) + nested21(emps).length() + mapped;
}

type Emp22 record {|
    int id;
    string dept;
    int salary;
|};

type Dept22 record {|
    string name;
    int floor;
|};

function join22(Emp22[] emps, Dept22[] depts) returns [string, int, int][] {
    return from Emp22 e in emps
        join Dept22 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin22(Emp22[] emps, Dept22[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group22(Emp22[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect22(Emp22[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map22(Emp22[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested22(Emp22[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run22() returns int {
    Emp22[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept22[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map22(emps);
    int mapped = m is error ? 0 : m.length();
    return join22(emps, depts).length() + outerJoin22(emps, depts).length() + group22(emps).length()
        + collect22(emps) + nested22(emps).length() + mapped;
}

type Emp23 record {|
    int id;
    string dept;
    int salary;
|};

type Dept23 record {|
    string name;
    int floor;
|};

function join23(Emp23[] emps, Dept23[] depts) returns [string, int, int][] {
    return from Emp23 e in emps
        join Dept23 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin23(Emp23[] emps, Dept23[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group23(Emp23[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect23(Emp23[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map23(Emp23[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested23(Emp23[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run23() returns int {
    Emp23[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept23[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map23(emps);
    int mapped = m is error ? 0 : m.length();
    return join23(emps, depts).length() + outerJoin23(emps, depts).length() + group23(emps).length()
        + collect23(emps) + nested23(emps).length() + mapped;
}

type Emp24 record {|
    int id;
    string dept;
    int salary;
|};

type Dept24 record {|
    string name;
    int floor;
|};

function join24(Emp24[] emps, Dept24[] depts) returns [string, int, int][] {
    return from Emp24 e in emps
        join Dept24 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin24(Emp24[] emps, Dept24[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group24(Emp24[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect24(Emp24[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map24(Emp24[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested24(Emp24[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run24() returns int {
    Emp24[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept24[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map24(emps);
    int mapped = m is error ? 0 : m.length();
    return join24(emps, depts).length() + outerJoin24(emps, depts).length() + group24(emps).length()
        + collect24(emps) + nested24(emps).length() + mapped;
}

type Emp25 record {|
    int id;
    string dept;
    int salary;
|};

type Dept25 record {|
    string name;
    int floor;
|};

function join25(Emp25[] emps, Dept25[] depts) returns [string, int, int][] {
    return from Emp25 e in emps
        join Dept25 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin25(Emp25[] emps, Dept25[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group25(Emp25[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect25(Emp25[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map25(Emp25[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested25(Emp25[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run25() returns int {
    Emp25[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept25[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map25(emps);
    int mapped = m is error ? 0 : m.length();
    return join25(emps, depts).length() + outerJoin25(emps, depts).length() + group25(emps).length()
        + collect25(emps) + nested25(emps).length() + mapped;
}

type Emp26 record {|
    int id;
    string dept;
    int salary;
|};

type Dept26 record {|
    string name;
    int floor;
|};

function join26(Emp26[] emps, Dept26[] depts) returns [string, int, int][] {
    return from Emp26 e in emps
        join Dept26 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin26(Emp26[] emps, Dept26[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group26(Emp26[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect26(Emp26[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map26(Emp26[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested26(Emp26[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run26() returns int {
    Emp26[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept26[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map26(emps);
    int mapped = m is error ? 0 : m.length();
    return join26(emps, depts).length() + outerJoin26(emps, depts).length() + group26(emps).length()
        + collect26(emps) + nested26(emps).length() + mapped;
}

type Emp27 record {|
    int id;
    string dept;
    int salary;
|};

type Dept27 record {|
    string name;
    int floor;
|};

function join27(Emp27[] emps, Dept27[] depts) returns [string, int, int][] {
    return from Emp27 e in emps
        join Dept27 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin27(Emp27[] emps, Dept27[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group27(Emp27[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect27(Emp27[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map27(Emp27[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested27(Emp27[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run27() returns int {
    Emp27[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept27[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map27(emps);
    int mapped = m is error ? 0 : m.length();
    return join27(emps, depts).length() + outerJoin27(emps, depts).length() + group27(emps).length()
        + collect27(emps) + nested27(emps).length() + mapped;
}

type Emp28 record {|
    int id;
    string dept;
    int salary;
|};

type Dept28 record {|
    string name;
    int floor;
|};

function join28(Emp28[] emps, Dept28[] depts) returns [string, int, int][] {
    return from Emp28 e in emps
        join Dept28 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin28(Emp28[] emps, Dept28[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group28(Emp28[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect28(Emp28[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map28(Emp28[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested28(Emp28[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run28() returns int {
    Emp28[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept28[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map28(emps);
    int mapped = m is error ? 0 : m.length();
    return join28(emps, depts).length() + outerJoin28(emps, depts).length() + group28(emps).length()
        + collect28(emps) + nested28(emps).length() + mapped;
}

type Emp29 record {|
    int id;
    string dept;
    int salary;
|};

type Dept29 record {|
    string name;
    int floor;
|};

function join29(Emp29[] emps, Dept29[] depts) returns [string, int, int][] {
    return from Emp29 e in emps
        join Dept29 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin29(Emp29[] emps, Dept29[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group29(Emp29[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect29(Emp29[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map29(Emp29[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested29(Emp29[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run29() returns int {
    Emp29[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept29[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map29(emps);
    int mapped = m is error ? 0 : m.length();
    return join29(emps, depts).length() + outerJoin29(emps, depts).length() + group29(emps).length()
        + collect29(emps) + nested29(emps).length() + mapped;
}

type Emp30 record {|
    int id;
    string dept;
    int salary;
|};

type Dept30 record {|
    string name;
    int floor;
|};

function join30(Emp30[] emps, Dept30[] depts) returns [string, int, int][] {
    return from Emp30 e in emps
        join Dept30 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin30(Emp30[] emps, Dept30[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group30(Emp30[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect30(Emp30[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map30(Emp30[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested30(Emp30[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run30() returns int {
    Emp30[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept30[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map30(emps);
    int mapped = m is error ? 0 : m.length();
    return join30(emps, depts).length() + outerJoin30(emps, depts).length() + group30(emps).length()
        + collect30(emps) + nested30(emps).length() + mapped;
}

type Emp31 record {|
    int id;
    string dept;
    int salary;
|};

type Dept31 record {|
    string name;
    int floor;
|};

function join31(Emp31[] emps, Dept31[] depts) returns [string, int, int][] {
    return from Emp31 e in emps
        join Dept31 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin31(Emp31[] emps, Dept31[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group31(Emp31[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect31(Emp31[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map31(Emp31[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested31(Emp31[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run31() returns int {
    Emp31[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept31[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map31(emps);
    int mapped = m is error ? 0 : m.length();
    return join31(emps, depts).length() + outerJoin31(emps, depts).length() + group31(emps).length()
        + collect31(emps) + nested31(emps).length() + mapped;
}

type Emp32 record {|
    int id;
    string dept;
    int salary;
|};

type Dept32 record {|
    string name;
    int floor;
|};

function join32(Emp32[] emps, Dept32[] depts) returns [string, int, int][] {
    return from Emp32 e in emps
        join Dept32 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin32(Emp32[] emps, Dept32[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group32(Emp32[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect32(Emp32[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map32(Emp32[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested32(Emp32[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run32() returns int {
    Emp32[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept32[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map32(emps);
    int mapped = m is error ? 0 : m.length();
    return join32(emps, depts).length() + outerJoin32(emps, depts).length() + group32(emps).length()
        + collect32(emps) + nested32(emps).length() + mapped;
}

type Emp33 record {|
    int id;
    string dept;
    int salary;
|};

type Dept33 record {|
    string name;
    int floor;
|};

function join33(Emp33[] emps, Dept33[] depts) returns [string, int, int][] {
    return from Emp33 e in emps
        join Dept33 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin33(Emp33[] emps, Dept33[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group33(Emp33[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect33(Emp33[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map33(Emp33[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested33(Emp33[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run33() returns int {
    Emp33[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept33[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map33(emps);
    int mapped = m is error ? 0 : m.length();
    return join33(emps, depts).length() + outerJoin33(emps, depts).length() + group33(emps).length()
        + collect33(emps) + nested33(emps).length() + mapped;
}

type Emp34 record {|
    int id;
    string dept;
    int salary;
|};

type Dept34 record {|
    string name;
    int floor;
|};

function join34(Emp34[] emps, Dept34[] depts) returns [string, int, int][] {
    return from Emp34 e in emps
        join Dept34 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin34(Emp34[] emps, Dept34[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group34(Emp34[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect34(Emp34[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map34(Emp34[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested34(Emp34[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run34() returns int {
    Emp34[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept34[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map34(emps);
    int mapped = m is error ? 0 : m.length();
    return join34(emps, depts).length() + outerJoin34(emps, depts).length() + group34(emps).length()
        + collect34(emps) + nested34(emps).length() + mapped;
}

type Emp35 record {|
    int id;
    string dept;
    int salary;
|};

type Dept35 record {|
    string name;
    int floor;
|};

function join35(Emp35[] emps, Dept35[] depts) returns [string, int, int][] {
    return from Emp35 e in emps
        join Dept35 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin35(Emp35[] emps, Dept35[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group35(Emp35[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect35(Emp35[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map35(Emp35[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested35(Emp35[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run35() returns int {
    Emp35[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept35[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map35(emps);
    int mapped = m is error ? 0 : m.length();
    return join35(emps, depts).length() + outerJoin35(emps, depts).length() + group35(emps).length()
        + collect35(emps) + nested35(emps).length() + mapped;
}

type Emp36 record {|
    int id;
    string dept;
    int salary;
|};

type Dept36 record {|
    string name;
    int floor;
|};

function join36(Emp36[] emps, Dept36[] depts) returns [string, int, int][] {
    return from Emp36 e in emps
        join Dept36 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin36(Emp36[] emps, Dept36[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group36(Emp36[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect36(Emp36[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map36(Emp36[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested36(Emp36[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run36() returns int {
    Emp36[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept36[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map36(emps);
    int mapped = m is error ? 0 : m.length();
    return join36(emps, depts).length() + outerJoin36(emps, depts).length() + group36(emps).length()
        + collect36(emps) + nested36(emps).length() + mapped;
}

type Emp37 record {|
    int id;
    string dept;
    int salary;
|};

type Dept37 record {|
    string name;
    int floor;
|};

function join37(Emp37[] emps, Dept37[] depts) returns [string, int, int][] {
    return from Emp37 e in emps
        join Dept37 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin37(Emp37[] emps, Dept37[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group37(Emp37[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect37(Emp37[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map37(Emp37[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested37(Emp37[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run37() returns int {
    Emp37[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept37[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map37(emps);
    int mapped = m is error ? 0 : m.length();
    return join37(emps, depts).length() + outerJoin37(emps, depts).length() + group37(emps).length()
        + collect37(emps) + nested37(emps).length() + mapped;
}

type Emp38 record {|
    int id;
    string dept;
    int salary;
|};

type Dept38 record {|
    string name;
    int floor;
|};

function join38(Emp38[] emps, Dept38[] depts) returns [string, int, int][] {
    return from Emp38 e in emps
        join Dept38 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin38(Emp38[] emps, Dept38[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group38(Emp38[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect38(Emp38[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map38(Emp38[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested38(Emp38[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run38() returns int {
    Emp38[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept38[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map38(emps);
    int mapped = m is error ? 0 : m.length();
    return join38(emps, depts).length() + outerJoin38(emps, depts).length() + group38(emps).length()
        + collect38(emps) + nested38(emps).length() + mapped;
}

type Emp39 record {|
    int id;
    string dept;
    int salary;
|};

type Dept39 record {|
    string name;
    int floor;
|};

function join39(Emp39[] emps, Dept39[] depts) returns [string, int, int][] {
    return from Emp39 e in emps
        join Dept39 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin39(Emp39[] emps, Dept39[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group39(Emp39[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect39(Emp39[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map39(Emp39[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested39(Emp39[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run39() returns int {
    Emp39[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept39[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map39(emps);
    int mapped = m is error ? 0 : m.length();
    return join39(emps, depts).length() + outerJoin39(emps, depts).length() + group39(emps).length()
        + collect39(emps) + nested39(emps).length() + mapped;
}

type Emp40 record {|
    int id;
    string dept;
    int salary;
|};

type Dept40 record {|
    string name;
    int floor;
|};

function join40(Emp40[] emps, Dept40[] depts) returns [string, int, int][] {
    return from Emp40 e in emps
        join Dept40 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin40(Emp40[] emps, Dept40[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group40(Emp40[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect40(Emp40[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map40(Emp40[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested40(Emp40[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run40() returns int {
    Emp40[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept40[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map40(emps);
    int mapped = m is error ? 0 : m.length();
    return join40(emps, depts).length() + outerJoin40(emps, depts).length() + group40(emps).length()
        + collect40(emps) + nested40(emps).length() + mapped;
}

type Emp41 record {|
    int id;
    string dept;
    int salary;
|};

type Dept41 record {|
    string name;
    int floor;
|};

function join41(Emp41[] emps, Dept41[] depts) returns [string, int, int][] {
    return from Emp41 e in emps
        join Dept41 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin41(Emp41[] emps, Dept41[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group41(Emp41[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect41(Emp41[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map41(Emp41[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested41(Emp41[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run41() returns int {
    Emp41[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept41[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map41(emps);
    int mapped = m is error ? 0 : m.length();
    return join41(emps, depts).length() + outerJoin41(emps, depts).length() + group41(emps).length()
        + collect41(emps) + nested41(emps).length() + mapped;
}

type Emp42 record {|
    int id;
    string dept;
    int salary;
|};

type Dept42 record {|
    string name;
    int floor;
|};

function join42(Emp42[] emps, Dept42[] depts) returns [string, int, int][] {
    return from Emp42 e in emps
        join Dept42 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin42(Emp42[] emps, Dept42[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group42(Emp42[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect42(Emp42[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map42(Emp42[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested42(Emp42[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run42() returns int {
    Emp42[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept42[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map42(emps);
    int mapped = m is error ? 0 : m.length();
    return join42(emps, depts).length() + outerJoin42(emps, depts).length() + group42(emps).length()
        + collect42(emps) + nested42(emps).length() + mapped;
}

type Emp43 record {|
    int id;
    string dept;
    int salary;
|};

type Dept43 record {|
    string name;
    int floor;
|};

function join43(Emp43[] emps, Dept43[] depts) returns [string, int, int][] {
    return from Emp43 e in emps
        join Dept43 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin43(Emp43[] emps, Dept43[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group43(Emp43[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect43(Emp43[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map43(Emp43[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested43(Emp43[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run43() returns int {
    Emp43[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept43[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map43(emps);
    int mapped = m is error ? 0 : m.length();
    return join43(emps, depts).length() + outerJoin43(emps, depts).length() + group43(emps).length()
        + collect43(emps) + nested43(emps).length() + mapped;
}

type Emp44 record {|
    int id;
    string dept;
    int salary;
|};

type Dept44 record {|
    string name;
    int floor;
|};

function join44(Emp44[] emps, Dept44[] depts) returns [string, int, int][] {
    return from Emp44 e in emps
        join Dept44 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin44(Emp44[] emps, Dept44[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group44(Emp44[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect44(Emp44[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map44(Emp44[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested44(Emp44[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run44() returns int {
    Emp44[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept44[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map44(emps);
    int mapped = m is error ? 0 : m.length();
    return join44(emps, depts).length() + outerJoin44(emps, depts).length() + group44(emps).length()
        + collect44(emps) + nested44(emps).length() + mapped;
}

type Emp45 record {|
    int id;
    string dept;
    int salary;
|};

type Dept45 record {|
    string name;
    int floor;
|};

function join45(Emp45[] emps, Dept45[] depts) returns [string, int, int][] {
    return from Emp45 e in emps
        join Dept45 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin45(Emp45[] emps, Dept45[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group45(Emp45[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect45(Emp45[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map45(Emp45[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested45(Emp45[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run45() returns int {
    Emp45[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept45[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map45(emps);
    int mapped = m is error ? 0 : m.length();
    return join45(emps, depts).length() + outerJoin45(emps, depts).length() + group45(emps).length()
        + collect45(emps) + nested45(emps).length() + mapped;
}

type Emp46 record {|
    int id;
    string dept;
    int salary;
|};

type Dept46 record {|
    string name;
    int floor;
|};

function join46(Emp46[] emps, Dept46[] depts) returns [string, int, int][] {
    return from Emp46 e in emps
        join Dept46 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin46(Emp46[] emps, Dept46[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group46(Emp46[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect46(Emp46[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map46(Emp46[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested46(Emp46[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run46() returns int {
    Emp46[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept46[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map46(emps);
    int mapped = m is error ? 0 : m.length();
    return join46(emps, depts).length() + outerJoin46(emps, depts).length() + group46(emps).length()
        + collect46(emps) + nested46(emps).length() + mapped;
}

type Emp47 record {|
    int id;
    string dept;
    int salary;
|};

type Dept47 record {|
    string name;
    int floor;
|};

function join47(Emp47[] emps, Dept47[] depts) returns [string, int, int][] {
    return from Emp47 e in emps
        join Dept47 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin47(Emp47[] emps, Dept47[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group47(Emp47[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect47(Emp47[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map47(Emp47[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested47(Emp47[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run47() returns int {
    Emp47[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept47[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map47(emps);
    int mapped = m is error ? 0 : m.length();
    return join47(emps, depts).length() + outerJoin47(emps, depts).length() + group47(emps).length()
        + collect47(emps) + nested47(emps).length() + mapped;
}

type Emp48 record {|
    int id;
    string dept;
    int salary;
|};

type Dept48 record {|
    string name;
    int floor;
|};

function join48(Emp48[] emps, Dept48[] depts) returns [string, int, int][] {
    return from Emp48 e in emps
        join Dept48 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin48(Emp48[] emps, Dept48[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group48(Emp48[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect48(Emp48[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map48(Emp48[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested48(Emp48[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run48() returns int {
    Emp48[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept48[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map48(emps);
    int mapped = m is error ? 0 : m.length();
    return join48(emps, depts).length() + outerJoin48(emps, depts).length() + group48(emps).length()
        + collect48(emps) + nested48(emps).length() + mapped;
}

type Emp49 record {|
    int id;
    string dept;
    int salary;
|};

type Dept49 record {|
    string name;
    int floor;
|};

function join49(Emp49[] emps, Dept49[] depts) returns [string, int, int][] {
    return from Emp49 e in emps
        join Dept49 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin49(Emp49[] emps, Dept49[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group49(Emp49[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect49(Emp49[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map49(Emp49[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested49(Emp49[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run49() returns int {
    Emp49[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept49[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map49(emps);
    int mapped = m is error ? 0 : m.length();
    return join49(emps, depts).length() + outerJoin49(emps, depts).length() + group49(emps).length()
        + collect49(emps) + nested49(emps).length() + mapped;
}

type Emp50 record {|
    int id;
    string dept;
    int salary;
|};

type Dept50 record {|
    string name;
    int floor;
|};

function join50(Emp50[] emps, Dept50[] depts) returns [string, int, int][] {
    return from Emp50 e in emps
        join Dept50 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin50(Emp50[] emps, Dept50[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group50(Emp50[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect50(Emp50[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map50(Emp50[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested50(Emp50[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run50() returns int {
    Emp50[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept50[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map50(emps);
    int mapped = m is error ? 0 : m.length();
    return join50(emps, depts).length() + outerJoin50(emps, depts).length() + group50(emps).length()
        + collect50(emps) + nested50(emps).length() + mapped;
}

type Emp51 record {|
    int id;
    string dept;
    int salary;
|};

type Dept51 record {|
    string name;
    int floor;
|};

function join51(Emp51[] emps, Dept51[] depts) returns [string, int, int][] {
    return from Emp51 e in emps
        join Dept51 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin51(Emp51[] emps, Dept51[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group51(Emp51[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect51(Emp51[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map51(Emp51[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested51(Emp51[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run51() returns int {
    Emp51[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept51[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map51(emps);
    int mapped = m is error ? 0 : m.length();
    return join51(emps, depts).length() + outerJoin51(emps, depts).length() + group51(emps).length()
        + collect51(emps) + nested51(emps).length() + mapped;
}

type Emp52 record {|
    int id;
    string dept;
    int salary;
|};

type Dept52 record {|
    string name;
    int floor;
|};

function join52(Emp52[] emps, Dept52[] depts) returns [string, int, int][] {
    return from Emp52 e in emps
        join Dept52 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin52(Emp52[] emps, Dept52[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group52(Emp52[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect52(Emp52[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map52(Emp52[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested52(Emp52[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run52() returns int {
    Emp52[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept52[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map52(emps);
    int mapped = m is error ? 0 : m.length();
    return join52(emps, depts).length() + outerJoin52(emps, depts).length() + group52(emps).length()
        + collect52(emps) + nested52(emps).length() + mapped;
}

type Emp53 record {|
    int id;
    string dept;
    int salary;
|};

type Dept53 record {|
    string name;
    int floor;
|};

function join53(Emp53[] emps, Dept53[] depts) returns [string, int, int][] {
    return from Emp53 e in emps
        join Dept53 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin53(Emp53[] emps, Dept53[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group53(Emp53[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect53(Emp53[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map53(Emp53[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested53(Emp53[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run53() returns int {
    Emp53[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept53[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map53(emps);
    int mapped = m is error ? 0 : m.length();
    return join53(emps, depts).length() + outerJoin53(emps, depts).length() + group53(emps).length()
        + collect53(emps) + nested53(emps).length() + mapped;
}

type Emp54 record {|
    int id;
    string dept;
    int salary;
|};

type Dept54 record {|
    string name;
    int floor;
|};

function join54(Emp54[] emps, Dept54[] depts) returns [string, int, int][] {
    return from Emp54 e in emps
        join Dept54 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin54(Emp54[] emps, Dept54[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group54(Emp54[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect54(Emp54[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map54(Emp54[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested54(Emp54[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run54() returns int {
    Emp54[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept54[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map54(emps);
    int mapped = m is error ? 0 : m.length();
    return join54(emps, depts).length() + outerJoin54(emps, depts).length() + group54(emps).length()
        + collect54(emps) + nested54(emps).length() + mapped;
}

type Emp55 record {|
    int id;
    string dept;
    int salary;
|};

type Dept55 record {|
    string name;
    int floor;
|};

function join55(Emp55[] emps, Dept55[] depts) returns [string, int, int][] {
    return from Emp55 e in emps
        join Dept55 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin55(Emp55[] emps, Dept55[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group55(Emp55[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect55(Emp55[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map55(Emp55[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested55(Emp55[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run55() returns int {
    Emp55[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept55[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map55(emps);
    int mapped = m is error ? 0 : m.length();
    return join55(emps, depts).length() + outerJoin55(emps, depts).length() + group55(emps).length()
        + collect55(emps) + nested55(emps).length() + mapped;
}

type Emp56 record {|
    int id;
    string dept;
    int salary;
|};

type Dept56 record {|
    string name;
    int floor;
|};

function join56(Emp56[] emps, Dept56[] depts) returns [string, int, int][] {
    return from Emp56 e in emps
        join Dept56 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin56(Emp56[] emps, Dept56[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group56(Emp56[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect56(Emp56[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map56(Emp56[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested56(Emp56[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run56() returns int {
    Emp56[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept56[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map56(emps);
    int mapped = m is error ? 0 : m.length();
    return join56(emps, depts).length() + outerJoin56(emps, depts).length() + group56(emps).length()
        + collect56(emps) + nested56(emps).length() + mapped;
}

type Emp57 record {|
    int id;
    string dept;
    int salary;
|};

type Dept57 record {|
    string name;
    int floor;
|};

function join57(Emp57[] emps, Dept57[] depts) returns [string, int, int][] {
    return from Emp57 e in emps
        join Dept57 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin57(Emp57[] emps, Dept57[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group57(Emp57[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect57(Emp57[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map57(Emp57[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested57(Emp57[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run57() returns int {
    Emp57[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept57[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map57(emps);
    int mapped = m is error ? 0 : m.length();
    return join57(emps, depts).length() + outerJoin57(emps, depts).length() + group57(emps).length()
        + collect57(emps) + nested57(emps).length() + mapped;
}

type Emp58 record {|
    int id;
    string dept;
    int salary;
|};

type Dept58 record {|
    string name;
    int floor;
|};

function join58(Emp58[] emps, Dept58[] depts) returns [string, int, int][] {
    return from Emp58 e in emps
        join Dept58 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin58(Emp58[] emps, Dept58[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group58(Emp58[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect58(Emp58[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map58(Emp58[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested58(Emp58[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run58() returns int {
    Emp58[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept58[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map58(emps);
    int mapped = m is error ? 0 : m.length();
    return join58(emps, depts).length() + outerJoin58(emps, depts).length() + group58(emps).length()
        + collect58(emps) + nested58(emps).length() + mapped;
}

type Emp59 record {|
    int id;
    string dept;
    int salary;
|};

type Dept59 record {|
    string name;
    int floor;
|};

function join59(Emp59[] emps, Dept59[] depts) returns [string, int, int][] {
    return from Emp59 e in emps
        join Dept59 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin59(Emp59[] emps, Dept59[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group59(Emp59[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect59(Emp59[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map59(Emp59[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested59(Emp59[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run59() returns int {
    Emp59[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept59[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map59(emps);
    int mapped = m is error ? 0 : m.length();
    return join59(emps, depts).length() + outerJoin59(emps, depts).length() + group59(emps).length()
        + collect59(emps) + nested59(emps).length() + mapped;
}

type Emp60 record {|
    int id;
    string dept;
    int salary;
|};

type Dept60 record {|
    string name;
    int floor;
|};

function join60(Emp60[] emps, Dept60[] depts) returns [string, int, int][] {
    return from Emp60 e in emps
        join Dept60 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin60(Emp60[] emps, Dept60[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group60(Emp60[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect60(Emp60[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map60(Emp60[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested60(Emp60[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run60() returns int {
    Emp60[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept60[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map60(emps);
    int mapped = m is error ? 0 : m.length();
    return join60(emps, depts).length() + outerJoin60(emps, depts).length() + group60(emps).length()
        + collect60(emps) + nested60(emps).length() + mapped;
}

type Emp61 record {|
    int id;
    string dept;
    int salary;
|};

type Dept61 record {|
    string name;
    int floor;
|};

function join61(Emp61[] emps, Dept61[] depts) returns [string, int, int][] {
    return from Emp61 e in emps
        join Dept61 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin61(Emp61[] emps, Dept61[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group61(Emp61[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect61(Emp61[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map61(Emp61[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested61(Emp61[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run61() returns int {
    Emp61[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept61[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map61(emps);
    int mapped = m is error ? 0 : m.length();
    return join61(emps, depts).length() + outerJoin61(emps, depts).length() + group61(emps).length()
        + collect61(emps) + nested61(emps).length() + mapped;
}

type Emp62 record {|
    int id;
    string dept;
    int salary;
|};

type Dept62 record {|
    string name;
    int floor;
|};

function join62(Emp62[] emps, Dept62[] depts) returns [string, int, int][] {
    return from Emp62 e in emps
        join Dept62 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin62(Emp62[] emps, Dept62[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group62(Emp62[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect62(Emp62[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map62(Emp62[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested62(Emp62[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run62() returns int {
    Emp62[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept62[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map62(emps);
    int mapped = m is error ? 0 : m.length();
    return join62(emps, depts).length() + outerJoin62(emps, depts).length() + group62(emps).length()
        + collect62(emps) + nested62(emps).length() + mapped;
}

type Emp63 record {|
    int id;
    string dept;
    int salary;
|};

type Dept63 record {|
    string name;
    int floor;
|};

function join63(Emp63[] emps, Dept63[] depts) returns [string, int, int][] {
    return from Emp63 e in emps
        join Dept63 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin63(Emp63[] emps, Dept63[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group63(Emp63[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect63(Emp63[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map63(Emp63[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested63(Emp63[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run63() returns int {
    Emp63[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept63[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map63(emps);
    int mapped = m is error ? 0 : m.length();
    return join63(emps, depts).length() + outerJoin63(emps, depts).length() + group63(emps).length()
        + collect63(emps) + nested63(emps).length() + mapped;
}

type Emp64 record {|
    int id;
    string dept;
    int salary;
|};

type Dept64 record {|
    string name;
    int floor;
|};

function join64(Emp64[] emps, Dept64[] depts) returns [string, int, int][] {
    return from Emp64 e in emps
        join Dept64 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin64(Emp64[] emps, Dept64[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group64(Emp64[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect64(Emp64[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map64(Emp64[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested64(Emp64[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run64() returns int {
    Emp64[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept64[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map64(emps);
    int mapped = m is error ? 0 : m.length();
    return join64(emps, depts).length() + outerJoin64(emps, depts).length() + group64(emps).length()
        + collect64(emps) + nested64(emps).length() + mapped;
}

type Emp65 record {|
    int id;
    string dept;
    int salary;
|};

type Dept65 record {|
    string name;
    int floor;
|};

function join65(Emp65[] emps, Dept65[] depts) returns [string, int, int][] {
    return from Emp65 e in emps
        join Dept65 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin65(Emp65[] emps, Dept65[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group65(Emp65[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect65(Emp65[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map65(Emp65[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested65(Emp65[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run65() returns int {
    Emp65[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept65[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map65(emps);
    int mapped = m is error ? 0 : m.length();
    return join65(emps, depts).length() + outerJoin65(emps, depts).length() + group65(emps).length()
        + collect65(emps) + nested65(emps).length() + mapped;
}

type Emp66 record {|
    int id;
    string dept;
    int salary;
|};

type Dept66 record {|
    string name;
    int floor;
|};

function join66(Emp66[] emps, Dept66[] depts) returns [string, int, int][] {
    return from Emp66 e in emps
        join Dept66 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin66(Emp66[] emps, Dept66[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group66(Emp66[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect66(Emp66[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map66(Emp66[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested66(Emp66[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run66() returns int {
    Emp66[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept66[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map66(emps);
    int mapped = m is error ? 0 : m.length();
    return join66(emps, depts).length() + outerJoin66(emps, depts).length() + group66(emps).length()
        + collect66(emps) + nested66(emps).length() + mapped;
}

type Emp67 record {|
    int id;
    string dept;
    int salary;
|};

type Dept67 record {|
    string name;
    int floor;
|};

function join67(Emp67[] emps, Dept67[] depts) returns [string, int, int][] {
    return from Emp67 e in emps
        join Dept67 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin67(Emp67[] emps, Dept67[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group67(Emp67[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect67(Emp67[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map67(Emp67[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested67(Emp67[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run67() returns int {
    Emp67[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept67[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map67(emps);
    int mapped = m is error ? 0 : m.length();
    return join67(emps, depts).length() + outerJoin67(emps, depts).length() + group67(emps).length()
        + collect67(emps) + nested67(emps).length() + mapped;
}

type Emp68 record {|
    int id;
    string dept;
    int salary;
|};

type Dept68 record {|
    string name;
    int floor;
|};

function join68(Emp68[] emps, Dept68[] depts) returns [string, int, int][] {
    return from Emp68 e in emps
        join Dept68 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin68(Emp68[] emps, Dept68[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group68(Emp68[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect68(Emp68[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map68(Emp68[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested68(Emp68[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run68() returns int {
    Emp68[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept68[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map68(emps);
    int mapped = m is error ? 0 : m.length();
    return join68(emps, depts).length() + outerJoin68(emps, depts).length() + group68(emps).length()
        + collect68(emps) + nested68(emps).length() + mapped;
}

type Emp69 record {|
    int id;
    string dept;
    int salary;
|};

type Dept69 record {|
    string name;
    int floor;
|};

function join69(Emp69[] emps, Dept69[] depts) returns [string, int, int][] {
    return from Emp69 e in emps
        join Dept69 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin69(Emp69[] emps, Dept69[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group69(Emp69[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect69(Emp69[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map69(Emp69[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested69(Emp69[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run69() returns int {
    Emp69[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept69[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map69(emps);
    int mapped = m is error ? 0 : m.length();
    return join69(emps, depts).length() + outerJoin69(emps, depts).length() + group69(emps).length()
        + collect69(emps) + nested69(emps).length() + mapped;
}

type Emp70 record {|
    int id;
    string dept;
    int salary;
|};

type Dept70 record {|
    string name;
    int floor;
|};

function join70(Emp70[] emps, Dept70[] depts) returns [string, int, int][] {
    return from Emp70 e in emps
        join Dept70 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin70(Emp70[] emps, Dept70[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group70(Emp70[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect70(Emp70[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map70(Emp70[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested70(Emp70[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run70() returns int {
    Emp70[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept70[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map70(emps);
    int mapped = m is error ? 0 : m.length();
    return join70(emps, depts).length() + outerJoin70(emps, depts).length() + group70(emps).length()
        + collect70(emps) + nested70(emps).length() + mapped;
}

type Emp71 record {|
    int id;
    string dept;
    int salary;
|};

type Dept71 record {|
    string name;
    int floor;
|};

function join71(Emp71[] emps, Dept71[] depts) returns [string, int, int][] {
    return from Emp71 e in emps
        join Dept71 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin71(Emp71[] emps, Dept71[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group71(Emp71[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect71(Emp71[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map71(Emp71[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested71(Emp71[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run71() returns int {
    Emp71[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept71[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map71(emps);
    int mapped = m is error ? 0 : m.length();
    return join71(emps, depts).length() + outerJoin71(emps, depts).length() + group71(emps).length()
        + collect71(emps) + nested71(emps).length() + mapped;
}

type Emp72 record {|
    int id;
    string dept;
    int salary;
|};

type Dept72 record {|
    string name;
    int floor;
|};

function join72(Emp72[] emps, Dept72[] depts) returns [string, int, int][] {
    return from Emp72 e in emps
        join Dept72 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin72(Emp72[] emps, Dept72[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group72(Emp72[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect72(Emp72[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map72(Emp72[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested72(Emp72[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run72() returns int {
    Emp72[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept72[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map72(emps);
    int mapped = m is error ? 0 : m.length();
    return join72(emps, depts).length() + outerJoin72(emps, depts).length() + group72(emps).length()
        + collect72(emps) + nested72(emps).length() + mapped;
}

type Emp73 record {|
    int id;
    string dept;
    int salary;
|};

type Dept73 record {|
    string name;
    int floor;
|};

function join73(Emp73[] emps, Dept73[] depts) returns [string, int, int][] {
    return from Emp73 e in emps
        join Dept73 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin73(Emp73[] emps, Dept73[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group73(Emp73[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect73(Emp73[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map73(Emp73[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested73(Emp73[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run73() returns int {
    Emp73[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept73[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map73(emps);
    int mapped = m is error ? 0 : m.length();
    return join73(emps, depts).length() + outerJoin73(emps, depts).length() + group73(emps).length()
        + collect73(emps) + nested73(emps).length() + mapped;
}

type Emp74 record {|
    int id;
    string dept;
    int salary;
|};

type Dept74 record {|
    string name;
    int floor;
|};

function join74(Emp74[] emps, Dept74[] depts) returns [string, int, int][] {
    return from Emp74 e in emps
        join Dept74 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin74(Emp74[] emps, Dept74[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group74(Emp74[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect74(Emp74[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map74(Emp74[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested74(Emp74[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run74() returns int {
    Emp74[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept74[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map74(emps);
    int mapped = m is error ? 0 : m.length();
    return join74(emps, depts).length() + outerJoin74(emps, depts).length() + group74(emps).length()
        + collect74(emps) + nested74(emps).length() + mapped;
}

type Emp75 record {|
    int id;
    string dept;
    int salary;
|};

type Dept75 record {|
    string name;
    int floor;
|};

function join75(Emp75[] emps, Dept75[] depts) returns [string, int, int][] {
    return from Emp75 e in emps
        join Dept75 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin75(Emp75[] emps, Dept75[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group75(Emp75[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect75(Emp75[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map75(Emp75[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested75(Emp75[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run75() returns int {
    Emp75[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept75[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map75(emps);
    int mapped = m is error ? 0 : m.length();
    return join75(emps, depts).length() + outerJoin75(emps, depts).length() + group75(emps).length()
        + collect75(emps) + nested75(emps).length() + mapped;
}

type Emp76 record {|
    int id;
    string dept;
    int salary;
|};

type Dept76 record {|
    string name;
    int floor;
|};

function join76(Emp76[] emps, Dept76[] depts) returns [string, int, int][] {
    return from Emp76 e in emps
        join Dept76 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin76(Emp76[] emps, Dept76[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group76(Emp76[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect76(Emp76[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map76(Emp76[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested76(Emp76[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run76() returns int {
    Emp76[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept76[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map76(emps);
    int mapped = m is error ? 0 : m.length();
    return join76(emps, depts).length() + outerJoin76(emps, depts).length() + group76(emps).length()
        + collect76(emps) + nested76(emps).length() + mapped;
}

type Emp77 record {|
    int id;
    string dept;
    int salary;
|};

type Dept77 record {|
    string name;
    int floor;
|};

function join77(Emp77[] emps, Dept77[] depts) returns [string, int, int][] {
    return from Emp77 e in emps
        join Dept77 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin77(Emp77[] emps, Dept77[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group77(Emp77[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect77(Emp77[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map77(Emp77[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested77(Emp77[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run77() returns int {
    Emp77[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept77[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map77(emps);
    int mapped = m is error ? 0 : m.length();
    return join77(emps, depts).length() + outerJoin77(emps, depts).length() + group77(emps).length()
        + collect77(emps) + nested77(emps).length() + mapped;
}

type Emp78 record {|
    int id;
    string dept;
    int salary;
|};

type Dept78 record {|
    string name;
    int floor;
|};

function join78(Emp78[] emps, Dept78[] depts) returns [string, int, int][] {
    return from Emp78 e in emps
        join Dept78 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin78(Emp78[] emps, Dept78[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group78(Emp78[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect78(Emp78[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map78(Emp78[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested78(Emp78[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run78() returns int {
    Emp78[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept78[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map78(emps);
    int mapped = m is error ? 0 : m.length();
    return join78(emps, depts).length() + outerJoin78(emps, depts).length() + group78(emps).length()
        + collect78(emps) + nested78(emps).length() + mapped;
}

type Emp79 record {|
    int id;
    string dept;
    int salary;
|};

type Dept79 record {|
    string name;
    int floor;
|};

function join79(Emp79[] emps, Dept79[] depts) returns [string, int, int][] {
    return from Emp79 e in emps
        join Dept79 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin79(Emp79[] emps, Dept79[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group79(Emp79[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect79(Emp79[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map79(Emp79[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested79(Emp79[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run79() returns int {
    Emp79[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept79[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map79(emps);
    int mapped = m is error ? 0 : m.length();
    return join79(emps, depts).length() + outerJoin79(emps, depts).length() + group79(emps).length()
        + collect79(emps) + nested79(emps).length() + mapped;
}

type Emp80 record {|
    int id;
    string dept;
    int salary;
|};

type Dept80 record {|
    string name;
    int floor;
|};

function join80(Emp80[] emps, Dept80[] depts) returns [string, int, int][] {
    return from Emp80 e in emps
        join Dept80 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin80(Emp80[] emps, Dept80[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group80(Emp80[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect80(Emp80[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map80(Emp80[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested80(Emp80[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run80() returns int {
    Emp80[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept80[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map80(emps);
    int mapped = m is error ? 0 : m.length();
    return join80(emps, depts).length() + outerJoin80(emps, depts).length() + group80(emps).length()
        + collect80(emps) + nested80(emps).length() + mapped;
}

type Emp81 record {|
    int id;
    string dept;
    int salary;
|};

type Dept81 record {|
    string name;
    int floor;
|};

function join81(Emp81[] emps, Dept81[] depts) returns [string, int, int][] {
    return from Emp81 e in emps
        join Dept81 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin81(Emp81[] emps, Dept81[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group81(Emp81[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect81(Emp81[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map81(Emp81[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested81(Emp81[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run81() returns int {
    Emp81[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept81[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map81(emps);
    int mapped = m is error ? 0 : m.length();
    return join81(emps, depts).length() + outerJoin81(emps, depts).length() + group81(emps).length()
        + collect81(emps) + nested81(emps).length() + mapped;
}

type Emp82 record {|
    int id;
    string dept;
    int salary;
|};

type Dept82 record {|
    string name;
    int floor;
|};

function join82(Emp82[] emps, Dept82[] depts) returns [string, int, int][] {
    return from Emp82 e in emps
        join Dept82 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin82(Emp82[] emps, Dept82[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group82(Emp82[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect82(Emp82[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map82(Emp82[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested82(Emp82[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run82() returns int {
    Emp82[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept82[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map82(emps);
    int mapped = m is error ? 0 : m.length();
    return join82(emps, depts).length() + outerJoin82(emps, depts).length() + group82(emps).length()
        + collect82(emps) + nested82(emps).length() + mapped;
}

type Emp83 record {|
    int id;
    string dept;
    int salary;
|};

type Dept83 record {|
    string name;
    int floor;
|};

function join83(Emp83[] emps, Dept83[] depts) returns [string, int, int][] {
    return from Emp83 e in emps
        join Dept83 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin83(Emp83[] emps, Dept83[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group83(Emp83[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect83(Emp83[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map83(Emp83[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested83(Emp83[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run83() returns int {
    Emp83[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept83[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map83(emps);
    int mapped = m is error ? 0 : m.length();
    return join83(emps, depts).length() + outerJoin83(emps, depts).length() + group83(emps).length()
        + collect83(emps) + nested83(emps).length() + mapped;
}

type Emp84 record {|
    int id;
    string dept;
    int salary;
|};

type Dept84 record {|
    string name;
    int floor;
|};

function join84(Emp84[] emps, Dept84[] depts) returns [string, int, int][] {
    return from Emp84 e in emps
        join Dept84 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin84(Emp84[] emps, Dept84[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group84(Emp84[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect84(Emp84[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map84(Emp84[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested84(Emp84[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run84() returns int {
    Emp84[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept84[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map84(emps);
    int mapped = m is error ? 0 : m.length();
    return join84(emps, depts).length() + outerJoin84(emps, depts).length() + group84(emps).length()
        + collect84(emps) + nested84(emps).length() + mapped;
}

type Emp85 record {|
    int id;
    string dept;
    int salary;
|};

type Dept85 record {|
    string name;
    int floor;
|};

function join85(Emp85[] emps, Dept85[] depts) returns [string, int, int][] {
    return from Emp85 e in emps
        join Dept85 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin85(Emp85[] emps, Dept85[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group85(Emp85[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect85(Emp85[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map85(Emp85[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested85(Emp85[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run85() returns int {
    Emp85[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept85[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map85(emps);
    int mapped = m is error ? 0 : m.length();
    return join85(emps, depts).length() + outerJoin85(emps, depts).length() + group85(emps).length()
        + collect85(emps) + nested85(emps).length() + mapped;
}

type Emp86 record {|
    int id;
    string dept;
    int salary;
|};

type Dept86 record {|
    string name;
    int floor;
|};

function join86(Emp86[] emps, Dept86[] depts) returns [string, int, int][] {
    return from Emp86 e in emps
        join Dept86 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin86(Emp86[] emps, Dept86[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group86(Emp86[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect86(Emp86[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map86(Emp86[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested86(Emp86[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run86() returns int {
    Emp86[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept86[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map86(emps);
    int mapped = m is error ? 0 : m.length();
    return join86(emps, depts).length() + outerJoin86(emps, depts).length() + group86(emps).length()
        + collect86(emps) + nested86(emps).length() + mapped;
}

type Emp87 record {|
    int id;
    string dept;
    int salary;
|};

type Dept87 record {|
    string name;
    int floor;
|};

function join87(Emp87[] emps, Dept87[] depts) returns [string, int, int][] {
    return from Emp87 e in emps
        join Dept87 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin87(Emp87[] emps, Dept87[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group87(Emp87[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect87(Emp87[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map87(Emp87[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested87(Emp87[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run87() returns int {
    Emp87[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept87[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map87(emps);
    int mapped = m is error ? 0 : m.length();
    return join87(emps, depts).length() + outerJoin87(emps, depts).length() + group87(emps).length()
        + collect87(emps) + nested87(emps).length() + mapped;
}

type Emp88 record {|
    int id;
    string dept;
    int salary;
|};

type Dept88 record {|
    string name;
    int floor;
|};

function join88(Emp88[] emps, Dept88[] depts) returns [string, int, int][] {
    return from Emp88 e in emps
        join Dept88 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin88(Emp88[] emps, Dept88[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group88(Emp88[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect88(Emp88[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map88(Emp88[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested88(Emp88[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run88() returns int {
    Emp88[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept88[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map88(emps);
    int mapped = m is error ? 0 : m.length();
    return join88(emps, depts).length() + outerJoin88(emps, depts).length() + group88(emps).length()
        + collect88(emps) + nested88(emps).length() + mapped;
}

type Emp89 record {|
    int id;
    string dept;
    int salary;
|};

type Dept89 record {|
    string name;
    int floor;
|};

function join89(Emp89[] emps, Dept89[] depts) returns [string, int, int][] {
    return from Emp89 e in emps
        join Dept89 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin89(Emp89[] emps, Dept89[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group89(Emp89[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect89(Emp89[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map89(Emp89[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested89(Emp89[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run89() returns int {
    Emp89[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept89[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map89(emps);
    int mapped = m is error ? 0 : m.length();
    return join89(emps, depts).length() + outerJoin89(emps, depts).length() + group89(emps).length()
        + collect89(emps) + nested89(emps).length() + mapped;
}

type Emp90 record {|
    int id;
    string dept;
    int salary;
|};

type Dept90 record {|
    string name;
    int floor;
|};

function join90(Emp90[] emps, Dept90[] depts) returns [string, int, int][] {
    return from Emp90 e in emps
        join Dept90 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin90(Emp90[] emps, Dept90[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group90(Emp90[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect90(Emp90[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map90(Emp90[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested90(Emp90[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run90() returns int {
    Emp90[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept90[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map90(emps);
    int mapped = m is error ? 0 : m.length();
    return join90(emps, depts).length() + outerJoin90(emps, depts).length() + group90(emps).length()
        + collect90(emps) + nested90(emps).length() + mapped;
}

type Emp91 record {|
    int id;
    string dept;
    int salary;
|};

type Dept91 record {|
    string name;
    int floor;
|};

function join91(Emp91[] emps, Dept91[] depts) returns [string, int, int][] {
    return from Emp91 e in emps
        join Dept91 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin91(Emp91[] emps, Dept91[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group91(Emp91[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect91(Emp91[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map91(Emp91[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested91(Emp91[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run91() returns int {
    Emp91[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept91[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map91(emps);
    int mapped = m is error ? 0 : m.length();
    return join91(emps, depts).length() + outerJoin91(emps, depts).length() + group91(emps).length()
        + collect91(emps) + nested91(emps).length() + mapped;
}

type Emp92 record {|
    int id;
    string dept;
    int salary;
|};

type Dept92 record {|
    string name;
    int floor;
|};

function join92(Emp92[] emps, Dept92[] depts) returns [string, int, int][] {
    return from Emp92 e in emps
        join Dept92 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin92(Emp92[] emps, Dept92[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group92(Emp92[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect92(Emp92[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map92(Emp92[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested92(Emp92[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run92() returns int {
    Emp92[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept92[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map92(emps);
    int mapped = m is error ? 0 : m.length();
    return join92(emps, depts).length() + outerJoin92(emps, depts).length() + group92(emps).length()
        + collect92(emps) + nested92(emps).length() + mapped;
}

type Emp93 record {|
    int id;
    string dept;
    int salary;
|};

type Dept93 record {|
    string name;
    int floor;
|};

function join93(Emp93[] emps, Dept93[] depts) returns [string, int, int][] {
    return from Emp93 e in emps
        join Dept93 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin93(Emp93[] emps, Dept93[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group93(Emp93[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect93(Emp93[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map93(Emp93[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested93(Emp93[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run93() returns int {
    Emp93[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept93[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map93(emps);
    int mapped = m is error ? 0 : m.length();
    return join93(emps, depts).length() + outerJoin93(emps, depts).length() + group93(emps).length()
        + collect93(emps) + nested93(emps).length() + mapped;
}

type Emp94 record {|
    int id;
    string dept;
    int salary;
|};

type Dept94 record {|
    string name;
    int floor;
|};

function join94(Emp94[] emps, Dept94[] depts) returns [string, int, int][] {
    return from Emp94 e in emps
        join Dept94 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin94(Emp94[] emps, Dept94[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group94(Emp94[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect94(Emp94[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map94(Emp94[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested94(Emp94[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run94() returns int {
    Emp94[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept94[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map94(emps);
    int mapped = m is error ? 0 : m.length();
    return join94(emps, depts).length() + outerJoin94(emps, depts).length() + group94(emps).length()
        + collect94(emps) + nested94(emps).length() + mapped;
}

type Emp95 record {|
    int id;
    string dept;
    int salary;
|};

type Dept95 record {|
    string name;
    int floor;
|};

function join95(Emp95[] emps, Dept95[] depts) returns [string, int, int][] {
    return from Emp95 e in emps
        join Dept95 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin95(Emp95[] emps, Dept95[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group95(Emp95[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect95(Emp95[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map95(Emp95[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested95(Emp95[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run95() returns int {
    Emp95[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept95[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map95(emps);
    int mapped = m is error ? 0 : m.length();
    return join95(emps, depts).length() + outerJoin95(emps, depts).length() + group95(emps).length()
        + collect95(emps) + nested95(emps).length() + mapped;
}

type Emp96 record {|
    int id;
    string dept;
    int salary;
|};

type Dept96 record {|
    string name;
    int floor;
|};

function join96(Emp96[] emps, Dept96[] depts) returns [string, int, int][] {
    return from Emp96 e in emps
        join Dept96 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin96(Emp96[] emps, Dept96[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group96(Emp96[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect96(Emp96[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map96(Emp96[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested96(Emp96[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run96() returns int {
    Emp96[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept96[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map96(emps);
    int mapped = m is error ? 0 : m.length();
    return join96(emps, depts).length() + outerJoin96(emps, depts).length() + group96(emps).length()
        + collect96(emps) + nested96(emps).length() + mapped;
}

type Emp97 record {|
    int id;
    string dept;
    int salary;
|};

type Dept97 record {|
    string name;
    int floor;
|};

function join97(Emp97[] emps, Dept97[] depts) returns [string, int, int][] {
    return from Emp97 e in emps
        join Dept97 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin97(Emp97[] emps, Dept97[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group97(Emp97[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect97(Emp97[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map97(Emp97[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested97(Emp97[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run97() returns int {
    Emp97[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept97[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map97(emps);
    int mapped = m is error ? 0 : m.length();
    return join97(emps, depts).length() + outerJoin97(emps, depts).length() + group97(emps).length()
        + collect97(emps) + nested97(emps).length() + mapped;
}

type Emp98 record {|
    int id;
    string dept;
    int salary;
|};

type Dept98 record {|
    string name;
    int floor;
|};

function join98(Emp98[] emps, Dept98[] depts) returns [string, int, int][] {
    return from Emp98 e in emps
        join Dept98 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin98(Emp98[] emps, Dept98[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group98(Emp98[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect98(Emp98[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map98(Emp98[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested98(Emp98[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run98() returns int {
    Emp98[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept98[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map98(emps);
    int mapped = m is error ? 0 : m.length();
    return join98(emps, depts).length() + outerJoin98(emps, depts).length() + group98(emps).length()
        + collect98(emps) + nested98(emps).length() + mapped;
}

type Emp99 record {|
    int id;
    string dept;
    int salary;
|};

type Dept99 record {|
    string name;
    int floor;
|};

function join99(Emp99[] emps, Dept99[] depts) returns [string, int, int][] {
    return from Emp99 e in emps
        join Dept99 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin99(Emp99[] emps, Dept99[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group99(Emp99[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect99(Emp99[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map99(Emp99[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested99(Emp99[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run99() returns int {
    Emp99[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept99[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map99(emps);
    int mapped = m is error ? 0 : m.length();
    return join99(emps, depts).length() + outerJoin99(emps, depts).length() + group99(emps).length()
        + collect99(emps) + nested99(emps).length() + mapped;
}

type Emp100 record {|
    int id;
    string dept;
    int salary;
|};

type Dept100 record {|
    string name;
    int floor;
|};

function join100(Emp100[] emps, Dept100[] depts) returns [string, int, int][] {
    return from Emp100 e in emps
        join Dept100 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin100(Emp100[] emps, Dept100[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group100(Emp100[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect100(Emp100[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map100(Emp100[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested100(Emp100[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run100() returns int {
    Emp100[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept100[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map100(emps);
    int mapped = m is error ? 0 : m.length();
    return join100(emps, depts).length() + outerJoin100(emps, depts).length() + group100(emps).length()
        + collect100(emps) + nested100(emps).length() + mapped;
}

type Emp101 record {|
    int id;
    string dept;
    int salary;
|};

type Dept101 record {|
    string name;
    int floor;
|};

function join101(Emp101[] emps, Dept101[] depts) returns [string, int, int][] {
    return from Emp101 e in emps
        join Dept101 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin101(Emp101[] emps, Dept101[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group101(Emp101[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect101(Emp101[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map101(Emp101[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested101(Emp101[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run101() returns int {
    Emp101[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept101[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map101(emps);
    int mapped = m is error ? 0 : m.length();
    return join101(emps, depts).length() + outerJoin101(emps, depts).length() + group101(emps).length()
        + collect101(emps) + nested101(emps).length() + mapped;
}

type Emp102 record {|
    int id;
    string dept;
    int salary;
|};

type Dept102 record {|
    string name;
    int floor;
|};

function join102(Emp102[] emps, Dept102[] depts) returns [string, int, int][] {
    return from Emp102 e in emps
        join Dept102 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin102(Emp102[] emps, Dept102[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group102(Emp102[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect102(Emp102[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map102(Emp102[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested102(Emp102[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run102() returns int {
    Emp102[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept102[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map102(emps);
    int mapped = m is error ? 0 : m.length();
    return join102(emps, depts).length() + outerJoin102(emps, depts).length() + group102(emps).length()
        + collect102(emps) + nested102(emps).length() + mapped;
}

type Emp103 record {|
    int id;
    string dept;
    int salary;
|};

type Dept103 record {|
    string name;
    int floor;
|};

function join103(Emp103[] emps, Dept103[] depts) returns [string, int, int][] {
    return from Emp103 e in emps
        join Dept103 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin103(Emp103[] emps, Dept103[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group103(Emp103[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect103(Emp103[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map103(Emp103[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested103(Emp103[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run103() returns int {
    Emp103[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept103[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map103(emps);
    int mapped = m is error ? 0 : m.length();
    return join103(emps, depts).length() + outerJoin103(emps, depts).length() + group103(emps).length()
        + collect103(emps) + nested103(emps).length() + mapped;
}

type Emp104 record {|
    int id;
    string dept;
    int salary;
|};

type Dept104 record {|
    string name;
    int floor;
|};

function join104(Emp104[] emps, Dept104[] depts) returns [string, int, int][] {
    return from Emp104 e in emps
        join Dept104 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin104(Emp104[] emps, Dept104[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group104(Emp104[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect104(Emp104[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map104(Emp104[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested104(Emp104[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run104() returns int {
    Emp104[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept104[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map104(emps);
    int mapped = m is error ? 0 : m.length();
    return join104(emps, depts).length() + outerJoin104(emps, depts).length() + group104(emps).length()
        + collect104(emps) + nested104(emps).length() + mapped;
}

type Emp105 record {|
    int id;
    string dept;
    int salary;
|};

type Dept105 record {|
    string name;
    int floor;
|};

function join105(Emp105[] emps, Dept105[] depts) returns [string, int, int][] {
    return from Emp105 e in emps
        join Dept105 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin105(Emp105[] emps, Dept105[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group105(Emp105[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect105(Emp105[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map105(Emp105[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested105(Emp105[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run105() returns int {
    Emp105[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept105[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map105(emps);
    int mapped = m is error ? 0 : m.length();
    return join105(emps, depts).length() + outerJoin105(emps, depts).length() + group105(emps).length()
        + collect105(emps) + nested105(emps).length() + mapped;
}

type Emp106 record {|
    int id;
    string dept;
    int salary;
|};

type Dept106 record {|
    string name;
    int floor;
|};

function join106(Emp106[] emps, Dept106[] depts) returns [string, int, int][] {
    return from Emp106 e in emps
        join Dept106 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin106(Emp106[] emps, Dept106[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group106(Emp106[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect106(Emp106[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map106(Emp106[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested106(Emp106[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run106() returns int {
    Emp106[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept106[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map106(emps);
    int mapped = m is error ? 0 : m.length();
    return join106(emps, depts).length() + outerJoin106(emps, depts).length() + group106(emps).length()
        + collect106(emps) + nested106(emps).length() + mapped;
}

type Emp107 record {|
    int id;
    string dept;
    int salary;
|};

type Dept107 record {|
    string name;
    int floor;
|};

function join107(Emp107[] emps, Dept107[] depts) returns [string, int, int][] {
    return from Emp107 e in emps
        join Dept107 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin107(Emp107[] emps, Dept107[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group107(Emp107[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect107(Emp107[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map107(Emp107[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested107(Emp107[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run107() returns int {
    Emp107[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept107[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map107(emps);
    int mapped = m is error ? 0 : m.length();
    return join107(emps, depts).length() + outerJoin107(emps, depts).length() + group107(emps).length()
        + collect107(emps) + nested107(emps).length() + mapped;
}

type Emp108 record {|
    int id;
    string dept;
    int salary;
|};

type Dept108 record {|
    string name;
    int floor;
|};

function join108(Emp108[] emps, Dept108[] depts) returns [string, int, int][] {
    return from Emp108 e in emps
        join Dept108 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin108(Emp108[] emps, Dept108[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group108(Emp108[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect108(Emp108[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map108(Emp108[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested108(Emp108[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run108() returns int {
    Emp108[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept108[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map108(emps);
    int mapped = m is error ? 0 : m.length();
    return join108(emps, depts).length() + outerJoin108(emps, depts).length() + group108(emps).length()
        + collect108(emps) + nested108(emps).length() + mapped;
}

type Emp109 record {|
    int id;
    string dept;
    int salary;
|};

type Dept109 record {|
    string name;
    int floor;
|};

function join109(Emp109[] emps, Dept109[] depts) returns [string, int, int][] {
    return from Emp109 e in emps
        join Dept109 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin109(Emp109[] emps, Dept109[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group109(Emp109[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect109(Emp109[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map109(Emp109[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested109(Emp109[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run109() returns int {
    Emp109[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept109[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map109(emps);
    int mapped = m is error ? 0 : m.length();
    return join109(emps, depts).length() + outerJoin109(emps, depts).length() + group109(emps).length()
        + collect109(emps) + nested109(emps).length() + mapped;
}

type Emp110 record {|
    int id;
    string dept;
    int salary;
|};

type Dept110 record {|
    string name;
    int floor;
|};

function join110(Emp110[] emps, Dept110[] depts) returns [string, int, int][] {
    return from Emp110 e in emps
        join Dept110 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin110(Emp110[] emps, Dept110[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group110(Emp110[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect110(Emp110[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map110(Emp110[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested110(Emp110[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run110() returns int {
    Emp110[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept110[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map110(emps);
    int mapped = m is error ? 0 : m.length();
    return join110(emps, depts).length() + outerJoin110(emps, depts).length() + group110(emps).length()
        + collect110(emps) + nested110(emps).length() + mapped;
}

type Emp111 record {|
    int id;
    string dept;
    int salary;
|};

type Dept111 record {|
    string name;
    int floor;
|};

function join111(Emp111[] emps, Dept111[] depts) returns [string, int, int][] {
    return from Emp111 e in emps
        join Dept111 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin111(Emp111[] emps, Dept111[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group111(Emp111[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect111(Emp111[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map111(Emp111[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested111(Emp111[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run111() returns int {
    Emp111[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept111[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map111(emps);
    int mapped = m is error ? 0 : m.length();
    return join111(emps, depts).length() + outerJoin111(emps, depts).length() + group111(emps).length()
        + collect111(emps) + nested111(emps).length() + mapped;
}

type Emp112 record {|
    int id;
    string dept;
    int salary;
|};

type Dept112 record {|
    string name;
    int floor;
|};

function join112(Emp112[] emps, Dept112[] depts) returns [string, int, int][] {
    return from Emp112 e in emps
        join Dept112 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin112(Emp112[] emps, Dept112[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group112(Emp112[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect112(Emp112[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map112(Emp112[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested112(Emp112[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run112() returns int {
    Emp112[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept112[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map112(emps);
    int mapped = m is error ? 0 : m.length();
    return join112(emps, depts).length() + outerJoin112(emps, depts).length() + group112(emps).length()
        + collect112(emps) + nested112(emps).length() + mapped;
}

type Emp113 record {|
    int id;
    string dept;
    int salary;
|};

type Dept113 record {|
    string name;
    int floor;
|};

function join113(Emp113[] emps, Dept113[] depts) returns [string, int, int][] {
    return from Emp113 e in emps
        join Dept113 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin113(Emp113[] emps, Dept113[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group113(Emp113[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect113(Emp113[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map113(Emp113[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested113(Emp113[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run113() returns int {
    Emp113[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept113[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map113(emps);
    int mapped = m is error ? 0 : m.length();
    return join113(emps, depts).length() + outerJoin113(emps, depts).length() + group113(emps).length()
        + collect113(emps) + nested113(emps).length() + mapped;
}

type Emp114 record {|
    int id;
    string dept;
    int salary;
|};

type Dept114 record {|
    string name;
    int floor;
|};

function join114(Emp114[] emps, Dept114[] depts) returns [string, int, int][] {
    return from Emp114 e in emps
        join Dept114 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin114(Emp114[] emps, Dept114[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group114(Emp114[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect114(Emp114[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map114(Emp114[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested114(Emp114[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run114() returns int {
    Emp114[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept114[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map114(emps);
    int mapped = m is error ? 0 : m.length();
    return join114(emps, depts).length() + outerJoin114(emps, depts).length() + group114(emps).length()
        + collect114(emps) + nested114(emps).length() + mapped;
}

type Emp115 record {|
    int id;
    string dept;
    int salary;
|};

type Dept115 record {|
    string name;
    int floor;
|};

function join115(Emp115[] emps, Dept115[] depts) returns [string, int, int][] {
    return from Emp115 e in emps
        join Dept115 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin115(Emp115[] emps, Dept115[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group115(Emp115[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect115(Emp115[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map115(Emp115[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested115(Emp115[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run115() returns int {
    Emp115[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept115[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map115(emps);
    int mapped = m is error ? 0 : m.length();
    return join115(emps, depts).length() + outerJoin115(emps, depts).length() + group115(emps).length()
        + collect115(emps) + nested115(emps).length() + mapped;
}

type Emp116 record {|
    int id;
    string dept;
    int salary;
|};

type Dept116 record {|
    string name;
    int floor;
|};

function join116(Emp116[] emps, Dept116[] depts) returns [string, int, int][] {
    return from Emp116 e in emps
        join Dept116 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin116(Emp116[] emps, Dept116[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group116(Emp116[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect116(Emp116[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map116(Emp116[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested116(Emp116[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run116() returns int {
    Emp116[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept116[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map116(emps);
    int mapped = m is error ? 0 : m.length();
    return join116(emps, depts).length() + outerJoin116(emps, depts).length() + group116(emps).length()
        + collect116(emps) + nested116(emps).length() + mapped;
}

type Emp117 record {|
    int id;
    string dept;
    int salary;
|};

type Dept117 record {|
    string name;
    int floor;
|};

function join117(Emp117[] emps, Dept117[] depts) returns [string, int, int][] {
    return from Emp117 e in emps
        join Dept117 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin117(Emp117[] emps, Dept117[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group117(Emp117[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect117(Emp117[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map117(Emp117[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested117(Emp117[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run117() returns int {
    Emp117[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept117[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map117(emps);
    int mapped = m is error ? 0 : m.length();
    return join117(emps, depts).length() + outerJoin117(emps, depts).length() + group117(emps).length()
        + collect117(emps) + nested117(emps).length() + mapped;
}

type Emp118 record {|
    int id;
    string dept;
    int salary;
|};

type Dept118 record {|
    string name;
    int floor;
|};

function join118(Emp118[] emps, Dept118[] depts) returns [string, int, int][] {
    return from Emp118 e in emps
        join Dept118 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin118(Emp118[] emps, Dept118[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group118(Emp118[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect118(Emp118[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map118(Emp118[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested118(Emp118[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run118() returns int {
    Emp118[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept118[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map118(emps);
    int mapped = m is error ? 0 : m.length();
    return join118(emps, depts).length() + outerJoin118(emps, depts).length() + group118(emps).length()
        + collect118(emps) + nested118(emps).length() + mapped;
}

type Emp119 record {|
    int id;
    string dept;
    int salary;
|};

type Dept119 record {|
    string name;
    int floor;
|};

function join119(Emp119[] emps, Dept119[] depts) returns [string, int, int][] {
    return from Emp119 e in emps
        join Dept119 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin119(Emp119[] emps, Dept119[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group119(Emp119[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect119(Emp119[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map119(Emp119[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested119(Emp119[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run119() returns int {
    Emp119[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept119[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map119(emps);
    int mapped = m is error ? 0 : m.length();
    return join119(emps, depts).length() + outerJoin119(emps, depts).length() + group119(emps).length()
        + collect119(emps) + nested119(emps).length() + mapped;
}

type Emp120 record {|
    int id;
    string dept;
    int salary;
|};

type Dept120 record {|
    string name;
    int floor;
|};

function join120(Emp120[] emps, Dept120[] depts) returns [string, int, int][] {
    return from Emp120 e in emps
        join Dept120 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin120(Emp120[] emps, Dept120[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group120(Emp120[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect120(Emp120[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map120(Emp120[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested120(Emp120[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run120() returns int {
    Emp120[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept120[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map120(emps);
    int mapped = m is error ? 0 : m.length();
    return join120(emps, depts).length() + outerJoin120(emps, depts).length() + group120(emps).length()
        + collect120(emps) + nested120(emps).length() + mapped;
}

type Emp121 record {|
    int id;
    string dept;
    int salary;
|};

type Dept121 record {|
    string name;
    int floor;
|};

function join121(Emp121[] emps, Dept121[] depts) returns [string, int, int][] {
    return from Emp121 e in emps
        join Dept121 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin121(Emp121[] emps, Dept121[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group121(Emp121[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect121(Emp121[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map121(Emp121[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested121(Emp121[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run121() returns int {
    Emp121[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept121[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map121(emps);
    int mapped = m is error ? 0 : m.length();
    return join121(emps, depts).length() + outerJoin121(emps, depts).length() + group121(emps).length()
        + collect121(emps) + nested121(emps).length() + mapped;
}

type Emp122 record {|
    int id;
    string dept;
    int salary;
|};

type Dept122 record {|
    string name;
    int floor;
|};

function join122(Emp122[] emps, Dept122[] depts) returns [string, int, int][] {
    return from Emp122 e in emps
        join Dept122 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin122(Emp122[] emps, Dept122[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group122(Emp122[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect122(Emp122[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map122(Emp122[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested122(Emp122[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run122() returns int {
    Emp122[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept122[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map122(emps);
    int mapped = m is error ? 0 : m.length();
    return join122(emps, depts).length() + outerJoin122(emps, depts).length() + group122(emps).length()
        + collect122(emps) + nested122(emps).length() + mapped;
}

type Emp123 record {|
    int id;
    string dept;
    int salary;
|};

type Dept123 record {|
    string name;
    int floor;
|};

function join123(Emp123[] emps, Dept123[] depts) returns [string, int, int][] {
    return from Emp123 e in emps
        join Dept123 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin123(Emp123[] emps, Dept123[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group123(Emp123[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect123(Emp123[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map123(Emp123[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested123(Emp123[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run123() returns int {
    Emp123[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept123[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map123(emps);
    int mapped = m is error ? 0 : m.length();
    return join123(emps, depts).length() + outerJoin123(emps, depts).length() + group123(emps).length()
        + collect123(emps) + nested123(emps).length() + mapped;
}

type Emp124 record {|
    int id;
    string dept;
    int salary;
|};

type Dept124 record {|
    string name;
    int floor;
|};

function join124(Emp124[] emps, Dept124[] depts) returns [string, int, int][] {
    return from Emp124 e in emps
        join Dept124 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin124(Emp124[] emps, Dept124[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group124(Emp124[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect124(Emp124[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map124(Emp124[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested124(Emp124[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run124() returns int {
    Emp124[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept124[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map124(emps);
    int mapped = m is error ? 0 : m.length();
    return join124(emps, depts).length() + outerJoin124(emps, depts).length() + group124(emps).length()
        + collect124(emps) + nested124(emps).length() + mapped;
}

type Emp125 record {|
    int id;
    string dept;
    int salary;
|};

type Dept125 record {|
    string name;
    int floor;
|};

function join125(Emp125[] emps, Dept125[] depts) returns [string, int, int][] {
    return from Emp125 e in emps
        join Dept125 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin125(Emp125[] emps, Dept125[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group125(Emp125[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect125(Emp125[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map125(Emp125[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested125(Emp125[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run125() returns int {
    Emp125[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept125[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map125(emps);
    int mapped = m is error ? 0 : m.length();
    return join125(emps, depts).length() + outerJoin125(emps, depts).length() + group125(emps).length()
        + collect125(emps) + nested125(emps).length() + mapped;
}

type Emp126 record {|
    int id;
    string dept;
    int salary;
|};

type Dept126 record {|
    string name;
    int floor;
|};

function join126(Emp126[] emps, Dept126[] depts) returns [string, int, int][] {
    return from Emp126 e in emps
        join Dept126 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin126(Emp126[] emps, Dept126[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group126(Emp126[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect126(Emp126[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map126(Emp126[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested126(Emp126[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run126() returns int {
    Emp126[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept126[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map126(emps);
    int mapped = m is error ? 0 : m.length();
    return join126(emps, depts).length() + outerJoin126(emps, depts).length() + group126(emps).length()
        + collect126(emps) + nested126(emps).length() + mapped;
}

type Emp127 record {|
    int id;
    string dept;
    int salary;
|};

type Dept127 record {|
    string name;
    int floor;
|};

function join127(Emp127[] emps, Dept127[] depts) returns [string, int, int][] {
    return from Emp127 e in emps
        join Dept127 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin127(Emp127[] emps, Dept127[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group127(Emp127[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect127(Emp127[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map127(Emp127[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested127(Emp127[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run127() returns int {
    Emp127[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept127[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map127(emps);
    int mapped = m is error ? 0 : m.length();
    return join127(emps, depts).length() + outerJoin127(emps, depts).length() + group127(emps).length()
        + collect127(emps) + nested127(emps).length() + mapped;
}

type Emp128 record {|
    int id;
    string dept;
    int salary;
|};

type Dept128 record {|
    string name;
    int floor;
|};

function join128(Emp128[] emps, Dept128[] depts) returns [string, int, int][] {
    return from Emp128 e in emps
        join Dept128 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin128(Emp128[] emps, Dept128[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group128(Emp128[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect128(Emp128[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map128(Emp128[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested128(Emp128[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run128() returns int {
    Emp128[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept128[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map128(emps);
    int mapped = m is error ? 0 : m.length();
    return join128(emps, depts).length() + outerJoin128(emps, depts).length() + group128(emps).length()
        + collect128(emps) + nested128(emps).length() + mapped;
}

type Emp129 record {|
    int id;
    string dept;
    int salary;
|};

type Dept129 record {|
    string name;
    int floor;
|};

function join129(Emp129[] emps, Dept129[] depts) returns [string, int, int][] {
    return from Emp129 e in emps
        join Dept129 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin129(Emp129[] emps, Dept129[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group129(Emp129[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect129(Emp129[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map129(Emp129[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested129(Emp129[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run129() returns int {
    Emp129[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept129[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map129(emps);
    int mapped = m is error ? 0 : m.length();
    return join129(emps, depts).length() + outerJoin129(emps, depts).length() + group129(emps).length()
        + collect129(emps) + nested129(emps).length() + mapped;
}

type Emp130 record {|
    int id;
    string dept;
    int salary;
|};

type Dept130 record {|
    string name;
    int floor;
|};

function join130(Emp130[] emps, Dept130[] depts) returns [string, int, int][] {
    return from Emp130 e in emps
        join Dept130 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin130(Emp130[] emps, Dept130[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group130(Emp130[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect130(Emp130[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map130(Emp130[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested130(Emp130[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run130() returns int {
    Emp130[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept130[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map130(emps);
    int mapped = m is error ? 0 : m.length();
    return join130(emps, depts).length() + outerJoin130(emps, depts).length() + group130(emps).length()
        + collect130(emps) + nested130(emps).length() + mapped;
}

type Emp131 record {|
    int id;
    string dept;
    int salary;
|};

type Dept131 record {|
    string name;
    int floor;
|};

function join131(Emp131[] emps, Dept131[] depts) returns [string, int, int][] {
    return from Emp131 e in emps
        join Dept131 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin131(Emp131[] emps, Dept131[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group131(Emp131[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect131(Emp131[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map131(Emp131[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested131(Emp131[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run131() returns int {
    Emp131[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept131[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map131(emps);
    int mapped = m is error ? 0 : m.length();
    return join131(emps, depts).length() + outerJoin131(emps, depts).length() + group131(emps).length()
        + collect131(emps) + nested131(emps).length() + mapped;
}

type Emp132 record {|
    int id;
    string dept;
    int salary;
|};

type Dept132 record {|
    string name;
    int floor;
|};

function join132(Emp132[] emps, Dept132[] depts) returns [string, int, int][] {
    return from Emp132 e in emps
        join Dept132 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin132(Emp132[] emps, Dept132[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group132(Emp132[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect132(Emp132[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map132(Emp132[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested132(Emp132[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run132() returns int {
    Emp132[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept132[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map132(emps);
    int mapped = m is error ? 0 : m.length();
    return join132(emps, depts).length() + outerJoin132(emps, depts).length() + group132(emps).length()
        + collect132(emps) + nested132(emps).length() + mapped;
}

type Emp133 record {|
    int id;
    string dept;
    int salary;
|};

type Dept133 record {|
    string name;
    int floor;
|};

function join133(Emp133[] emps, Dept133[] depts) returns [string, int, int][] {
    return from Emp133 e in emps
        join Dept133 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin133(Emp133[] emps, Dept133[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group133(Emp133[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect133(Emp133[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map133(Emp133[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested133(Emp133[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run133() returns int {
    Emp133[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept133[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map133(emps);
    int mapped = m is error ? 0 : m.length();
    return join133(emps, depts).length() + outerJoin133(emps, depts).length() + group133(emps).length()
        + collect133(emps) + nested133(emps).length() + mapped;
}

type Emp134 record {|
    int id;
    string dept;
    int salary;
|};

type Dept134 record {|
    string name;
    int floor;
|};

function join134(Emp134[] emps, Dept134[] depts) returns [string, int, int][] {
    return from Emp134 e in emps
        join Dept134 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin134(Emp134[] emps, Dept134[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group134(Emp134[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect134(Emp134[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map134(Emp134[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested134(Emp134[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run134() returns int {
    Emp134[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept134[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map134(emps);
    int mapped = m is error ? 0 : m.length();
    return join134(emps, depts).length() + outerJoin134(emps, depts).length() + group134(emps).length()
        + collect134(emps) + nested134(emps).length() + mapped;
}

type Emp135 record {|
    int id;
    string dept;
    int salary;
|};

type Dept135 record {|
    string name;
    int floor;
|};

function join135(Emp135[] emps, Dept135[] depts) returns [string, int, int][] {
    return from Emp135 e in emps
        join Dept135 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin135(Emp135[] emps, Dept135[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group135(Emp135[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect135(Emp135[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map135(Emp135[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested135(Emp135[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run135() returns int {
    Emp135[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept135[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map135(emps);
    int mapped = m is error ? 0 : m.length();
    return join135(emps, depts).length() + outerJoin135(emps, depts).length() + group135(emps).length()
        + collect135(emps) + nested135(emps).length() + mapped;
}

type Emp136 record {|
    int id;
    string dept;
    int salary;
|};

type Dept136 record {|
    string name;
    int floor;
|};

function join136(Emp136[] emps, Dept136[] depts) returns [string, int, int][] {
    return from Emp136 e in emps
        join Dept136 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin136(Emp136[] emps, Dept136[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group136(Emp136[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect136(Emp136[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map136(Emp136[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested136(Emp136[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run136() returns int {
    Emp136[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept136[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map136(emps);
    int mapped = m is error ? 0 : m.length();
    return join136(emps, depts).length() + outerJoin136(emps, depts).length() + group136(emps).length()
        + collect136(emps) + nested136(emps).length() + mapped;
}

type Emp137 record {|
    int id;
    string dept;
    int salary;
|};

type Dept137 record {|
    string name;
    int floor;
|};

function join137(Emp137[] emps, Dept137[] depts) returns [string, int, int][] {
    return from Emp137 e in emps
        join Dept137 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin137(Emp137[] emps, Dept137[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group137(Emp137[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect137(Emp137[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map137(Emp137[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested137(Emp137[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run137() returns int {
    Emp137[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept137[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map137(emps);
    int mapped = m is error ? 0 : m.length();
    return join137(emps, depts).length() + outerJoin137(emps, depts).length() + group137(emps).length()
        + collect137(emps) + nested137(emps).length() + mapped;
}

type Emp138 record {|
    int id;
    string dept;
    int salary;
|};

type Dept138 record {|
    string name;
    int floor;
|};

function join138(Emp138[] emps, Dept138[] depts) returns [string, int, int][] {
    return from Emp138 e in emps
        join Dept138 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin138(Emp138[] emps, Dept138[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group138(Emp138[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect138(Emp138[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map138(Emp138[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested138(Emp138[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run138() returns int {
    Emp138[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept138[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map138(emps);
    int mapped = m is error ? 0 : m.length();
    return join138(emps, depts).length() + outerJoin138(emps, depts).length() + group138(emps).length()
        + collect138(emps) + nested138(emps).length() + mapped;
}

type Emp139 record {|
    int id;
    string dept;
    int salary;
|};

type Dept139 record {|
    string name;
    int floor;
|};

function join139(Emp139[] emps, Dept139[] depts) returns [string, int, int][] {
    return from Emp139 e in emps
        join Dept139 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin139(Emp139[] emps, Dept139[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group139(Emp139[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect139(Emp139[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map139(Emp139[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested139(Emp139[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run139() returns int {
    Emp139[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept139[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map139(emps);
    int mapped = m is error ? 0 : m.length();
    return join139(emps, depts).length() + outerJoin139(emps, depts).length() + group139(emps).length()
        + collect139(emps) + nested139(emps).length() + mapped;
}

type Emp140 record {|
    int id;
    string dept;
    int salary;
|};

type Dept140 record {|
    string name;
    int floor;
|};

function join140(Emp140[] emps, Dept140[] depts) returns [string, int, int][] {
    return from Emp140 e in emps
        join Dept140 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin140(Emp140[] emps, Dept140[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group140(Emp140[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect140(Emp140[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map140(Emp140[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested140(Emp140[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run140() returns int {
    Emp140[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept140[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map140(emps);
    int mapped = m is error ? 0 : m.length();
    return join140(emps, depts).length() + outerJoin140(emps, depts).length() + group140(emps).length()
        + collect140(emps) + nested140(emps).length() + mapped;
}

type Emp141 record {|
    int id;
    string dept;
    int salary;
|};

type Dept141 record {|
    string name;
    int floor;
|};

function join141(Emp141[] emps, Dept141[] depts) returns [string, int, int][] {
    return from Emp141 e in emps
        join Dept141 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin141(Emp141[] emps, Dept141[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group141(Emp141[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect141(Emp141[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map141(Emp141[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested141(Emp141[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run141() returns int {
    Emp141[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept141[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map141(emps);
    int mapped = m is error ? 0 : m.length();
    return join141(emps, depts).length() + outerJoin141(emps, depts).length() + group141(emps).length()
        + collect141(emps) + nested141(emps).length() + mapped;
}

type Emp142 record {|
    int id;
    string dept;
    int salary;
|};

type Dept142 record {|
    string name;
    int floor;
|};

function join142(Emp142[] emps, Dept142[] depts) returns [string, int, int][] {
    return from Emp142 e in emps
        join Dept142 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin142(Emp142[] emps, Dept142[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group142(Emp142[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect142(Emp142[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map142(Emp142[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested142(Emp142[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run142() returns int {
    Emp142[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept142[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map142(emps);
    int mapped = m is error ? 0 : m.length();
    return join142(emps, depts).length() + outerJoin142(emps, depts).length() + group142(emps).length()
        + collect142(emps) + nested142(emps).length() + mapped;
}

type Emp143 record {|
    int id;
    string dept;
    int salary;
|};

type Dept143 record {|
    string name;
    int floor;
|};

function join143(Emp143[] emps, Dept143[] depts) returns [string, int, int][] {
    return from Emp143 e in emps
        join Dept143 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin143(Emp143[] emps, Dept143[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group143(Emp143[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect143(Emp143[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map143(Emp143[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested143(Emp143[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run143() returns int {
    Emp143[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept143[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map143(emps);
    int mapped = m is error ? 0 : m.length();
    return join143(emps, depts).length() + outerJoin143(emps, depts).length() + group143(emps).length()
        + collect143(emps) + nested143(emps).length() + mapped;
}

type Emp144 record {|
    int id;
    string dept;
    int salary;
|};

type Dept144 record {|
    string name;
    int floor;
|};

function join144(Emp144[] emps, Dept144[] depts) returns [string, int, int][] {
    return from Emp144 e in emps
        join Dept144 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin144(Emp144[] emps, Dept144[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group144(Emp144[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect144(Emp144[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map144(Emp144[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested144(Emp144[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run144() returns int {
    Emp144[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept144[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map144(emps);
    int mapped = m is error ? 0 : m.length();
    return join144(emps, depts).length() + outerJoin144(emps, depts).length() + group144(emps).length()
        + collect144(emps) + nested144(emps).length() + mapped;
}

type Emp145 record {|
    int id;
    string dept;
    int salary;
|};

type Dept145 record {|
    string name;
    int floor;
|};

function join145(Emp145[] emps, Dept145[] depts) returns [string, int, int][] {
    return from Emp145 e in emps
        join Dept145 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin145(Emp145[] emps, Dept145[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group145(Emp145[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect145(Emp145[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map145(Emp145[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested145(Emp145[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run145() returns int {
    Emp145[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept145[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map145(emps);
    int mapped = m is error ? 0 : m.length();
    return join145(emps, depts).length() + outerJoin145(emps, depts).length() + group145(emps).length()
        + collect145(emps) + nested145(emps).length() + mapped;
}

type Emp146 record {|
    int id;
    string dept;
    int salary;
|};

type Dept146 record {|
    string name;
    int floor;
|};

function join146(Emp146[] emps, Dept146[] depts) returns [string, int, int][] {
    return from Emp146 e in emps
        join Dept146 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin146(Emp146[] emps, Dept146[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group146(Emp146[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect146(Emp146[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map146(Emp146[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested146(Emp146[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run146() returns int {
    Emp146[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept146[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map146(emps);
    int mapped = m is error ? 0 : m.length();
    return join146(emps, depts).length() + outerJoin146(emps, depts).length() + group146(emps).length()
        + collect146(emps) + nested146(emps).length() + mapped;
}

type Emp147 record {|
    int id;
    string dept;
    int salary;
|};

type Dept147 record {|
    string name;
    int floor;
|};

function join147(Emp147[] emps, Dept147[] depts) returns [string, int, int][] {
    return from Emp147 e in emps
        join Dept147 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin147(Emp147[] emps, Dept147[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group147(Emp147[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect147(Emp147[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map147(Emp147[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested147(Emp147[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run147() returns int {
    Emp147[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept147[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map147(emps);
    int mapped = m is error ? 0 : m.length();
    return join147(emps, depts).length() + outerJoin147(emps, depts).length() + group147(emps).length()
        + collect147(emps) + nested147(emps).length() + mapped;
}

type Emp148 record {|
    int id;
    string dept;
    int salary;
|};

type Dept148 record {|
    string name;
    int floor;
|};

function join148(Emp148[] emps, Dept148[] depts) returns [string, int, int][] {
    return from Emp148 e in emps
        join Dept148 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin148(Emp148[] emps, Dept148[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group148(Emp148[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect148(Emp148[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map148(Emp148[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested148(Emp148[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run148() returns int {
    Emp148[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept148[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map148(emps);
    int mapped = m is error ? 0 : m.length();
    return join148(emps, depts).length() + outerJoin148(emps, depts).length() + group148(emps).length()
        + collect148(emps) + nested148(emps).length() + mapped;
}

type Emp149 record {|
    int id;
    string dept;
    int salary;
|};

type Dept149 record {|
    string name;
    int floor;
|};

function join149(Emp149[] emps, Dept149[] depts) returns [string, int, int][] {
    return from Emp149 e in emps
        join Dept149 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin149(Emp149[] emps, Dept149[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group149(Emp149[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect149(Emp149[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map149(Emp149[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested149(Emp149[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run149() returns int {
    Emp149[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept149[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map149(emps);
    int mapped = m is error ? 0 : m.length();
    return join149(emps, depts).length() + outerJoin149(emps, depts).length() + group149(emps).length()
        + collect149(emps) + nested149(emps).length() + mapped;
}

type Emp150 record {|
    int id;
    string dept;
    int salary;
|};

type Dept150 record {|
    string name;
    int floor;
|};

function join150(Emp150[] emps, Dept150[] depts) returns [string, int, int][] {
    return from Emp150 e in emps
        join Dept150 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin150(Emp150[] emps, Dept150[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group150(Emp150[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect150(Emp150[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map150(Emp150[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested150(Emp150[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run150() returns int {
    Emp150[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept150[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map150(emps);
    int mapped = m is error ? 0 : m.length();
    return join150(emps, depts).length() + outerJoin150(emps, depts).length() + group150(emps).length()
        + collect150(emps) + nested150(emps).length() + mapped;
}

type Emp151 record {|
    int id;
    string dept;
    int salary;
|};

type Dept151 record {|
    string name;
    int floor;
|};

function join151(Emp151[] emps, Dept151[] depts) returns [string, int, int][] {
    return from Emp151 e in emps
        join Dept151 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin151(Emp151[] emps, Dept151[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group151(Emp151[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect151(Emp151[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map151(Emp151[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested151(Emp151[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run151() returns int {
    Emp151[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept151[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map151(emps);
    int mapped = m is error ? 0 : m.length();
    return join151(emps, depts).length() + outerJoin151(emps, depts).length() + group151(emps).length()
        + collect151(emps) + nested151(emps).length() + mapped;
}

type Emp152 record {|
    int id;
    string dept;
    int salary;
|};

type Dept152 record {|
    string name;
    int floor;
|};

function join152(Emp152[] emps, Dept152[] depts) returns [string, int, int][] {
    return from Emp152 e in emps
        join Dept152 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin152(Emp152[] emps, Dept152[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group152(Emp152[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect152(Emp152[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map152(Emp152[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested152(Emp152[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run152() returns int {
    Emp152[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept152[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map152(emps);
    int mapped = m is error ? 0 : m.length();
    return join152(emps, depts).length() + outerJoin152(emps, depts).length() + group152(emps).length()
        + collect152(emps) + nested152(emps).length() + mapped;
}

type Emp153 record {|
    int id;
    string dept;
    int salary;
|};

type Dept153 record {|
    string name;
    int floor;
|};

function join153(Emp153[] emps, Dept153[] depts) returns [string, int, int][] {
    return from Emp153 e in emps
        join Dept153 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin153(Emp153[] emps, Dept153[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group153(Emp153[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect153(Emp153[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map153(Emp153[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested153(Emp153[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run153() returns int {
    Emp153[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept153[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map153(emps);
    int mapped = m is error ? 0 : m.length();
    return join153(emps, depts).length() + outerJoin153(emps, depts).length() + group153(emps).length()
        + collect153(emps) + nested153(emps).length() + mapped;
}

type Emp154 record {|
    int id;
    string dept;
    int salary;
|};

type Dept154 record {|
    string name;
    int floor;
|};

function join154(Emp154[] emps, Dept154[] depts) returns [string, int, int][] {
    return from Emp154 e in emps
        join Dept154 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin154(Emp154[] emps, Dept154[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group154(Emp154[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect154(Emp154[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map154(Emp154[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested154(Emp154[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run154() returns int {
    Emp154[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept154[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map154(emps);
    int mapped = m is error ? 0 : m.length();
    return join154(emps, depts).length() + outerJoin154(emps, depts).length() + group154(emps).length()
        + collect154(emps) + nested154(emps).length() + mapped;
}

type Emp155 record {|
    int id;
    string dept;
    int salary;
|};

type Dept155 record {|
    string name;
    int floor;
|};

function join155(Emp155[] emps, Dept155[] depts) returns [string, int, int][] {
    return from Emp155 e in emps
        join Dept155 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin155(Emp155[] emps, Dept155[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group155(Emp155[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect155(Emp155[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map155(Emp155[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested155(Emp155[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run155() returns int {
    Emp155[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept155[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map155(emps);
    int mapped = m is error ? 0 : m.length();
    return join155(emps, depts).length() + outerJoin155(emps, depts).length() + group155(emps).length()
        + collect155(emps) + nested155(emps).length() + mapped;
}

type Emp156 record {|
    int id;
    string dept;
    int salary;
|};

type Dept156 record {|
    string name;
    int floor;
|};

function join156(Emp156[] emps, Dept156[] depts) returns [string, int, int][] {
    return from Emp156 e in emps
        join Dept156 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin156(Emp156[] emps, Dept156[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group156(Emp156[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect156(Emp156[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map156(Emp156[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested156(Emp156[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run156() returns int {
    Emp156[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept156[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map156(emps);
    int mapped = m is error ? 0 : m.length();
    return join156(emps, depts).length() + outerJoin156(emps, depts).length() + group156(emps).length()
        + collect156(emps) + nested156(emps).length() + mapped;
}

type Emp157 record {|
    int id;
    string dept;
    int salary;
|};

type Dept157 record {|
    string name;
    int floor;
|};

function join157(Emp157[] emps, Dept157[] depts) returns [string, int, int][] {
    return from Emp157 e in emps
        join Dept157 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin157(Emp157[] emps, Dept157[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group157(Emp157[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect157(Emp157[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map157(Emp157[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested157(Emp157[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run157() returns int {
    Emp157[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept157[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map157(emps);
    int mapped = m is error ? 0 : m.length();
    return join157(emps, depts).length() + outerJoin157(emps, depts).length() + group157(emps).length()
        + collect157(emps) + nested157(emps).length() + mapped;
}

type Emp158 record {|
    int id;
    string dept;
    int salary;
|};

type Dept158 record {|
    string name;
    int floor;
|};

function join158(Emp158[] emps, Dept158[] depts) returns [string, int, int][] {
    return from Emp158 e in emps
        join Dept158 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin158(Emp158[] emps, Dept158[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group158(Emp158[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect158(Emp158[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map158(Emp158[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested158(Emp158[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run158() returns int {
    Emp158[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept158[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map158(emps);
    int mapped = m is error ? 0 : m.length();
    return join158(emps, depts).length() + outerJoin158(emps, depts).length() + group158(emps).length()
        + collect158(emps) + nested158(emps).length() + mapped;
}

type Emp159 record {|
    int id;
    string dept;
    int salary;
|};

type Dept159 record {|
    string name;
    int floor;
|};

function join159(Emp159[] emps, Dept159[] depts) returns [string, int, int][] {
    return from Emp159 e in emps
        join Dept159 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin159(Emp159[] emps, Dept159[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group159(Emp159[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect159(Emp159[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map159(Emp159[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested159(Emp159[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run159() returns int {
    Emp159[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept159[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map159(emps);
    int mapped = m is error ? 0 : m.length();
    return join159(emps, depts).length() + outerJoin159(emps, depts).length() + group159(emps).length()
        + collect159(emps) + nested159(emps).length() + mapped;
}

type Emp160 record {|
    int id;
    string dept;
    int salary;
|};

type Dept160 record {|
    string name;
    int floor;
|};

function join160(Emp160[] emps, Dept160[] depts) returns [string, int, int][] {
    return from Emp160 e in emps
        join Dept160 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin160(Emp160[] emps, Dept160[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group160(Emp160[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect160(Emp160[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map160(Emp160[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested160(Emp160[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run160() returns int {
    Emp160[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept160[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map160(emps);
    int mapped = m is error ? 0 : m.length();
    return join160(emps, depts).length() + outerJoin160(emps, depts).length() + group160(emps).length()
        + collect160(emps) + nested160(emps).length() + mapped;
}

type Emp161 record {|
    int id;
    string dept;
    int salary;
|};

type Dept161 record {|
    string name;
    int floor;
|};

function join161(Emp161[] emps, Dept161[] depts) returns [string, int, int][] {
    return from Emp161 e in emps
        join Dept161 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin161(Emp161[] emps, Dept161[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group161(Emp161[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect161(Emp161[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map161(Emp161[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested161(Emp161[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run161() returns int {
    Emp161[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept161[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map161(emps);
    int mapped = m is error ? 0 : m.length();
    return join161(emps, depts).length() + outerJoin161(emps, depts).length() + group161(emps).length()
        + collect161(emps) + nested161(emps).length() + mapped;
}

type Emp162 record {|
    int id;
    string dept;
    int salary;
|};

type Dept162 record {|
    string name;
    int floor;
|};

function join162(Emp162[] emps, Dept162[] depts) returns [string, int, int][] {
    return from Emp162 e in emps
        join Dept162 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin162(Emp162[] emps, Dept162[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group162(Emp162[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect162(Emp162[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map162(Emp162[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested162(Emp162[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run162() returns int {
    Emp162[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept162[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map162(emps);
    int mapped = m is error ? 0 : m.length();
    return join162(emps, depts).length() + outerJoin162(emps, depts).length() + group162(emps).length()
        + collect162(emps) + nested162(emps).length() + mapped;
}

type Emp163 record {|
    int id;
    string dept;
    int salary;
|};

type Dept163 record {|
    string name;
    int floor;
|};

function join163(Emp163[] emps, Dept163[] depts) returns [string, int, int][] {
    return from Emp163 e in emps
        join Dept163 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin163(Emp163[] emps, Dept163[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group163(Emp163[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect163(Emp163[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map163(Emp163[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested163(Emp163[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run163() returns int {
    Emp163[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept163[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map163(emps);
    int mapped = m is error ? 0 : m.length();
    return join163(emps, depts).length() + outerJoin163(emps, depts).length() + group163(emps).length()
        + collect163(emps) + nested163(emps).length() + mapped;
}

type Emp164 record {|
    int id;
    string dept;
    int salary;
|};

type Dept164 record {|
    string name;
    int floor;
|};

function join164(Emp164[] emps, Dept164[] depts) returns [string, int, int][] {
    return from Emp164 e in emps
        join Dept164 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin164(Emp164[] emps, Dept164[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group164(Emp164[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect164(Emp164[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map164(Emp164[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested164(Emp164[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run164() returns int {
    Emp164[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept164[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map164(emps);
    int mapped = m is error ? 0 : m.length();
    return join164(emps, depts).length() + outerJoin164(emps, depts).length() + group164(emps).length()
        + collect164(emps) + nested164(emps).length() + mapped;
}

type Emp165 record {|
    int id;
    string dept;
    int salary;
|};

type Dept165 record {|
    string name;
    int floor;
|};

function join165(Emp165[] emps, Dept165[] depts) returns [string, int, int][] {
    return from Emp165 e in emps
        join Dept165 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin165(Emp165[] emps, Dept165[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group165(Emp165[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect165(Emp165[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map165(Emp165[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested165(Emp165[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run165() returns int {
    Emp165[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept165[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map165(emps);
    int mapped = m is error ? 0 : m.length();
    return join165(emps, depts).length() + outerJoin165(emps, depts).length() + group165(emps).length()
        + collect165(emps) + nested165(emps).length() + mapped;
}

type Emp166 record {|
    int id;
    string dept;
    int salary;
|};

type Dept166 record {|
    string name;
    int floor;
|};

function join166(Emp166[] emps, Dept166[] depts) returns [string, int, int][] {
    return from Emp166 e in emps
        join Dept166 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin166(Emp166[] emps, Dept166[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group166(Emp166[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect166(Emp166[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map166(Emp166[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested166(Emp166[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run166() returns int {
    Emp166[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept166[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map166(emps);
    int mapped = m is error ? 0 : m.length();
    return join166(emps, depts).length() + outerJoin166(emps, depts).length() + group166(emps).length()
        + collect166(emps) + nested166(emps).length() + mapped;
}

type Emp167 record {|
    int id;
    string dept;
    int salary;
|};

type Dept167 record {|
    string name;
    int floor;
|};

function join167(Emp167[] emps, Dept167[] depts) returns [string, int, int][] {
    return from Emp167 e in emps
        join Dept167 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin167(Emp167[] emps, Dept167[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group167(Emp167[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect167(Emp167[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map167(Emp167[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested167(Emp167[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run167() returns int {
    Emp167[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept167[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map167(emps);
    int mapped = m is error ? 0 : m.length();
    return join167(emps, depts).length() + outerJoin167(emps, depts).length() + group167(emps).length()
        + collect167(emps) + nested167(emps).length() + mapped;
}

type Emp168 record {|
    int id;
    string dept;
    int salary;
|};

type Dept168 record {|
    string name;
    int floor;
|};

function join168(Emp168[] emps, Dept168[] depts) returns [string, int, int][] {
    return from Emp168 e in emps
        join Dept168 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin168(Emp168[] emps, Dept168[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group168(Emp168[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect168(Emp168[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map168(Emp168[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested168(Emp168[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run168() returns int {
    Emp168[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept168[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map168(emps);
    int mapped = m is error ? 0 : m.length();
    return join168(emps, depts).length() + outerJoin168(emps, depts).length() + group168(emps).length()
        + collect168(emps) + nested168(emps).length() + mapped;
}

type Emp169 record {|
    int id;
    string dept;
    int salary;
|};

type Dept169 record {|
    string name;
    int floor;
|};

function join169(Emp169[] emps, Dept169[] depts) returns [string, int, int][] {
    return from Emp169 e in emps
        join Dept169 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin169(Emp169[] emps, Dept169[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group169(Emp169[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect169(Emp169[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map169(Emp169[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested169(Emp169[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run169() returns int {
    Emp169[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept169[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map169(emps);
    int mapped = m is error ? 0 : m.length();
    return join169(emps, depts).length() + outerJoin169(emps, depts).length() + group169(emps).length()
        + collect169(emps) + nested169(emps).length() + mapped;
}

type Emp170 record {|
    int id;
    string dept;
    int salary;
|};

type Dept170 record {|
    string name;
    int floor;
|};

function join170(Emp170[] emps, Dept170[] depts) returns [string, int, int][] {
    return from Emp170 e in emps
        join Dept170 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin170(Emp170[] emps, Dept170[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group170(Emp170[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect170(Emp170[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map170(Emp170[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested170(Emp170[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run170() returns int {
    Emp170[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept170[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map170(emps);
    int mapped = m is error ? 0 : m.length();
    return join170(emps, depts).length() + outerJoin170(emps, depts).length() + group170(emps).length()
        + collect170(emps) + nested170(emps).length() + mapped;
}

type Emp171 record {|
    int id;
    string dept;
    int salary;
|};

type Dept171 record {|
    string name;
    int floor;
|};

function join171(Emp171[] emps, Dept171[] depts) returns [string, int, int][] {
    return from Emp171 e in emps
        join Dept171 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin171(Emp171[] emps, Dept171[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group171(Emp171[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect171(Emp171[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map171(Emp171[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested171(Emp171[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run171() returns int {
    Emp171[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept171[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map171(emps);
    int mapped = m is error ? 0 : m.length();
    return join171(emps, depts).length() + outerJoin171(emps, depts).length() + group171(emps).length()
        + collect171(emps) + nested171(emps).length() + mapped;
}

type Emp172 record {|
    int id;
    string dept;
    int salary;
|};

type Dept172 record {|
    string name;
    int floor;
|};

function join172(Emp172[] emps, Dept172[] depts) returns [string, int, int][] {
    return from Emp172 e in emps
        join Dept172 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin172(Emp172[] emps, Dept172[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group172(Emp172[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect172(Emp172[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map172(Emp172[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested172(Emp172[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run172() returns int {
    Emp172[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept172[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map172(emps);
    int mapped = m is error ? 0 : m.length();
    return join172(emps, depts).length() + outerJoin172(emps, depts).length() + group172(emps).length()
        + collect172(emps) + nested172(emps).length() + mapped;
}

type Emp173 record {|
    int id;
    string dept;
    int salary;
|};

type Dept173 record {|
    string name;
    int floor;
|};

function join173(Emp173[] emps, Dept173[] depts) returns [string, int, int][] {
    return from Emp173 e in emps
        join Dept173 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin173(Emp173[] emps, Dept173[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group173(Emp173[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect173(Emp173[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map173(Emp173[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested173(Emp173[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run173() returns int {
    Emp173[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept173[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map173(emps);
    int mapped = m is error ? 0 : m.length();
    return join173(emps, depts).length() + outerJoin173(emps, depts).length() + group173(emps).length()
        + collect173(emps) + nested173(emps).length() + mapped;
}

type Emp174 record {|
    int id;
    string dept;
    int salary;
|};

type Dept174 record {|
    string name;
    int floor;
|};

function join174(Emp174[] emps, Dept174[] depts) returns [string, int, int][] {
    return from Emp174 e in emps
        join Dept174 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin174(Emp174[] emps, Dept174[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group174(Emp174[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect174(Emp174[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map174(Emp174[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested174(Emp174[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run174() returns int {
    Emp174[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept174[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map174(emps);
    int mapped = m is error ? 0 : m.length();
    return join174(emps, depts).length() + outerJoin174(emps, depts).length() + group174(emps).length()
        + collect174(emps) + nested174(emps).length() + mapped;
}

type Emp175 record {|
    int id;
    string dept;
    int salary;
|};

type Dept175 record {|
    string name;
    int floor;
|};

function join175(Emp175[] emps, Dept175[] depts) returns [string, int, int][] {
    return from Emp175 e in emps
        join Dept175 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin175(Emp175[] emps, Dept175[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group175(Emp175[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect175(Emp175[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map175(Emp175[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested175(Emp175[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run175() returns int {
    Emp175[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept175[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map175(emps);
    int mapped = m is error ? 0 : m.length();
    return join175(emps, depts).length() + outerJoin175(emps, depts).length() + group175(emps).length()
        + collect175(emps) + nested175(emps).length() + mapped;
}

type Emp176 record {|
    int id;
    string dept;
    int salary;
|};

type Dept176 record {|
    string name;
    int floor;
|};

function join176(Emp176[] emps, Dept176[] depts) returns [string, int, int][] {
    return from Emp176 e in emps
        join Dept176 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin176(Emp176[] emps, Dept176[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group176(Emp176[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect176(Emp176[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map176(Emp176[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested176(Emp176[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run176() returns int {
    Emp176[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept176[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map176(emps);
    int mapped = m is error ? 0 : m.length();
    return join176(emps, depts).length() + outerJoin176(emps, depts).length() + group176(emps).length()
        + collect176(emps) + nested176(emps).length() + mapped;
}

type Emp177 record {|
    int id;
    string dept;
    int salary;
|};

type Dept177 record {|
    string name;
    int floor;
|};

function join177(Emp177[] emps, Dept177[] depts) returns [string, int, int][] {
    return from Emp177 e in emps
        join Dept177 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin177(Emp177[] emps, Dept177[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group177(Emp177[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect177(Emp177[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map177(Emp177[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested177(Emp177[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run177() returns int {
    Emp177[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept177[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map177(emps);
    int mapped = m is error ? 0 : m.length();
    return join177(emps, depts).length() + outerJoin177(emps, depts).length() + group177(emps).length()
        + collect177(emps) + nested177(emps).length() + mapped;
}

type Emp178 record {|
    int id;
    string dept;
    int salary;
|};

type Dept178 record {|
    string name;
    int floor;
|};

function join178(Emp178[] emps, Dept178[] depts) returns [string, int, int][] {
    return from Emp178 e in emps
        join Dept178 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin178(Emp178[] emps, Dept178[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group178(Emp178[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect178(Emp178[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map178(Emp178[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested178(Emp178[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run178() returns int {
    Emp178[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept178[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map178(emps);
    int mapped = m is error ? 0 : m.length();
    return join178(emps, depts).length() + outerJoin178(emps, depts).length() + group178(emps).length()
        + collect178(emps) + nested178(emps).length() + mapped;
}

type Emp179 record {|
    int id;
    string dept;
    int salary;
|};

type Dept179 record {|
    string name;
    int floor;
|};

function join179(Emp179[] emps, Dept179[] depts) returns [string, int, int][] {
    return from Emp179 e in emps
        join Dept179 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin179(Emp179[] emps, Dept179[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group179(Emp179[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect179(Emp179[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map179(Emp179[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested179(Emp179[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run179() returns int {
    Emp179[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept179[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map179(emps);
    int mapped = m is error ? 0 : m.length();
    return join179(emps, depts).length() + outerJoin179(emps, depts).length() + group179(emps).length()
        + collect179(emps) + nested179(emps).length() + mapped;
}

type Emp180 record {|
    int id;
    string dept;
    int salary;
|};

type Dept180 record {|
    string name;
    int floor;
|};

function join180(Emp180[] emps, Dept180[] depts) returns [string, int, int][] {
    return from Emp180 e in emps
        join Dept180 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin180(Emp180[] emps, Dept180[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group180(Emp180[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect180(Emp180[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map180(Emp180[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested180(Emp180[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run180() returns int {
    Emp180[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept180[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map180(emps);
    int mapped = m is error ? 0 : m.length();
    return join180(emps, depts).length() + outerJoin180(emps, depts).length() + group180(emps).length()
        + collect180(emps) + nested180(emps).length() + mapped;
}

type Emp181 record {|
    int id;
    string dept;
    int salary;
|};

type Dept181 record {|
    string name;
    int floor;
|};

function join181(Emp181[] emps, Dept181[] depts) returns [string, int, int][] {
    return from Emp181 e in emps
        join Dept181 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin181(Emp181[] emps, Dept181[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group181(Emp181[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect181(Emp181[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map181(Emp181[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested181(Emp181[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run181() returns int {
    Emp181[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept181[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map181(emps);
    int mapped = m is error ? 0 : m.length();
    return join181(emps, depts).length() + outerJoin181(emps, depts).length() + group181(emps).length()
        + collect181(emps) + nested181(emps).length() + mapped;
}

type Emp182 record {|
    int id;
    string dept;
    int salary;
|};

type Dept182 record {|
    string name;
    int floor;
|};

function join182(Emp182[] emps, Dept182[] depts) returns [string, int, int][] {
    return from Emp182 e in emps
        join Dept182 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin182(Emp182[] emps, Dept182[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group182(Emp182[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect182(Emp182[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map182(Emp182[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested182(Emp182[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run182() returns int {
    Emp182[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept182[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map182(emps);
    int mapped = m is error ? 0 : m.length();
    return join182(emps, depts).length() + outerJoin182(emps, depts).length() + group182(emps).length()
        + collect182(emps) + nested182(emps).length() + mapped;
}

type Emp183 record {|
    int id;
    string dept;
    int salary;
|};

type Dept183 record {|
    string name;
    int floor;
|};

function join183(Emp183[] emps, Dept183[] depts) returns [string, int, int][] {
    return from Emp183 e in emps
        join Dept183 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin183(Emp183[] emps, Dept183[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group183(Emp183[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect183(Emp183[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map183(Emp183[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested183(Emp183[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run183() returns int {
    Emp183[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept183[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map183(emps);
    int mapped = m is error ? 0 : m.length();
    return join183(emps, depts).length() + outerJoin183(emps, depts).length() + group183(emps).length()
        + collect183(emps) + nested183(emps).length() + mapped;
}

type Emp184 record {|
    int id;
    string dept;
    int salary;
|};

type Dept184 record {|
    string name;
    int floor;
|};

function join184(Emp184[] emps, Dept184[] depts) returns [string, int, int][] {
    return from Emp184 e in emps
        join Dept184 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin184(Emp184[] emps, Dept184[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group184(Emp184[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect184(Emp184[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map184(Emp184[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested184(Emp184[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run184() returns int {
    Emp184[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept184[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map184(emps);
    int mapped = m is error ? 0 : m.length();
    return join184(emps, depts).length() + outerJoin184(emps, depts).length() + group184(emps).length()
        + collect184(emps) + nested184(emps).length() + mapped;
}

type Emp185 record {|
    int id;
    string dept;
    int salary;
|};

type Dept185 record {|
    string name;
    int floor;
|};

function join185(Emp185[] emps, Dept185[] depts) returns [string, int, int][] {
    return from Emp185 e in emps
        join Dept185 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin185(Emp185[] emps, Dept185[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group185(Emp185[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect185(Emp185[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map185(Emp185[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested185(Emp185[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run185() returns int {
    Emp185[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept185[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map185(emps);
    int mapped = m is error ? 0 : m.length();
    return join185(emps, depts).length() + outerJoin185(emps, depts).length() + group185(emps).length()
        + collect185(emps) + nested185(emps).length() + mapped;
}

type Emp186 record {|
    int id;
    string dept;
    int salary;
|};

type Dept186 record {|
    string name;
    int floor;
|};

function join186(Emp186[] emps, Dept186[] depts) returns [string, int, int][] {
    return from Emp186 e in emps
        join Dept186 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin186(Emp186[] emps, Dept186[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group186(Emp186[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect186(Emp186[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map186(Emp186[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested186(Emp186[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run186() returns int {
    Emp186[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept186[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map186(emps);
    int mapped = m is error ? 0 : m.length();
    return join186(emps, depts).length() + outerJoin186(emps, depts).length() + group186(emps).length()
        + collect186(emps) + nested186(emps).length() + mapped;
}

type Emp187 record {|
    int id;
    string dept;
    int salary;
|};

type Dept187 record {|
    string name;
    int floor;
|};

function join187(Emp187[] emps, Dept187[] depts) returns [string, int, int][] {
    return from Emp187 e in emps
        join Dept187 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin187(Emp187[] emps, Dept187[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group187(Emp187[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect187(Emp187[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map187(Emp187[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested187(Emp187[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run187() returns int {
    Emp187[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept187[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map187(emps);
    int mapped = m is error ? 0 : m.length();
    return join187(emps, depts).length() + outerJoin187(emps, depts).length() + group187(emps).length()
        + collect187(emps) + nested187(emps).length() + mapped;
}

type Emp188 record {|
    int id;
    string dept;
    int salary;
|};

type Dept188 record {|
    string name;
    int floor;
|};

function join188(Emp188[] emps, Dept188[] depts) returns [string, int, int][] {
    return from Emp188 e in emps
        join Dept188 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin188(Emp188[] emps, Dept188[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group188(Emp188[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect188(Emp188[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map188(Emp188[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested188(Emp188[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run188() returns int {
    Emp188[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept188[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map188(emps);
    int mapped = m is error ? 0 : m.length();
    return join188(emps, depts).length() + outerJoin188(emps, depts).length() + group188(emps).length()
        + collect188(emps) + nested188(emps).length() + mapped;
}

type Emp189 record {|
    int id;
    string dept;
    int salary;
|};

type Dept189 record {|
    string name;
    int floor;
|};

function join189(Emp189[] emps, Dept189[] depts) returns [string, int, int][] {
    return from Emp189 e in emps
        join Dept189 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin189(Emp189[] emps, Dept189[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group189(Emp189[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect189(Emp189[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map189(Emp189[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested189(Emp189[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run189() returns int {
    Emp189[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept189[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map189(emps);
    int mapped = m is error ? 0 : m.length();
    return join189(emps, depts).length() + outerJoin189(emps, depts).length() + group189(emps).length()
        + collect189(emps) + nested189(emps).length() + mapped;
}

type Emp190 record {|
    int id;
    string dept;
    int salary;
|};

type Dept190 record {|
    string name;
    int floor;
|};

function join190(Emp190[] emps, Dept190[] depts) returns [string, int, int][] {
    return from Emp190 e in emps
        join Dept190 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin190(Emp190[] emps, Dept190[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group190(Emp190[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect190(Emp190[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map190(Emp190[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested190(Emp190[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run190() returns int {
    Emp190[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept190[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map190(emps);
    int mapped = m is error ? 0 : m.length();
    return join190(emps, depts).length() + outerJoin190(emps, depts).length() + group190(emps).length()
        + collect190(emps) + nested190(emps).length() + mapped;
}

type Emp191 record {|
    int id;
    string dept;
    int salary;
|};

type Dept191 record {|
    string name;
    int floor;
|};

function join191(Emp191[] emps, Dept191[] depts) returns [string, int, int][] {
    return from Emp191 e in emps
        join Dept191 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin191(Emp191[] emps, Dept191[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group191(Emp191[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect191(Emp191[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map191(Emp191[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested191(Emp191[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run191() returns int {
    Emp191[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept191[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map191(emps);
    int mapped = m is error ? 0 : m.length();
    return join191(emps, depts).length() + outerJoin191(emps, depts).length() + group191(emps).length()
        + collect191(emps) + nested191(emps).length() + mapped;
}

type Emp192 record {|
    int id;
    string dept;
    int salary;
|};

type Dept192 record {|
    string name;
    int floor;
|};

function join192(Emp192[] emps, Dept192[] depts) returns [string, int, int][] {
    return from Emp192 e in emps
        join Dept192 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin192(Emp192[] emps, Dept192[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group192(Emp192[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect192(Emp192[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map192(Emp192[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested192(Emp192[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run192() returns int {
    Emp192[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept192[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map192(emps);
    int mapped = m is error ? 0 : m.length();
    return join192(emps, depts).length() + outerJoin192(emps, depts).length() + group192(emps).length()
        + collect192(emps) + nested192(emps).length() + mapped;
}

type Emp193 record {|
    int id;
    string dept;
    int salary;
|};

type Dept193 record {|
    string name;
    int floor;
|};

function join193(Emp193[] emps, Dept193[] depts) returns [string, int, int][] {
    return from Emp193 e in emps
        join Dept193 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin193(Emp193[] emps, Dept193[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group193(Emp193[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect193(Emp193[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map193(Emp193[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested193(Emp193[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run193() returns int {
    Emp193[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept193[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map193(emps);
    int mapped = m is error ? 0 : m.length();
    return join193(emps, depts).length() + outerJoin193(emps, depts).length() + group193(emps).length()
        + collect193(emps) + nested193(emps).length() + mapped;
}

type Emp194 record {|
    int id;
    string dept;
    int salary;
|};

type Dept194 record {|
    string name;
    int floor;
|};

function join194(Emp194[] emps, Dept194[] depts) returns [string, int, int][] {
    return from Emp194 e in emps
        join Dept194 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin194(Emp194[] emps, Dept194[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group194(Emp194[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect194(Emp194[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map194(Emp194[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested194(Emp194[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run194() returns int {
    Emp194[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept194[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map194(emps);
    int mapped = m is error ? 0 : m.length();
    return join194(emps, depts).length() + outerJoin194(emps, depts).length() + group194(emps).length()
        + collect194(emps) + nested194(emps).length() + mapped;
}

type Emp195 record {|
    int id;
    string dept;
    int salary;
|};

type Dept195 record {|
    string name;
    int floor;
|};

function join195(Emp195[] emps, Dept195[] depts) returns [string, int, int][] {
    return from Emp195 e in emps
        join Dept195 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin195(Emp195[] emps, Dept195[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group195(Emp195[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect195(Emp195[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map195(Emp195[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested195(Emp195[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run195() returns int {
    Emp195[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept195[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map195(emps);
    int mapped = m is error ? 0 : m.length();
    return join195(emps, depts).length() + outerJoin195(emps, depts).length() + group195(emps).length()
        + collect195(emps) + nested195(emps).length() + mapped;
}

type Emp196 record {|
    int id;
    string dept;
    int salary;
|};

type Dept196 record {|
    string name;
    int floor;
|};

function join196(Emp196[] emps, Dept196[] depts) returns [string, int, int][] {
    return from Emp196 e in emps
        join Dept196 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin196(Emp196[] emps, Dept196[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group196(Emp196[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect196(Emp196[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map196(Emp196[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested196(Emp196[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run196() returns int {
    Emp196[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept196[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map196(emps);
    int mapped = m is error ? 0 : m.length();
    return join196(emps, depts).length() + outerJoin196(emps, depts).length() + group196(emps).length()
        + collect196(emps) + nested196(emps).length() + mapped;
}

type Emp197 record {|
    int id;
    string dept;
    int salary;
|};

type Dept197 record {|
    string name;
    int floor;
|};

function join197(Emp197[] emps, Dept197[] depts) returns [string, int, int][] {
    return from Emp197 e in emps
        join Dept197 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin197(Emp197[] emps, Dept197[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group197(Emp197[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect197(Emp197[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map197(Emp197[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested197(Emp197[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run197() returns int {
    Emp197[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept197[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map197(emps);
    int mapped = m is error ? 0 : m.length();
    return join197(emps, depts).length() + outerJoin197(emps, depts).length() + group197(emps).length()
        + collect197(emps) + nested197(emps).length() + mapped;
}

type Emp198 record {|
    int id;
    string dept;
    int salary;
|};

type Dept198 record {|
    string name;
    int floor;
|};

function join198(Emp198[] emps, Dept198[] depts) returns [string, int, int][] {
    return from Emp198 e in emps
        join Dept198 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin198(Emp198[] emps, Dept198[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group198(Emp198[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect198(Emp198[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map198(Emp198[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested198(Emp198[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run198() returns int {
    Emp198[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept198[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map198(emps);
    int mapped = m is error ? 0 : m.length();
    return join198(emps, depts).length() + outerJoin198(emps, depts).length() + group198(emps).length()
        + collect198(emps) + nested198(emps).length() + mapped;
}

type Emp199 record {|
    int id;
    string dept;
    int salary;
|};

type Dept199 record {|
    string name;
    int floor;
|};

function join199(Emp199[] emps, Dept199[] depts) returns [string, int, int][] {
    return from Emp199 e in emps
        join Dept199 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin199(Emp199[] emps, Dept199[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group199(Emp199[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect199(Emp199[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map199(Emp199[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested199(Emp199[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run199() returns int {
    Emp199[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept199[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map199(emps);
    int mapped = m is error ? 0 : m.length();
    return join199(emps, depts).length() + outerJoin199(emps, depts).length() + group199(emps).length()
        + collect199(emps) + nested199(emps).length() + mapped;
}

type Emp200 record {|
    int id;
    string dept;
    int salary;
|};

type Dept200 record {|
    string name;
    int floor;
|};

function join200(Emp200[] emps, Dept200[] depts) returns [string, int, int][] {
    return from Emp200 e in emps
        join Dept200 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin200(Emp200[] emps, Dept200[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group200(Emp200[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect200(Emp200[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map200(Emp200[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested200(Emp200[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run200() returns int {
    Emp200[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept200[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map200(emps);
    int mapped = m is error ? 0 : m.length();
    return join200(emps, depts).length() + outerJoin200(emps, depts).length() + group200(emps).length()
        + collect200(emps) + nested200(emps).length() + mapped;
}

type Emp201 record {|
    int id;
    string dept;
    int salary;
|};

type Dept201 record {|
    string name;
    int floor;
|};

function join201(Emp201[] emps, Dept201[] depts) returns [string, int, int][] {
    return from Emp201 e in emps
        join Dept201 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin201(Emp201[] emps, Dept201[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group201(Emp201[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect201(Emp201[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map201(Emp201[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested201(Emp201[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run201() returns int {
    Emp201[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept201[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map201(emps);
    int mapped = m is error ? 0 : m.length();
    return join201(emps, depts).length() + outerJoin201(emps, depts).length() + group201(emps).length()
        + collect201(emps) + nested201(emps).length() + mapped;
}

type Emp202 record {|
    int id;
    string dept;
    int salary;
|};

type Dept202 record {|
    string name;
    int floor;
|};

function join202(Emp202[] emps, Dept202[] depts) returns [string, int, int][] {
    return from Emp202 e in emps
        join Dept202 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin202(Emp202[] emps, Dept202[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group202(Emp202[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect202(Emp202[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map202(Emp202[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested202(Emp202[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run202() returns int {
    Emp202[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept202[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map202(emps);
    int mapped = m is error ? 0 : m.length();
    return join202(emps, depts).length() + outerJoin202(emps, depts).length() + group202(emps).length()
        + collect202(emps) + nested202(emps).length() + mapped;
}

type Emp203 record {|
    int id;
    string dept;
    int salary;
|};

type Dept203 record {|
    string name;
    int floor;
|};

function join203(Emp203[] emps, Dept203[] depts) returns [string, int, int][] {
    return from Emp203 e in emps
        join Dept203 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin203(Emp203[] emps, Dept203[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group203(Emp203[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect203(Emp203[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map203(Emp203[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested203(Emp203[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run203() returns int {
    Emp203[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept203[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map203(emps);
    int mapped = m is error ? 0 : m.length();
    return join203(emps, depts).length() + outerJoin203(emps, depts).length() + group203(emps).length()
        + collect203(emps) + nested203(emps).length() + mapped;
}

type Emp204 record {|
    int id;
    string dept;
    int salary;
|};

type Dept204 record {|
    string name;
    int floor;
|};

function join204(Emp204[] emps, Dept204[] depts) returns [string, int, int][] {
    return from Emp204 e in emps
        join Dept204 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin204(Emp204[] emps, Dept204[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group204(Emp204[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect204(Emp204[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map204(Emp204[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested204(Emp204[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run204() returns int {
    Emp204[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept204[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map204(emps);
    int mapped = m is error ? 0 : m.length();
    return join204(emps, depts).length() + outerJoin204(emps, depts).length() + group204(emps).length()
        + collect204(emps) + nested204(emps).length() + mapped;
}

type Emp205 record {|
    int id;
    string dept;
    int salary;
|};

type Dept205 record {|
    string name;
    int floor;
|};

function join205(Emp205[] emps, Dept205[] depts) returns [string, int, int][] {
    return from Emp205 e in emps
        join Dept205 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin205(Emp205[] emps, Dept205[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group205(Emp205[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect205(Emp205[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map205(Emp205[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested205(Emp205[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run205() returns int {
    Emp205[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept205[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map205(emps);
    int mapped = m is error ? 0 : m.length();
    return join205(emps, depts).length() + outerJoin205(emps, depts).length() + group205(emps).length()
        + collect205(emps) + nested205(emps).length() + mapped;
}

type Emp206 record {|
    int id;
    string dept;
    int salary;
|};

type Dept206 record {|
    string name;
    int floor;
|};

function join206(Emp206[] emps, Dept206[] depts) returns [string, int, int][] {
    return from Emp206 e in emps
        join Dept206 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin206(Emp206[] emps, Dept206[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group206(Emp206[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect206(Emp206[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map206(Emp206[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested206(Emp206[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run206() returns int {
    Emp206[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept206[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map206(emps);
    int mapped = m is error ? 0 : m.length();
    return join206(emps, depts).length() + outerJoin206(emps, depts).length() + group206(emps).length()
        + collect206(emps) + nested206(emps).length() + mapped;
}

type Emp207 record {|
    int id;
    string dept;
    int salary;
|};

type Dept207 record {|
    string name;
    int floor;
|};

function join207(Emp207[] emps, Dept207[] depts) returns [string, int, int][] {
    return from Emp207 e in emps
        join Dept207 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin207(Emp207[] emps, Dept207[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group207(Emp207[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect207(Emp207[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map207(Emp207[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested207(Emp207[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run207() returns int {
    Emp207[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept207[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map207(emps);
    int mapped = m is error ? 0 : m.length();
    return join207(emps, depts).length() + outerJoin207(emps, depts).length() + group207(emps).length()
        + collect207(emps) + nested207(emps).length() + mapped;
}

type Emp208 record {|
    int id;
    string dept;
    int salary;
|};

type Dept208 record {|
    string name;
    int floor;
|};

function join208(Emp208[] emps, Dept208[] depts) returns [string, int, int][] {
    return from Emp208 e in emps
        join Dept208 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin208(Emp208[] emps, Dept208[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group208(Emp208[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect208(Emp208[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map208(Emp208[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested208(Emp208[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run208() returns int {
    Emp208[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept208[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map208(emps);
    int mapped = m is error ? 0 : m.length();
    return join208(emps, depts).length() + outerJoin208(emps, depts).length() + group208(emps).length()
        + collect208(emps) + nested208(emps).length() + mapped;
}

type Emp209 record {|
    int id;
    string dept;
    int salary;
|};

type Dept209 record {|
    string name;
    int floor;
|};

function join209(Emp209[] emps, Dept209[] depts) returns [string, int, int][] {
    return from Emp209 e in emps
        join Dept209 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin209(Emp209[] emps, Dept209[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group209(Emp209[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect209(Emp209[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map209(Emp209[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested209(Emp209[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run209() returns int {
    Emp209[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept209[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map209(emps);
    int mapped = m is error ? 0 : m.length();
    return join209(emps, depts).length() + outerJoin209(emps, depts).length() + group209(emps).length()
        + collect209(emps) + nested209(emps).length() + mapped;
}

type Emp210 record {|
    int id;
    string dept;
    int salary;
|};

type Dept210 record {|
    string name;
    int floor;
|};

function join210(Emp210[] emps, Dept210[] depts) returns [string, int, int][] {
    return from Emp210 e in emps
        join Dept210 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin210(Emp210[] emps, Dept210[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group210(Emp210[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect210(Emp210[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map210(Emp210[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested210(Emp210[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run210() returns int {
    Emp210[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept210[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map210(emps);
    int mapped = m is error ? 0 : m.length();
    return join210(emps, depts).length() + outerJoin210(emps, depts).length() + group210(emps).length()
        + collect210(emps) + nested210(emps).length() + mapped;
}

type Emp211 record {|
    int id;
    string dept;
    int salary;
|};

type Dept211 record {|
    string name;
    int floor;
|};

function join211(Emp211[] emps, Dept211[] depts) returns [string, int, int][] {
    return from Emp211 e in emps
        join Dept211 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin211(Emp211[] emps, Dept211[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group211(Emp211[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect211(Emp211[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map211(Emp211[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested211(Emp211[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run211() returns int {
    Emp211[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept211[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map211(emps);
    int mapped = m is error ? 0 : m.length();
    return join211(emps, depts).length() + outerJoin211(emps, depts).length() + group211(emps).length()
        + collect211(emps) + nested211(emps).length() + mapped;
}

type Emp212 record {|
    int id;
    string dept;
    int salary;
|};

type Dept212 record {|
    string name;
    int floor;
|};

function join212(Emp212[] emps, Dept212[] depts) returns [string, int, int][] {
    return from Emp212 e in emps
        join Dept212 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin212(Emp212[] emps, Dept212[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group212(Emp212[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect212(Emp212[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map212(Emp212[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested212(Emp212[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run212() returns int {
    Emp212[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept212[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map212(emps);
    int mapped = m is error ? 0 : m.length();
    return join212(emps, depts).length() + outerJoin212(emps, depts).length() + group212(emps).length()
        + collect212(emps) + nested212(emps).length() + mapped;
}

type Emp213 record {|
    int id;
    string dept;
    int salary;
|};

type Dept213 record {|
    string name;
    int floor;
|};

function join213(Emp213[] emps, Dept213[] depts) returns [string, int, int][] {
    return from Emp213 e in emps
        join Dept213 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin213(Emp213[] emps, Dept213[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group213(Emp213[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect213(Emp213[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map213(Emp213[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested213(Emp213[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run213() returns int {
    Emp213[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept213[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map213(emps);
    int mapped = m is error ? 0 : m.length();
    return join213(emps, depts).length() + outerJoin213(emps, depts).length() + group213(emps).length()
        + collect213(emps) + nested213(emps).length() + mapped;
}

type Emp214 record {|
    int id;
    string dept;
    int salary;
|};

type Dept214 record {|
    string name;
    int floor;
|};

function join214(Emp214[] emps, Dept214[] depts) returns [string, int, int][] {
    return from Emp214 e in emps
        join Dept214 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin214(Emp214[] emps, Dept214[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group214(Emp214[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect214(Emp214[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map214(Emp214[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested214(Emp214[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run214() returns int {
    Emp214[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept214[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map214(emps);
    int mapped = m is error ? 0 : m.length();
    return join214(emps, depts).length() + outerJoin214(emps, depts).length() + group214(emps).length()
        + collect214(emps) + nested214(emps).length() + mapped;
}

type Emp215 record {|
    int id;
    string dept;
    int salary;
|};

type Dept215 record {|
    string name;
    int floor;
|};

function join215(Emp215[] emps, Dept215[] depts) returns [string, int, int][] {
    return from Emp215 e in emps
        join Dept215 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin215(Emp215[] emps, Dept215[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group215(Emp215[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect215(Emp215[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map215(Emp215[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested215(Emp215[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run215() returns int {
    Emp215[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept215[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map215(emps);
    int mapped = m is error ? 0 : m.length();
    return join215(emps, depts).length() + outerJoin215(emps, depts).length() + group215(emps).length()
        + collect215(emps) + nested215(emps).length() + mapped;
}

type Emp216 record {|
    int id;
    string dept;
    int salary;
|};

type Dept216 record {|
    string name;
    int floor;
|};

function join216(Emp216[] emps, Dept216[] depts) returns [string, int, int][] {
    return from Emp216 e in emps
        join Dept216 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin216(Emp216[] emps, Dept216[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group216(Emp216[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect216(Emp216[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map216(Emp216[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested216(Emp216[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run216() returns int {
    Emp216[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept216[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map216(emps);
    int mapped = m is error ? 0 : m.length();
    return join216(emps, depts).length() + outerJoin216(emps, depts).length() + group216(emps).length()
        + collect216(emps) + nested216(emps).length() + mapped;
}

type Emp217 record {|
    int id;
    string dept;
    int salary;
|};

type Dept217 record {|
    string name;
    int floor;
|};

function join217(Emp217[] emps, Dept217[] depts) returns [string, int, int][] {
    return from Emp217 e in emps
        join Dept217 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin217(Emp217[] emps, Dept217[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group217(Emp217[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect217(Emp217[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map217(Emp217[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested217(Emp217[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run217() returns int {
    Emp217[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept217[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map217(emps);
    int mapped = m is error ? 0 : m.length();
    return join217(emps, depts).length() + outerJoin217(emps, depts).length() + group217(emps).length()
        + collect217(emps) + nested217(emps).length() + mapped;
}

type Emp218 record {|
    int id;
    string dept;
    int salary;
|};

type Dept218 record {|
    string name;
    int floor;
|};

function join218(Emp218[] emps, Dept218[] depts) returns [string, int, int][] {
    return from Emp218 e in emps
        join Dept218 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin218(Emp218[] emps, Dept218[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group218(Emp218[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect218(Emp218[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map218(Emp218[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested218(Emp218[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run218() returns int {
    Emp218[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept218[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map218(emps);
    int mapped = m is error ? 0 : m.length();
    return join218(emps, depts).length() + outerJoin218(emps, depts).length() + group218(emps).length()
        + collect218(emps) + nested218(emps).length() + mapped;
}

type Emp219 record {|
    int id;
    string dept;
    int salary;
|};

type Dept219 record {|
    string name;
    int floor;
|};

function join219(Emp219[] emps, Dept219[] depts) returns [string, int, int][] {
    return from Emp219 e in emps
        join Dept219 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin219(Emp219[] emps, Dept219[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group219(Emp219[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect219(Emp219[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map219(Emp219[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested219(Emp219[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run219() returns int {
    Emp219[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept219[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map219(emps);
    int mapped = m is error ? 0 : m.length();
    return join219(emps, depts).length() + outerJoin219(emps, depts).length() + group219(emps).length()
        + collect219(emps) + nested219(emps).length() + mapped;
}

type Emp220 record {|
    int id;
    string dept;
    int salary;
|};

type Dept220 record {|
    string name;
    int floor;
|};

function join220(Emp220[] emps, Dept220[] depts) returns [string, int, int][] {
    return from Emp220 e in emps
        join Dept220 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin220(Emp220[] emps, Dept220[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group220(Emp220[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect220(Emp220[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map220(Emp220[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested220(Emp220[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run220() returns int {
    Emp220[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept220[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map220(emps);
    int mapped = m is error ? 0 : m.length();
    return join220(emps, depts).length() + outerJoin220(emps, depts).length() + group220(emps).length()
        + collect220(emps) + nested220(emps).length() + mapped;
}

type Emp221 record {|
    int id;
    string dept;
    int salary;
|};

type Dept221 record {|
    string name;
    int floor;
|};

function join221(Emp221[] emps, Dept221[] depts) returns [string, int, int][] {
    return from Emp221 e in emps
        join Dept221 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin221(Emp221[] emps, Dept221[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group221(Emp221[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect221(Emp221[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map221(Emp221[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested221(Emp221[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run221() returns int {
    Emp221[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept221[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map221(emps);
    int mapped = m is error ? 0 : m.length();
    return join221(emps, depts).length() + outerJoin221(emps, depts).length() + group221(emps).length()
        + collect221(emps) + nested221(emps).length() + mapped;
}

type Emp222 record {|
    int id;
    string dept;
    int salary;
|};

type Dept222 record {|
    string name;
    int floor;
|};

function join222(Emp222[] emps, Dept222[] depts) returns [string, int, int][] {
    return from Emp222 e in emps
        join Dept222 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin222(Emp222[] emps, Dept222[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group222(Emp222[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect222(Emp222[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map222(Emp222[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested222(Emp222[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run222() returns int {
    Emp222[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept222[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map222(emps);
    int mapped = m is error ? 0 : m.length();
    return join222(emps, depts).length() + outerJoin222(emps, depts).length() + group222(emps).length()
        + collect222(emps) + nested222(emps).length() + mapped;
}

type Emp223 record {|
    int id;
    string dept;
    int salary;
|};

type Dept223 record {|
    string name;
    int floor;
|};

function join223(Emp223[] emps, Dept223[] depts) returns [string, int, int][] {
    return from Emp223 e in emps
        join Dept223 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin223(Emp223[] emps, Dept223[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group223(Emp223[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect223(Emp223[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map223(Emp223[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested223(Emp223[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run223() returns int {
    Emp223[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept223[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map223(emps);
    int mapped = m is error ? 0 : m.length();
    return join223(emps, depts).length() + outerJoin223(emps, depts).length() + group223(emps).length()
        + collect223(emps) + nested223(emps).length() + mapped;
}

type Emp224 record {|
    int id;
    string dept;
    int salary;
|};

type Dept224 record {|
    string name;
    int floor;
|};

function join224(Emp224[] emps, Dept224[] depts) returns [string, int, int][] {
    return from Emp224 e in emps
        join Dept224 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin224(Emp224[] emps, Dept224[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group224(Emp224[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect224(Emp224[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map224(Emp224[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested224(Emp224[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run224() returns int {
    Emp224[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept224[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map224(emps);
    int mapped = m is error ? 0 : m.length();
    return join224(emps, depts).length() + outerJoin224(emps, depts).length() + group224(emps).length()
        + collect224(emps) + nested224(emps).length() + mapped;
}

type Emp225 record {|
    int id;
    string dept;
    int salary;
|};

type Dept225 record {|
    string name;
    int floor;
|};

function join225(Emp225[] emps, Dept225[] depts) returns [string, int, int][] {
    return from Emp225 e in emps
        join Dept225 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin225(Emp225[] emps, Dept225[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group225(Emp225[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect225(Emp225[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map225(Emp225[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested225(Emp225[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run225() returns int {
    Emp225[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept225[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map225(emps);
    int mapped = m is error ? 0 : m.length();
    return join225(emps, depts).length() + outerJoin225(emps, depts).length() + group225(emps).length()
        + collect225(emps) + nested225(emps).length() + mapped;
}

type Emp226 record {|
    int id;
    string dept;
    int salary;
|};

type Dept226 record {|
    string name;
    int floor;
|};

function join226(Emp226[] emps, Dept226[] depts) returns [string, int, int][] {
    return from Emp226 e in emps
        join Dept226 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin226(Emp226[] emps, Dept226[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group226(Emp226[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect226(Emp226[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map226(Emp226[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested226(Emp226[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run226() returns int {
    Emp226[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept226[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map226(emps);
    int mapped = m is error ? 0 : m.length();
    return join226(emps, depts).length() + outerJoin226(emps, depts).length() + group226(emps).length()
        + collect226(emps) + nested226(emps).length() + mapped;
}

type Emp227 record {|
    int id;
    string dept;
    int salary;
|};

type Dept227 record {|
    string name;
    int floor;
|};

function join227(Emp227[] emps, Dept227[] depts) returns [string, int, int][] {
    return from Emp227 e in emps
        join Dept227 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin227(Emp227[] emps, Dept227[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group227(Emp227[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect227(Emp227[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map227(Emp227[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested227(Emp227[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run227() returns int {
    Emp227[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept227[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map227(emps);
    int mapped = m is error ? 0 : m.length();
    return join227(emps, depts).length() + outerJoin227(emps, depts).length() + group227(emps).length()
        + collect227(emps) + nested227(emps).length() + mapped;
}

type Emp228 record {|
    int id;
    string dept;
    int salary;
|};

type Dept228 record {|
    string name;
    int floor;
|};

function join228(Emp228[] emps, Dept228[] depts) returns [string, int, int][] {
    return from Emp228 e in emps
        join Dept228 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin228(Emp228[] emps, Dept228[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group228(Emp228[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect228(Emp228[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map228(Emp228[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested228(Emp228[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run228() returns int {
    Emp228[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept228[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map228(emps);
    int mapped = m is error ? 0 : m.length();
    return join228(emps, depts).length() + outerJoin228(emps, depts).length() + group228(emps).length()
        + collect228(emps) + nested228(emps).length() + mapped;
}

type Emp229 record {|
    int id;
    string dept;
    int salary;
|};

type Dept229 record {|
    string name;
    int floor;
|};

function join229(Emp229[] emps, Dept229[] depts) returns [string, int, int][] {
    return from Emp229 e in emps
        join Dept229 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin229(Emp229[] emps, Dept229[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group229(Emp229[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect229(Emp229[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map229(Emp229[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested229(Emp229[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run229() returns int {
    Emp229[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept229[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map229(emps);
    int mapped = m is error ? 0 : m.length();
    return join229(emps, depts).length() + outerJoin229(emps, depts).length() + group229(emps).length()
        + collect229(emps) + nested229(emps).length() + mapped;
}

type Emp230 record {|
    int id;
    string dept;
    int salary;
|};

type Dept230 record {|
    string name;
    int floor;
|};

function join230(Emp230[] emps, Dept230[] depts) returns [string, int, int][] {
    return from Emp230 e in emps
        join Dept230 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin230(Emp230[] emps, Dept230[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group230(Emp230[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect230(Emp230[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map230(Emp230[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested230(Emp230[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run230() returns int {
    Emp230[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept230[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map230(emps);
    int mapped = m is error ? 0 : m.length();
    return join230(emps, depts).length() + outerJoin230(emps, depts).length() + group230(emps).length()
        + collect230(emps) + nested230(emps).length() + mapped;
}

type Emp231 record {|
    int id;
    string dept;
    int salary;
|};

type Dept231 record {|
    string name;
    int floor;
|};

function join231(Emp231[] emps, Dept231[] depts) returns [string, int, int][] {
    return from Emp231 e in emps
        join Dept231 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin231(Emp231[] emps, Dept231[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group231(Emp231[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect231(Emp231[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map231(Emp231[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested231(Emp231[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run231() returns int {
    Emp231[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept231[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map231(emps);
    int mapped = m is error ? 0 : m.length();
    return join231(emps, depts).length() + outerJoin231(emps, depts).length() + group231(emps).length()
        + collect231(emps) + nested231(emps).length() + mapped;
}

type Emp232 record {|
    int id;
    string dept;
    int salary;
|};

type Dept232 record {|
    string name;
    int floor;
|};

function join232(Emp232[] emps, Dept232[] depts) returns [string, int, int][] {
    return from Emp232 e in emps
        join Dept232 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin232(Emp232[] emps, Dept232[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group232(Emp232[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect232(Emp232[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map232(Emp232[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested232(Emp232[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run232() returns int {
    Emp232[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept232[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map232(emps);
    int mapped = m is error ? 0 : m.length();
    return join232(emps, depts).length() + outerJoin232(emps, depts).length() + group232(emps).length()
        + collect232(emps) + nested232(emps).length() + mapped;
}

type Emp233 record {|
    int id;
    string dept;
    int salary;
|};

type Dept233 record {|
    string name;
    int floor;
|};

function join233(Emp233[] emps, Dept233[] depts) returns [string, int, int][] {
    return from Emp233 e in emps
        join Dept233 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin233(Emp233[] emps, Dept233[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group233(Emp233[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect233(Emp233[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map233(Emp233[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested233(Emp233[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run233() returns int {
    Emp233[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept233[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map233(emps);
    int mapped = m is error ? 0 : m.length();
    return join233(emps, depts).length() + outerJoin233(emps, depts).length() + group233(emps).length()
        + collect233(emps) + nested233(emps).length() + mapped;
}

type Emp234 record {|
    int id;
    string dept;
    int salary;
|};

type Dept234 record {|
    string name;
    int floor;
|};

function join234(Emp234[] emps, Dept234[] depts) returns [string, int, int][] {
    return from Emp234 e in emps
        join Dept234 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin234(Emp234[] emps, Dept234[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group234(Emp234[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect234(Emp234[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map234(Emp234[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested234(Emp234[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run234() returns int {
    Emp234[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept234[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map234(emps);
    int mapped = m is error ? 0 : m.length();
    return join234(emps, depts).length() + outerJoin234(emps, depts).length() + group234(emps).length()
        + collect234(emps) + nested234(emps).length() + mapped;
}

type Emp235 record {|
    int id;
    string dept;
    int salary;
|};

type Dept235 record {|
    string name;
    int floor;
|};

function join235(Emp235[] emps, Dept235[] depts) returns [string, int, int][] {
    return from Emp235 e in emps
        join Dept235 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin235(Emp235[] emps, Dept235[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group235(Emp235[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect235(Emp235[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map235(Emp235[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested235(Emp235[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run235() returns int {
    Emp235[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept235[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map235(emps);
    int mapped = m is error ? 0 : m.length();
    return join235(emps, depts).length() + outerJoin235(emps, depts).length() + group235(emps).length()
        + collect235(emps) + nested235(emps).length() + mapped;
}

type Emp236 record {|
    int id;
    string dept;
    int salary;
|};

type Dept236 record {|
    string name;
    int floor;
|};

function join236(Emp236[] emps, Dept236[] depts) returns [string, int, int][] {
    return from Emp236 e in emps
        join Dept236 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin236(Emp236[] emps, Dept236[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group236(Emp236[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect236(Emp236[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map236(Emp236[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested236(Emp236[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run236() returns int {
    Emp236[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept236[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map236(emps);
    int mapped = m is error ? 0 : m.length();
    return join236(emps, depts).length() + outerJoin236(emps, depts).length() + group236(emps).length()
        + collect236(emps) + nested236(emps).length() + mapped;
}

type Emp237 record {|
    int id;
    string dept;
    int salary;
|};

type Dept237 record {|
    string name;
    int floor;
|};

function join237(Emp237[] emps, Dept237[] depts) returns [string, int, int][] {
    return from Emp237 e in emps
        join Dept237 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin237(Emp237[] emps, Dept237[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group237(Emp237[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect237(Emp237[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map237(Emp237[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested237(Emp237[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run237() returns int {
    Emp237[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept237[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map237(emps);
    int mapped = m is error ? 0 : m.length();
    return join237(emps, depts).length() + outerJoin237(emps, depts).length() + group237(emps).length()
        + collect237(emps) + nested237(emps).length() + mapped;
}

type Emp238 record {|
    int id;
    string dept;
    int salary;
|};

type Dept238 record {|
    string name;
    int floor;
|};

function join238(Emp238[] emps, Dept238[] depts) returns [string, int, int][] {
    return from Emp238 e in emps
        join Dept238 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin238(Emp238[] emps, Dept238[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group238(Emp238[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect238(Emp238[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map238(Emp238[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested238(Emp238[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run238() returns int {
    Emp238[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept238[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map238(emps);
    int mapped = m is error ? 0 : m.length();
    return join238(emps, depts).length() + outerJoin238(emps, depts).length() + group238(emps).length()
        + collect238(emps) + nested238(emps).length() + mapped;
}

type Emp239 record {|
    int id;
    string dept;
    int salary;
|};

type Dept239 record {|
    string name;
    int floor;
|};

function join239(Emp239[] emps, Dept239[] depts) returns [string, int, int][] {
    return from Emp239 e in emps
        join Dept239 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin239(Emp239[] emps, Dept239[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group239(Emp239[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect239(Emp239[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map239(Emp239[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested239(Emp239[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run239() returns int {
    Emp239[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept239[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map239(emps);
    int mapped = m is error ? 0 : m.length();
    return join239(emps, depts).length() + outerJoin239(emps, depts).length() + group239(emps).length()
        + collect239(emps) + nested239(emps).length() + mapped;
}

type Emp240 record {|
    int id;
    string dept;
    int salary;
|};

type Dept240 record {|
    string name;
    int floor;
|};

function join240(Emp240[] emps, Dept240[] depts) returns [string, int, int][] {
    return from Emp240 e in emps
        join Dept240 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin240(Emp240[] emps, Dept240[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group240(Emp240[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect240(Emp240[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map240(Emp240[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested240(Emp240[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run240() returns int {
    Emp240[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept240[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map240(emps);
    int mapped = m is error ? 0 : m.length();
    return join240(emps, depts).length() + outerJoin240(emps, depts).length() + group240(emps).length()
        + collect240(emps) + nested240(emps).length() + mapped;
}

type Emp241 record {|
    int id;
    string dept;
    int salary;
|};

type Dept241 record {|
    string name;
    int floor;
|};

function join241(Emp241[] emps, Dept241[] depts) returns [string, int, int][] {
    return from Emp241 e in emps
        join Dept241 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin241(Emp241[] emps, Dept241[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group241(Emp241[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect241(Emp241[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map241(Emp241[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested241(Emp241[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run241() returns int {
    Emp241[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept241[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map241(emps);
    int mapped = m is error ? 0 : m.length();
    return join241(emps, depts).length() + outerJoin241(emps, depts).length() + group241(emps).length()
        + collect241(emps) + nested241(emps).length() + mapped;
}

type Emp242 record {|
    int id;
    string dept;
    int salary;
|};

type Dept242 record {|
    string name;
    int floor;
|};

function join242(Emp242[] emps, Dept242[] depts) returns [string, int, int][] {
    return from Emp242 e in emps
        join Dept242 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin242(Emp242[] emps, Dept242[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group242(Emp242[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect242(Emp242[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map242(Emp242[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested242(Emp242[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run242() returns int {
    Emp242[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept242[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map242(emps);
    int mapped = m is error ? 0 : m.length();
    return join242(emps, depts).length() + outerJoin242(emps, depts).length() + group242(emps).length()
        + collect242(emps) + nested242(emps).length() + mapped;
}

type Emp243 record {|
    int id;
    string dept;
    int salary;
|};

type Dept243 record {|
    string name;
    int floor;
|};

function join243(Emp243[] emps, Dept243[] depts) returns [string, int, int][] {
    return from Emp243 e in emps
        join Dept243 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin243(Emp243[] emps, Dept243[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group243(Emp243[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect243(Emp243[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map243(Emp243[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested243(Emp243[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run243() returns int {
    Emp243[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept243[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map243(emps);
    int mapped = m is error ? 0 : m.length();
    return join243(emps, depts).length() + outerJoin243(emps, depts).length() + group243(emps).length()
        + collect243(emps) + nested243(emps).length() + mapped;
}

type Emp244 record {|
    int id;
    string dept;
    int salary;
|};

type Dept244 record {|
    string name;
    int floor;
|};

function join244(Emp244[] emps, Dept244[] depts) returns [string, int, int][] {
    return from Emp244 e in emps
        join Dept244 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin244(Emp244[] emps, Dept244[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group244(Emp244[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect244(Emp244[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map244(Emp244[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested244(Emp244[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run244() returns int {
    Emp244[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept244[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map244(emps);
    int mapped = m is error ? 0 : m.length();
    return join244(emps, depts).length() + outerJoin244(emps, depts).length() + group244(emps).length()
        + collect244(emps) + nested244(emps).length() + mapped;
}

type Emp245 record {|
    int id;
    string dept;
    int salary;
|};

type Dept245 record {|
    string name;
    int floor;
|};

function join245(Emp245[] emps, Dept245[] depts) returns [string, int, int][] {
    return from Emp245 e in emps
        join Dept245 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin245(Emp245[] emps, Dept245[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group245(Emp245[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect245(Emp245[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map245(Emp245[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested245(Emp245[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run245() returns int {
    Emp245[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept245[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map245(emps);
    int mapped = m is error ? 0 : m.length();
    return join245(emps, depts).length() + outerJoin245(emps, depts).length() + group245(emps).length()
        + collect245(emps) + nested245(emps).length() + mapped;
}

type Emp246 record {|
    int id;
    string dept;
    int salary;
|};

type Dept246 record {|
    string name;
    int floor;
|};

function join246(Emp246[] emps, Dept246[] depts) returns [string, int, int][] {
    return from Emp246 e in emps
        join Dept246 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin246(Emp246[] emps, Dept246[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group246(Emp246[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect246(Emp246[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map246(Emp246[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested246(Emp246[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run246() returns int {
    Emp246[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept246[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map246(emps);
    int mapped = m is error ? 0 : m.length();
    return join246(emps, depts).length() + outerJoin246(emps, depts).length() + group246(emps).length()
        + collect246(emps) + nested246(emps).length() + mapped;
}

type Emp247 record {|
    int id;
    string dept;
    int salary;
|};

type Dept247 record {|
    string name;
    int floor;
|};

function join247(Emp247[] emps, Dept247[] depts) returns [string, int, int][] {
    return from Emp247 e in emps
        join Dept247 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin247(Emp247[] emps, Dept247[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group247(Emp247[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect247(Emp247[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map247(Emp247[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested247(Emp247[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run247() returns int {
    Emp247[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept247[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map247(emps);
    int mapped = m is error ? 0 : m.length();
    return join247(emps, depts).length() + outerJoin247(emps, depts).length() + group247(emps).length()
        + collect247(emps) + nested247(emps).length() + mapped;
}

type Emp248 record {|
    int id;
    string dept;
    int salary;
|};

type Dept248 record {|
    string name;
    int floor;
|};

function join248(Emp248[] emps, Dept248[] depts) returns [string, int, int][] {
    return from Emp248 e in emps
        join Dept248 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin248(Emp248[] emps, Dept248[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group248(Emp248[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect248(Emp248[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map248(Emp248[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested248(Emp248[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run248() returns int {
    Emp248[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept248[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map248(emps);
    int mapped = m is error ? 0 : m.length();
    return join248(emps, depts).length() + outerJoin248(emps, depts).length() + group248(emps).length()
        + collect248(emps) + nested248(emps).length() + mapped;
}

type Emp249 record {|
    int id;
    string dept;
    int salary;
|};

type Dept249 record {|
    string name;
    int floor;
|};

function join249(Emp249[] emps, Dept249[] depts) returns [string, int, int][] {
    return from Emp249 e in emps
        join Dept249 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin249(Emp249[] emps, Dept249[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group249(Emp249[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect249(Emp249[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map249(Emp249[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested249(Emp249[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run249() returns int {
    Emp249[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept249[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map249(emps);
    int mapped = m is error ? 0 : m.length();
    return join249(emps, depts).length() + outerJoin249(emps, depts).length() + group249(emps).length()
        + collect249(emps) + nested249(emps).length() + mapped;
}

type Emp250 record {|
    int id;
    string dept;
    int salary;
|};

type Dept250 record {|
    string name;
    int floor;
|};

function join250(Emp250[] emps, Dept250[] depts) returns [string, int, int][] {
    return from Emp250 e in emps
        join Dept250 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin250(Emp250[] emps, Dept250[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group250(Emp250[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect250(Emp250[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map250(Emp250[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested250(Emp250[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run250() returns int {
    Emp250[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept250[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map250(emps);
    int mapped = m is error ? 0 : m.length();
    return join250(emps, depts).length() + outerJoin250(emps, depts).length() + group250(emps).length()
        + collect250(emps) + nested250(emps).length() + mapped;
}

type Emp251 record {|
    int id;
    string dept;
    int salary;
|};

type Dept251 record {|
    string name;
    int floor;
|};

function join251(Emp251[] emps, Dept251[] depts) returns [string, int, int][] {
    return from Emp251 e in emps
        join Dept251 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin251(Emp251[] emps, Dept251[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group251(Emp251[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect251(Emp251[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map251(Emp251[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested251(Emp251[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run251() returns int {
    Emp251[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept251[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map251(emps);
    int mapped = m is error ? 0 : m.length();
    return join251(emps, depts).length() + outerJoin251(emps, depts).length() + group251(emps).length()
        + collect251(emps) + nested251(emps).length() + mapped;
}

type Emp252 record {|
    int id;
    string dept;
    int salary;
|};

type Dept252 record {|
    string name;
    int floor;
|};

function join252(Emp252[] emps, Dept252[] depts) returns [string, int, int][] {
    return from Emp252 e in emps
        join Dept252 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin252(Emp252[] emps, Dept252[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group252(Emp252[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect252(Emp252[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map252(Emp252[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested252(Emp252[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run252() returns int {
    Emp252[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept252[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map252(emps);
    int mapped = m is error ? 0 : m.length();
    return join252(emps, depts).length() + outerJoin252(emps, depts).length() + group252(emps).length()
        + collect252(emps) + nested252(emps).length() + mapped;
}

type Emp253 record {|
    int id;
    string dept;
    int salary;
|};

type Dept253 record {|
    string name;
    int floor;
|};

function join253(Emp253[] emps, Dept253[] depts) returns [string, int, int][] {
    return from Emp253 e in emps
        join Dept253 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin253(Emp253[] emps, Dept253[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group253(Emp253[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect253(Emp253[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map253(Emp253[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested253(Emp253[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run253() returns int {
    Emp253[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept253[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map253(emps);
    int mapped = m is error ? 0 : m.length();
    return join253(emps, depts).length() + outerJoin253(emps, depts).length() + group253(emps).length()
        + collect253(emps) + nested253(emps).length() + mapped;
}

type Emp254 record {|
    int id;
    string dept;
    int salary;
|};

type Dept254 record {|
    string name;
    int floor;
|};

function join254(Emp254[] emps, Dept254[] depts) returns [string, int, int][] {
    return from Emp254 e in emps
        join Dept254 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin254(Emp254[] emps, Dept254[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group254(Emp254[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect254(Emp254[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map254(Emp254[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested254(Emp254[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run254() returns int {
    Emp254[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept254[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map254(emps);
    int mapped = m is error ? 0 : m.length();
    return join254(emps, depts).length() + outerJoin254(emps, depts).length() + group254(emps).length()
        + collect254(emps) + nested254(emps).length() + mapped;
}

type Emp255 record {|
    int id;
    string dept;
    int salary;
|};

type Dept255 record {|
    string name;
    int floor;
|};

function join255(Emp255[] emps, Dept255[] depts) returns [string, int, int][] {
    return from Emp255 e in emps
        join Dept255 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin255(Emp255[] emps, Dept255[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group255(Emp255[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect255(Emp255[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map255(Emp255[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested255(Emp255[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run255() returns int {
    Emp255[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept255[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map255(emps);
    int mapped = m is error ? 0 : m.length();
    return join255(emps, depts).length() + outerJoin255(emps, depts).length() + group255(emps).length()
        + collect255(emps) + nested255(emps).length() + mapped;
}

type Emp256 record {|
    int id;
    string dept;
    int salary;
|};

type Dept256 record {|
    string name;
    int floor;
|};

function join256(Emp256[] emps, Dept256[] depts) returns [string, int, int][] {
    return from Emp256 e in emps
        join Dept256 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin256(Emp256[] emps, Dept256[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group256(Emp256[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect256(Emp256[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map256(Emp256[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested256(Emp256[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run256() returns int {
    Emp256[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept256[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map256(emps);
    int mapped = m is error ? 0 : m.length();
    return join256(emps, depts).length() + outerJoin256(emps, depts).length() + group256(emps).length()
        + collect256(emps) + nested256(emps).length() + mapped;
}

type Emp257 record {|
    int id;
    string dept;
    int salary;
|};

type Dept257 record {|
    string name;
    int floor;
|};

function join257(Emp257[] emps, Dept257[] depts) returns [string, int, int][] {
    return from Emp257 e in emps
        join Dept257 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin257(Emp257[] emps, Dept257[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group257(Emp257[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect257(Emp257[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map257(Emp257[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested257(Emp257[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run257() returns int {
    Emp257[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept257[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map257(emps);
    int mapped = m is error ? 0 : m.length();
    return join257(emps, depts).length() + outerJoin257(emps, depts).length() + group257(emps).length()
        + collect257(emps) + nested257(emps).length() + mapped;
}

type Emp258 record {|
    int id;
    string dept;
    int salary;
|};

type Dept258 record {|
    string name;
    int floor;
|};

function join258(Emp258[] emps, Dept258[] depts) returns [string, int, int][] {
    return from Emp258 e in emps
        join Dept258 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin258(Emp258[] emps, Dept258[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group258(Emp258[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect258(Emp258[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map258(Emp258[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested258(Emp258[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run258() returns int {
    Emp258[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept258[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map258(emps);
    int mapped = m is error ? 0 : m.length();
    return join258(emps, depts).length() + outerJoin258(emps, depts).length() + group258(emps).length()
        + collect258(emps) + nested258(emps).length() + mapped;
}

type Emp259 record {|
    int id;
    string dept;
    int salary;
|};

type Dept259 record {|
    string name;
    int floor;
|};

function join259(Emp259[] emps, Dept259[] depts) returns [string, int, int][] {
    return from Emp259 e in emps
        join Dept259 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin259(Emp259[] emps, Dept259[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group259(Emp259[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect259(Emp259[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map259(Emp259[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested259(Emp259[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run259() returns int {
    Emp259[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept259[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map259(emps);
    int mapped = m is error ? 0 : m.length();
    return join259(emps, depts).length() + outerJoin259(emps, depts).length() + group259(emps).length()
        + collect259(emps) + nested259(emps).length() + mapped;
}

type Emp260 record {|
    int id;
    string dept;
    int salary;
|};

type Dept260 record {|
    string name;
    int floor;
|};

function join260(Emp260[] emps, Dept260[] depts) returns [string, int, int][] {
    return from Emp260 e in emps
        join Dept260 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin260(Emp260[] emps, Dept260[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group260(Emp260[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect260(Emp260[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map260(Emp260[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested260(Emp260[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run260() returns int {
    Emp260[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept260[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map260(emps);
    int mapped = m is error ? 0 : m.length();
    return join260(emps, depts).length() + outerJoin260(emps, depts).length() + group260(emps).length()
        + collect260(emps) + nested260(emps).length() + mapped;
}

type Emp261 record {|
    int id;
    string dept;
    int salary;
|};

type Dept261 record {|
    string name;
    int floor;
|};

function join261(Emp261[] emps, Dept261[] depts) returns [string, int, int][] {
    return from Emp261 e in emps
        join Dept261 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin261(Emp261[] emps, Dept261[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group261(Emp261[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect261(Emp261[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map261(Emp261[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested261(Emp261[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run261() returns int {
    Emp261[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept261[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map261(emps);
    int mapped = m is error ? 0 : m.length();
    return join261(emps, depts).length() + outerJoin261(emps, depts).length() + group261(emps).length()
        + collect261(emps) + nested261(emps).length() + mapped;
}

type Emp262 record {|
    int id;
    string dept;
    int salary;
|};

type Dept262 record {|
    string name;
    int floor;
|};

function join262(Emp262[] emps, Dept262[] depts) returns [string, int, int][] {
    return from Emp262 e in emps
        join Dept262 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin262(Emp262[] emps, Dept262[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group262(Emp262[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect262(Emp262[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map262(Emp262[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested262(Emp262[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run262() returns int {
    Emp262[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept262[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map262(emps);
    int mapped = m is error ? 0 : m.length();
    return join262(emps, depts).length() + outerJoin262(emps, depts).length() + group262(emps).length()
        + collect262(emps) + nested262(emps).length() + mapped;
}

type Emp263 record {|
    int id;
    string dept;
    int salary;
|};

type Dept263 record {|
    string name;
    int floor;
|};

function join263(Emp263[] emps, Dept263[] depts) returns [string, int, int][] {
    return from Emp263 e in emps
        join Dept263 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin263(Emp263[] emps, Dept263[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group263(Emp263[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect263(Emp263[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map263(Emp263[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested263(Emp263[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run263() returns int {
    Emp263[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept263[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map263(emps);
    int mapped = m is error ? 0 : m.length();
    return join263(emps, depts).length() + outerJoin263(emps, depts).length() + group263(emps).length()
        + collect263(emps) + nested263(emps).length() + mapped;
}

type Emp264 record {|
    int id;
    string dept;
    int salary;
|};

type Dept264 record {|
    string name;
    int floor;
|};

function join264(Emp264[] emps, Dept264[] depts) returns [string, int, int][] {
    return from Emp264 e in emps
        join Dept264 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin264(Emp264[] emps, Dept264[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group264(Emp264[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect264(Emp264[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map264(Emp264[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested264(Emp264[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run264() returns int {
    Emp264[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept264[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map264(emps);
    int mapped = m is error ? 0 : m.length();
    return join264(emps, depts).length() + outerJoin264(emps, depts).length() + group264(emps).length()
        + collect264(emps) + nested264(emps).length() + mapped;
}

type Emp265 record {|
    int id;
    string dept;
    int salary;
|};

type Dept265 record {|
    string name;
    int floor;
|};

function join265(Emp265[] emps, Dept265[] depts) returns [string, int, int][] {
    return from Emp265 e in emps
        join Dept265 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin265(Emp265[] emps, Dept265[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group265(Emp265[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect265(Emp265[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map265(Emp265[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested265(Emp265[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run265() returns int {
    Emp265[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept265[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map265(emps);
    int mapped = m is error ? 0 : m.length();
    return join265(emps, depts).length() + outerJoin265(emps, depts).length() + group265(emps).length()
        + collect265(emps) + nested265(emps).length() + mapped;
}

type Emp266 record {|
    int id;
    string dept;
    int salary;
|};

type Dept266 record {|
    string name;
    int floor;
|};

function join266(Emp266[] emps, Dept266[] depts) returns [string, int, int][] {
    return from Emp266 e in emps
        join Dept266 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin266(Emp266[] emps, Dept266[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group266(Emp266[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect266(Emp266[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map266(Emp266[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested266(Emp266[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run266() returns int {
    Emp266[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept266[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map266(emps);
    int mapped = m is error ? 0 : m.length();
    return join266(emps, depts).length() + outerJoin266(emps, depts).length() + group266(emps).length()
        + collect266(emps) + nested266(emps).length() + mapped;
}

type Emp267 record {|
    int id;
    string dept;
    int salary;
|};

type Dept267 record {|
    string name;
    int floor;
|};

function join267(Emp267[] emps, Dept267[] depts) returns [string, int, int][] {
    return from Emp267 e in emps
        join Dept267 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin267(Emp267[] emps, Dept267[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group267(Emp267[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect267(Emp267[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map267(Emp267[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested267(Emp267[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run267() returns int {
    Emp267[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept267[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map267(emps);
    int mapped = m is error ? 0 : m.length();
    return join267(emps, depts).length() + outerJoin267(emps, depts).length() + group267(emps).length()
        + collect267(emps) + nested267(emps).length() + mapped;
}

type Emp268 record {|
    int id;
    string dept;
    int salary;
|};

type Dept268 record {|
    string name;
    int floor;
|};

function join268(Emp268[] emps, Dept268[] depts) returns [string, int, int][] {
    return from Emp268 e in emps
        join Dept268 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin268(Emp268[] emps, Dept268[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group268(Emp268[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect268(Emp268[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map268(Emp268[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested268(Emp268[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run268() returns int {
    Emp268[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept268[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map268(emps);
    int mapped = m is error ? 0 : m.length();
    return join268(emps, depts).length() + outerJoin268(emps, depts).length() + group268(emps).length()
        + collect268(emps) + nested268(emps).length() + mapped;
}

type Emp269 record {|
    int id;
    string dept;
    int salary;
|};

type Dept269 record {|
    string name;
    int floor;
|};

function join269(Emp269[] emps, Dept269[] depts) returns [string, int, int][] {
    return from Emp269 e in emps
        join Dept269 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin269(Emp269[] emps, Dept269[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group269(Emp269[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect269(Emp269[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map269(Emp269[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested269(Emp269[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run269() returns int {
    Emp269[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept269[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map269(emps);
    int mapped = m is error ? 0 : m.length();
    return join269(emps, depts).length() + outerJoin269(emps, depts).length() + group269(emps).length()
        + collect269(emps) + nested269(emps).length() + mapped;
}

type Emp270 record {|
    int id;
    string dept;
    int salary;
|};

type Dept270 record {|
    string name;
    int floor;
|};

function join270(Emp270[] emps, Dept270[] depts) returns [string, int, int][] {
    return from Emp270 e in emps
        join Dept270 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin270(Emp270[] emps, Dept270[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group270(Emp270[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect270(Emp270[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map270(Emp270[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested270(Emp270[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run270() returns int {
    Emp270[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept270[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map270(emps);
    int mapped = m is error ? 0 : m.length();
    return join270(emps, depts).length() + outerJoin270(emps, depts).length() + group270(emps).length()
        + collect270(emps) + nested270(emps).length() + mapped;
}

type Emp271 record {|
    int id;
    string dept;
    int salary;
|};

type Dept271 record {|
    string name;
    int floor;
|};

function join271(Emp271[] emps, Dept271[] depts) returns [string, int, int][] {
    return from Emp271 e in emps
        join Dept271 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin271(Emp271[] emps, Dept271[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group271(Emp271[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect271(Emp271[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map271(Emp271[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested271(Emp271[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run271() returns int {
    Emp271[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept271[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map271(emps);
    int mapped = m is error ? 0 : m.length();
    return join271(emps, depts).length() + outerJoin271(emps, depts).length() + group271(emps).length()
        + collect271(emps) + nested271(emps).length() + mapped;
}

type Emp272 record {|
    int id;
    string dept;
    int salary;
|};

type Dept272 record {|
    string name;
    int floor;
|};

function join272(Emp272[] emps, Dept272[] depts) returns [string, int, int][] {
    return from Emp272 e in emps
        join Dept272 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin272(Emp272[] emps, Dept272[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group272(Emp272[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect272(Emp272[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map272(Emp272[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested272(Emp272[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run272() returns int {
    Emp272[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept272[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map272(emps);
    int mapped = m is error ? 0 : m.length();
    return join272(emps, depts).length() + outerJoin272(emps, depts).length() + group272(emps).length()
        + collect272(emps) + nested272(emps).length() + mapped;
}

type Emp273 record {|
    int id;
    string dept;
    int salary;
|};

type Dept273 record {|
    string name;
    int floor;
|};

function join273(Emp273[] emps, Dept273[] depts) returns [string, int, int][] {
    return from Emp273 e in emps
        join Dept273 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin273(Emp273[] emps, Dept273[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group273(Emp273[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect273(Emp273[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map273(Emp273[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested273(Emp273[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run273() returns int {
    Emp273[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept273[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map273(emps);
    int mapped = m is error ? 0 : m.length();
    return join273(emps, depts).length() + outerJoin273(emps, depts).length() + group273(emps).length()
        + collect273(emps) + nested273(emps).length() + mapped;
}

type Emp274 record {|
    int id;
    string dept;
    int salary;
|};

type Dept274 record {|
    string name;
    int floor;
|};

function join274(Emp274[] emps, Dept274[] depts) returns [string, int, int][] {
    return from Emp274 e in emps
        join Dept274 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin274(Emp274[] emps, Dept274[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group274(Emp274[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect274(Emp274[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map274(Emp274[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested274(Emp274[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run274() returns int {
    Emp274[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept274[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map274(emps);
    int mapped = m is error ? 0 : m.length();
    return join274(emps, depts).length() + outerJoin274(emps, depts).length() + group274(emps).length()
        + collect274(emps) + nested274(emps).length() + mapped;
}

type Emp275 record {|
    int id;
    string dept;
    int salary;
|};

type Dept275 record {|
    string name;
    int floor;
|};

function join275(Emp275[] emps, Dept275[] depts) returns [string, int, int][] {
    return from Emp275 e in emps
        join Dept275 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin275(Emp275[] emps, Dept275[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group275(Emp275[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect275(Emp275[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map275(Emp275[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested275(Emp275[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run275() returns int {
    Emp275[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept275[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map275(emps);
    int mapped = m is error ? 0 : m.length();
    return join275(emps, depts).length() + outerJoin275(emps, depts).length() + group275(emps).length()
        + collect275(emps) + nested275(emps).length() + mapped;
}

type Emp276 record {|
    int id;
    string dept;
    int salary;
|};

type Dept276 record {|
    string name;
    int floor;
|};

function join276(Emp276[] emps, Dept276[] depts) returns [string, int, int][] {
    return from Emp276 e in emps
        join Dept276 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin276(Emp276[] emps, Dept276[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group276(Emp276[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect276(Emp276[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map276(Emp276[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested276(Emp276[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run276() returns int {
    Emp276[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept276[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map276(emps);
    int mapped = m is error ? 0 : m.length();
    return join276(emps, depts).length() + outerJoin276(emps, depts).length() + group276(emps).length()
        + collect276(emps) + nested276(emps).length() + mapped;
}

type Emp277 record {|
    int id;
    string dept;
    int salary;
|};

type Dept277 record {|
    string name;
    int floor;
|};

function join277(Emp277[] emps, Dept277[] depts) returns [string, int, int][] {
    return from Emp277 e in emps
        join Dept277 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin277(Emp277[] emps, Dept277[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group277(Emp277[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect277(Emp277[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map277(Emp277[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested277(Emp277[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run277() returns int {
    Emp277[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept277[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map277(emps);
    int mapped = m is error ? 0 : m.length();
    return join277(emps, depts).length() + outerJoin277(emps, depts).length() + group277(emps).length()
        + collect277(emps) + nested277(emps).length() + mapped;
}

type Emp278 record {|
    int id;
    string dept;
    int salary;
|};

type Dept278 record {|
    string name;
    int floor;
|};

function join278(Emp278[] emps, Dept278[] depts) returns [string, int, int][] {
    return from Emp278 e in emps
        join Dept278 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin278(Emp278[] emps, Dept278[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group278(Emp278[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect278(Emp278[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map278(Emp278[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested278(Emp278[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run278() returns int {
    Emp278[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept278[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map278(emps);
    int mapped = m is error ? 0 : m.length();
    return join278(emps, depts).length() + outerJoin278(emps, depts).length() + group278(emps).length()
        + collect278(emps) + nested278(emps).length() + mapped;
}

type Emp279 record {|
    int id;
    string dept;
    int salary;
|};

type Dept279 record {|
    string name;
    int floor;
|};

function join279(Emp279[] emps, Dept279[] depts) returns [string, int, int][] {
    return from Emp279 e in emps
        join Dept279 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin279(Emp279[] emps, Dept279[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group279(Emp279[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect279(Emp279[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map279(Emp279[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested279(Emp279[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run279() returns int {
    Emp279[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept279[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map279(emps);
    int mapped = m is error ? 0 : m.length();
    return join279(emps, depts).length() + outerJoin279(emps, depts).length() + group279(emps).length()
        + collect279(emps) + nested279(emps).length() + mapped;
}

type Emp280 record {|
    int id;
    string dept;
    int salary;
|};

type Dept280 record {|
    string name;
    int floor;
|};

function join280(Emp280[] emps, Dept280[] depts) returns [string, int, int][] {
    return from Emp280 e in emps
        join Dept280 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin280(Emp280[] emps, Dept280[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group280(Emp280[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect280(Emp280[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map280(Emp280[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested280(Emp280[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run280() returns int {
    Emp280[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept280[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map280(emps);
    int mapped = m is error ? 0 : m.length();
    return join280(emps, depts).length() + outerJoin280(emps, depts).length() + group280(emps).length()
        + collect280(emps) + nested280(emps).length() + mapped;
}

type Emp281 record {|
    int id;
    string dept;
    int salary;
|};

type Dept281 record {|
    string name;
    int floor;
|};

function join281(Emp281[] emps, Dept281[] depts) returns [string, int, int][] {
    return from Emp281 e in emps
        join Dept281 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin281(Emp281[] emps, Dept281[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group281(Emp281[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect281(Emp281[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map281(Emp281[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested281(Emp281[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run281() returns int {
    Emp281[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept281[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map281(emps);
    int mapped = m is error ? 0 : m.length();
    return join281(emps, depts).length() + outerJoin281(emps, depts).length() + group281(emps).length()
        + collect281(emps) + nested281(emps).length() + mapped;
}

type Emp282 record {|
    int id;
    string dept;
    int salary;
|};

type Dept282 record {|
    string name;
    int floor;
|};

function join282(Emp282[] emps, Dept282[] depts) returns [string, int, int][] {
    return from Emp282 e in emps
        join Dept282 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin282(Emp282[] emps, Dept282[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group282(Emp282[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect282(Emp282[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map282(Emp282[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested282(Emp282[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run282() returns int {
    Emp282[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept282[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map282(emps);
    int mapped = m is error ? 0 : m.length();
    return join282(emps, depts).length() + outerJoin282(emps, depts).length() + group282(emps).length()
        + collect282(emps) + nested282(emps).length() + mapped;
}

type Emp283 record {|
    int id;
    string dept;
    int salary;
|};

type Dept283 record {|
    string name;
    int floor;
|};

function join283(Emp283[] emps, Dept283[] depts) returns [string, int, int][] {
    return from Emp283 e in emps
        join Dept283 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin283(Emp283[] emps, Dept283[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group283(Emp283[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect283(Emp283[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map283(Emp283[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested283(Emp283[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run283() returns int {
    Emp283[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept283[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map283(emps);
    int mapped = m is error ? 0 : m.length();
    return join283(emps, depts).length() + outerJoin283(emps, depts).length() + group283(emps).length()
        + collect283(emps) + nested283(emps).length() + mapped;
}

type Emp284 record {|
    int id;
    string dept;
    int salary;
|};

type Dept284 record {|
    string name;
    int floor;
|};

function join284(Emp284[] emps, Dept284[] depts) returns [string, int, int][] {
    return from Emp284 e in emps
        join Dept284 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin284(Emp284[] emps, Dept284[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group284(Emp284[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect284(Emp284[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map284(Emp284[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested284(Emp284[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run284() returns int {
    Emp284[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept284[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map284(emps);
    int mapped = m is error ? 0 : m.length();
    return join284(emps, depts).length() + outerJoin284(emps, depts).length() + group284(emps).length()
        + collect284(emps) + nested284(emps).length() + mapped;
}

type Emp285 record {|
    int id;
    string dept;
    int salary;
|};

type Dept285 record {|
    string name;
    int floor;
|};

function join285(Emp285[] emps, Dept285[] depts) returns [string, int, int][] {
    return from Emp285 e in emps
        join Dept285 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin285(Emp285[] emps, Dept285[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group285(Emp285[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect285(Emp285[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map285(Emp285[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested285(Emp285[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run285() returns int {
    Emp285[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept285[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map285(emps);
    int mapped = m is error ? 0 : m.length();
    return join285(emps, depts).length() + outerJoin285(emps, depts).length() + group285(emps).length()
        + collect285(emps) + nested285(emps).length() + mapped;
}

type Emp286 record {|
    int id;
    string dept;
    int salary;
|};

type Dept286 record {|
    string name;
    int floor;
|};

function join286(Emp286[] emps, Dept286[] depts) returns [string, int, int][] {
    return from Emp286 e in emps
        join Dept286 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin286(Emp286[] emps, Dept286[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group286(Emp286[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect286(Emp286[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map286(Emp286[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested286(Emp286[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run286() returns int {
    Emp286[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept286[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map286(emps);
    int mapped = m is error ? 0 : m.length();
    return join286(emps, depts).length() + outerJoin286(emps, depts).length() + group286(emps).length()
        + collect286(emps) + nested286(emps).length() + mapped;
}

type Emp287 record {|
    int id;
    string dept;
    int salary;
|};

type Dept287 record {|
    string name;
    int floor;
|};

function join287(Emp287[] emps, Dept287[] depts) returns [string, int, int][] {
    return from Emp287 e in emps
        join Dept287 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin287(Emp287[] emps, Dept287[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group287(Emp287[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect287(Emp287[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map287(Emp287[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested287(Emp287[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run287() returns int {
    Emp287[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept287[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map287(emps);
    int mapped = m is error ? 0 : m.length();
    return join287(emps, depts).length() + outerJoin287(emps, depts).length() + group287(emps).length()
        + collect287(emps) + nested287(emps).length() + mapped;
}

type Emp288 record {|
    int id;
    string dept;
    int salary;
|};

type Dept288 record {|
    string name;
    int floor;
|};

function join288(Emp288[] emps, Dept288[] depts) returns [string, int, int][] {
    return from Emp288 e in emps
        join Dept288 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin288(Emp288[] emps, Dept288[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group288(Emp288[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect288(Emp288[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map288(Emp288[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested288(Emp288[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run288() returns int {
    Emp288[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept288[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map288(emps);
    int mapped = m is error ? 0 : m.length();
    return join288(emps, depts).length() + outerJoin288(emps, depts).length() + group288(emps).length()
        + collect288(emps) + nested288(emps).length() + mapped;
}

type Emp289 record {|
    int id;
    string dept;
    int salary;
|};

type Dept289 record {|
    string name;
    int floor;
|};

function join289(Emp289[] emps, Dept289[] depts) returns [string, int, int][] {
    return from Emp289 e in emps
        join Dept289 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin289(Emp289[] emps, Dept289[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group289(Emp289[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect289(Emp289[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map289(Emp289[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested289(Emp289[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run289() returns int {
    Emp289[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept289[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map289(emps);
    int mapped = m is error ? 0 : m.length();
    return join289(emps, depts).length() + outerJoin289(emps, depts).length() + group289(emps).length()
        + collect289(emps) + nested289(emps).length() + mapped;
}

type Emp290 record {|
    int id;
    string dept;
    int salary;
|};

type Dept290 record {|
    string name;
    int floor;
|};

function join290(Emp290[] emps, Dept290[] depts) returns [string, int, int][] {
    return from Emp290 e in emps
        join Dept290 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin290(Emp290[] emps, Dept290[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group290(Emp290[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect290(Emp290[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map290(Emp290[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested290(Emp290[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run290() returns int {
    Emp290[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept290[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map290(emps);
    int mapped = m is error ? 0 : m.length();
    return join290(emps, depts).length() + outerJoin290(emps, depts).length() + group290(emps).length()
        + collect290(emps) + nested290(emps).length() + mapped;
}

type Emp291 record {|
    int id;
    string dept;
    int salary;
|};

type Dept291 record {|
    string name;
    int floor;
|};

function join291(Emp291[] emps, Dept291[] depts) returns [string, int, int][] {
    return from Emp291 e in emps
        join Dept291 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin291(Emp291[] emps, Dept291[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group291(Emp291[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect291(Emp291[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map291(Emp291[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested291(Emp291[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run291() returns int {
    Emp291[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept291[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map291(emps);
    int mapped = m is error ? 0 : m.length();
    return join291(emps, depts).length() + outerJoin291(emps, depts).length() + group291(emps).length()
        + collect291(emps) + nested291(emps).length() + mapped;
}

type Emp292 record {|
    int id;
    string dept;
    int salary;
|};

type Dept292 record {|
    string name;
    int floor;
|};

function join292(Emp292[] emps, Dept292[] depts) returns [string, int, int][] {
    return from Emp292 e in emps
        join Dept292 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin292(Emp292[] emps, Dept292[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group292(Emp292[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect292(Emp292[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map292(Emp292[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested292(Emp292[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run292() returns int {
    Emp292[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept292[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map292(emps);
    int mapped = m is error ? 0 : m.length();
    return join292(emps, depts).length() + outerJoin292(emps, depts).length() + group292(emps).length()
        + collect292(emps) + nested292(emps).length() + mapped;
}

type Emp293 record {|
    int id;
    string dept;
    int salary;
|};

type Dept293 record {|
    string name;
    int floor;
|};

function join293(Emp293[] emps, Dept293[] depts) returns [string, int, int][] {
    return from Emp293 e in emps
        join Dept293 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin293(Emp293[] emps, Dept293[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group293(Emp293[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect293(Emp293[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map293(Emp293[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested293(Emp293[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run293() returns int {
    Emp293[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept293[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map293(emps);
    int mapped = m is error ? 0 : m.length();
    return join293(emps, depts).length() + outerJoin293(emps, depts).length() + group293(emps).length()
        + collect293(emps) + nested293(emps).length() + mapped;
}

type Emp294 record {|
    int id;
    string dept;
    int salary;
|};

type Dept294 record {|
    string name;
    int floor;
|};

function join294(Emp294[] emps, Dept294[] depts) returns [string, int, int][] {
    return from Emp294 e in emps
        join Dept294 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin294(Emp294[] emps, Dept294[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group294(Emp294[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect294(Emp294[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map294(Emp294[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested294(Emp294[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run294() returns int {
    Emp294[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept294[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map294(emps);
    int mapped = m is error ? 0 : m.length();
    return join294(emps, depts).length() + outerJoin294(emps, depts).length() + group294(emps).length()
        + collect294(emps) + nested294(emps).length() + mapped;
}

type Emp295 record {|
    int id;
    string dept;
    int salary;
|};

type Dept295 record {|
    string name;
    int floor;
|};

function join295(Emp295[] emps, Dept295[] depts) returns [string, int, int][] {
    return from Emp295 e in emps
        join Dept295 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin295(Emp295[] emps, Dept295[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group295(Emp295[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect295(Emp295[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map295(Emp295[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested295(Emp295[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run295() returns int {
    Emp295[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept295[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map295(emps);
    int mapped = m is error ? 0 : m.length();
    return join295(emps, depts).length() + outerJoin295(emps, depts).length() + group295(emps).length()
        + collect295(emps) + nested295(emps).length() + mapped;
}

type Emp296 record {|
    int id;
    string dept;
    int salary;
|};

type Dept296 record {|
    string name;
    int floor;
|};

function join296(Emp296[] emps, Dept296[] depts) returns [string, int, int][] {
    return from Emp296 e in emps
        join Dept296 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin296(Emp296[] emps, Dept296[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group296(Emp296[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect296(Emp296[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map296(Emp296[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested296(Emp296[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run296() returns int {
    Emp296[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept296[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map296(emps);
    int mapped = m is error ? 0 : m.length();
    return join296(emps, depts).length() + outerJoin296(emps, depts).length() + group296(emps).length()
        + collect296(emps) + nested296(emps).length() + mapped;
}

type Emp297 record {|
    int id;
    string dept;
    int salary;
|};

type Dept297 record {|
    string name;
    int floor;
|};

function join297(Emp297[] emps, Dept297[] depts) returns [string, int, int][] {
    return from Emp297 e in emps
        join Dept297 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin297(Emp297[] emps, Dept297[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group297(Emp297[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect297(Emp297[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map297(Emp297[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested297(Emp297[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run297() returns int {
    Emp297[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept297[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map297(emps);
    int mapped = m is error ? 0 : m.length();
    return join297(emps, depts).length() + outerJoin297(emps, depts).length() + group297(emps).length()
        + collect297(emps) + nested297(emps).length() + mapped;
}

type Emp298 record {|
    int id;
    string dept;
    int salary;
|};

type Dept298 record {|
    string name;
    int floor;
|};

function join298(Emp298[] emps, Dept298[] depts) returns [string, int, int][] {
    return from Emp298 e in emps
        join Dept298 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin298(Emp298[] emps, Dept298[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group298(Emp298[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect298(Emp298[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map298(Emp298[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested298(Emp298[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run298() returns int {
    Emp298[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept298[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map298(emps);
    int mapped = m is error ? 0 : m.length();
    return join298(emps, depts).length() + outerJoin298(emps, depts).length() + group298(emps).length()
        + collect298(emps) + nested298(emps).length() + mapped;
}

type Emp299 record {|
    int id;
    string dept;
    int salary;
|};

type Dept299 record {|
    string name;
    int floor;
|};

function join299(Emp299[] emps, Dept299[] depts) returns [string, int, int][] {
    return from Emp299 e in emps
        join Dept299 d in depts on e.dept equals d.name
        let int bonus = e.salary / 10
        where e.salary > 1000
        order by e.salary descending
        limit 50
        select [e.dept, d.floor, e.salary + bonus];
}

function outerJoin299(Emp299[] emps, Dept299[] depts) returns int[] {
    return from var e in emps
        outer join var d in depts on e.dept equals d.name
        select d is () ? 0 : d.floor;
}

function group299(Emp299[] emps) returns [string, int][] {
    return from var e in emps
        let int salary = e.salary
        group by string dept = e.dept
        select [dept, [salary].length()];
}

function collect299(Emp299[] emps) returns int {
    return from var e in emps
        let int id = e.id
        collect [id].length();
}

function map299(Emp299[] emps) returns map<int>|error {
    return map from var e in emps
        select [e.dept, e.salary]
        on conflict error("duplicate");
}

function nested299(Emp299[] emps) returns int[][] {
    return from var e in emps
        select from var f in emps
            where f.id > e.id
            select f.id;
}

function run299() returns int {
    Emp299[] emps = [{id: 0, dept: "a", salary: 1001}, {id: 1, dept: "b", salary: 2000}];
    Dept299[] depts = [{name: "a", floor: 1}];
    map<int>|error m = map299(emps);
    int mapped = m is error ? 0 : m.length();
    return join299(emps, depts).length() + outerJoin299(emps, depts).length() + group299(emps).length()
        + collect299(emps) + nested299(emps).length() + mapped;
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

public function main() {
    int total = 0;
    total += chunk0();
    total += chunk1();
    total += chunk2();
    io:println(total);
}
