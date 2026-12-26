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

type Info record {|
    int[] list;
    map<int[]> nested = {};
|};

type Defaulted record {|
    int[] given;
    int[] list = [5];
|};

type Markup record {|
    xml content;
|};

annotation Info info on type, class;
annotation Defaulted defaulted on type;
annotation Markup markup on type;

int[] mut = [1, 2];
readonly & int[] fixed = [7];

@info {list: mut}
type A int;

@info {list: mut, nested: {a: mut, b: [mut.length()]}}
type Nested record {|
    int x;
|};

@info {list: mut}
class C {
}

@info {list: fixed}
type Fixed int;

@defaulted {given: mut}
type D int;

// A constant expression that is evaluated at runtime.
@markup {content: xml `<a>b</a>`}
type M int;

public function main() {
    mut.push(3);

    Info? a = A.@info;
    io:println(a); // @output {"list":[1,2],"nested":{}}
    io:println(a is readonly); // @output true
    if a is Info {
        io:println(a.list is readonly); // @output true
    }
    io:println(a === A.@info); // @output true

    Info? n = Nested.@info;
    io:println(n); // @output {"list":[1,2],"nested":{"a":[1,2],"b":[2]}}
    io:println(n is readonly); // @output true
    if n is Info {
        // ImmutableClone preserves the sharing within one annotation value.
        io:println(n.list === n.nested["a"]); // @output true
    }

    Info? c = C.@info;
    io:println(c); // @output {"list":[1,2],"nested":{}}
    io:println(c is readonly); // @output true

    Info? f = Fixed.@info;
    io:println(f is readonly); // @output true
    if f is Info {
        // An immutable value is not copied.
        io:println(f.list === fixed); // @output true
    }

    Defaulted? d = D.@defaulted;
    io:println(d); // @output {"given":[1,2],"list":[5]}
    io:println(d is readonly); // @output true
    if d is Defaulted {
        io:println(d.list is readonly); // @output true
    }

    Markup? m = M.@markup;
    io:println(m is readonly); // @output true

    // The variable the annotations were evaluated from stays mutable.
    io:println(mut); // @output [1,2,3]
}
