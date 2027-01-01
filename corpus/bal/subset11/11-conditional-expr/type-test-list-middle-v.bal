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

type Foo int;

type Person record {|
    string name;
    int? age?;
|};

const N = 2;

// A `[` after `is T ?` starts a list constructor when the type test is a condition.
public function main() {
    int|string x = 5;
    int[] arr = [8, 9];
    boolean c = true;

    int[] a = x is int ? [x, 1] : [0, 0];
    io:println(a); // @output [5,1]

    // These list constructors could also be read as array dimensions.
    int[] empty = x is int ? [] : [0];
    io:println(empty); // @output []
    int[] literal = x is int ? [1] : [0];
    io:println(literal); // @output [1]
    int[] hex = x is int ? [0x1F] : [0];
    io:println(hex); // @output [31]
    int[] constant = x is int ? [N] : [0];
    io:println(constant); // @output [2]
    int[] variable = x is int ? [x] : [0];
    io:println(variable); // @output [5]
    string[] qualified = x is int ? [io:APPEND] : [""];
    io:println(qualified); // @output ["APPEND"]

    int[] sum = x is int ? [x + 1] : [0];
    io:println(sum); // @output [6]
    int[] spread = x is int ? [...arr] : [0];
    io:println(spread); // @output [8,9]
    int[][] nestedList = x is int ? [[1], [2]] : [];
    io:println(nestedList); // @output [[1],[2]]

    int[] typeRef = x is Foo ? [1] : [0];
    io:println(typeRef); // @output [1]
    int[] optional = x is int? ? [1] : [0];
    io:println(optional); // @output [1]
    int[] union = x is int|boolean ? [1] : [0];
    io:println(union); // @output [1]
    int[] negated = x !is int ? [1] : [0];
    io:println(negated); // @output [0]

    int member = x is int ? [7][0] : 0;
    io:println(member); // @output 7
    int length = x is int ? [7, 8].length() : 0;
    io:println(length); // @output 2
    int singleLength = x is int ? [7].length() : 0;
    io:println(singleLength); // @output 1
    int mapped = c && x is string|int & readonly ? [7].map(i => i + 1)[0] * 2 : 0;
    io:println(mapped); // @output 16
    int chained = x is string ? [7].length() : x is int ? [8][0] + 1 : 0;
    io:println(chained); // @output 9
    int variableKey = x is int ? [x][x - 5] : 0;
    io:println(variableKey); // @output 5
    Person person = {name: "Ann", age: 30};
    string name = x is int ? [person][0].name + "!" : "";
    io:println(name); // @output Ann!
    int age = x is int ? [person][0]?.age ?: 1 : 0;
    io:println(age); // @output 30

    // The name before the colon is not the prefix of a qualified identifier.
    int nameEnd = x is int ? [7].length() + length : 0;
    io:println(nameEnd); // @output 3
    string fieldEnd = x is string|int ? [person][0].name : "";
    io:println(fieldEnd); // @output Ann
    int? optionalFieldEnd = x is int & readonly ? [person][0]?.age : length;
    io:println(optionalFieldEnd); // @output 30
    boolean logicalEnd = !c || x is int ? [7].length() == 2 || c : false;
    io:println(logicalEnd); // @output true

    xml element = xml `<a><b/></a>`;
    xml step = x is int ? [element][0]/<b> : element;
    io:println(step); // @output <b/>
    int|error trapped = trap x is int ? [7].length() : 0;
    io:println(trapped); // @output 1
    int[][] query = c ? from int i in arr select x is int ? [i] : [0] : [];
    io:println(query); // @output [[8],[9]]
    int[] nestedEnd = c ? !c ? [5] : x is int ? [1] : [0] : [2];
    io:println(nestedEnd); // @output [1]
    int[] nestedNameEnd = c ? x is int ? [7] : arr : [0];
    io:println(nestedNameEnd); // @output [7]
    boolean operandQuery = c ? arr == from int i in arr select x is int ? [i][0] : 0 : false;
    io:println(operandQuery); // @output true
    int condition = x is int ? [7].length() > 0 ? 1 : 2 : 3;
    io:println(condition); // @output 1
    int[] nestedCondition = c ? x is int ? [7].length() > 0 ? x is int ? [7] : arr : arr : arr : arr;
    io:println(nestedCondition); // @output [7]

    int[][][][][][] deep = [[[[[arr]]]]];
    int deepMember = x is int ? [deep][0][0][0][0][0][0][arr.length() - 1] : 0;
    io:println(deepMember); // @output 9

    int[] braced = c ? (x is int ? [1] : [0]) : [2];
    io:println(braced); // @output [1]
    int[] end = !c ? [2] : x is int ? [1] : [0];
    io:println(end); // @output [1]
    int[] middle = c ? x is int ? [1, 2] : [0] : [2];
    io:println(middle); // @output [1,2]
    int[] nested = c ? x is int ? [1] : [0] : [2];
    io:println(nested); // @output [1]
    int[] nestedTwice = c ? c ? x is int ? [1] : [0] : [2] : [3];
    io:println(nestedTwice); // @output [1]
    int nestedLength = c ? x is int ? [7].length() : 0 : 2;
    io:println(nestedLength); // @output 1
    int[][] listMember = c ? [x is int ? [1] : [0]] : [];
    io:println(listMember); // @output [[1]]
    int[][] selected = from int i in arr
        select x is int ? [i] : [0];
    io:println(selected); // @output [[8],[9]]
}
