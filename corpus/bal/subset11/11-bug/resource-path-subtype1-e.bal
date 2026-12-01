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

type T client object {
    resource function get a() returns int;
};

type U client object {
    resource function get b() returns int;
};

// Object types with the same accessor but different paths are distinct (#1671).
function differentName(U u) returns T {
    return u; // @error
}

type P client object {
    resource function get [int x]() returns int;
};

type Q client object {
    resource function get [string x]() returns int;
};

function differentParamType(Q q) returns P {
    return q; // @error
}

type ByteParam client object {
    resource function get [byte x]() returns int;
};

// Path parameter types must be the same type; neither direction is a subtype.
function wideToNarrow(P p) returns ByteParam {
    return p; // @error
}

function narrowToWide(ByteParam b) returns P {
    return b; // @error
}

type Literal client object {
    resource function get foo() returns int;
};

type StringParam client object {
    resource function get [string s]() returns int;
};

// A path parameter does not provide a literal path.
function paramToLiteral(StringParam s) returns Literal {
    return s; // @error
}

type Long client object {
    resource function get a/b() returns int;
};

function differentLength(T t) returns Long {
    return t; // @error
}

type AnyCount client object {
    resource function get [int... ids]() returns int;
};

function singleToRest(P p) returns AnyCount {
    return p; // @error
}

function restToSingle(AnyCount a) returns P {
    return a; // @error
}

type Post client object {
    resource function post a() returns int;
};

function differentMethod(T t) returns Post {
    return t; // @error
}

type Display client object {
    resource function get items/[byte id]/[string... rest]() returns int;
};

// The diagnostic shows the resource in source form.
function display(T t) returns Display {
    return t; // @error
}

public function main() {
}
