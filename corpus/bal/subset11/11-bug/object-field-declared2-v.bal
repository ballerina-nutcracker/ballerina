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

type TagInt object {
    public int tag;
};

type TagStr object {
    public string tag;
    public int s;
};

type TagStrOnly object {
    public string tag;
};

type WithMethod object {
    public string tag;
    public function m() returns int;
};

class StrTagged {
    public string tag = "b";
    public int s = 7;
}

// The TagInt & TagStrOnly alternative is empty, so every object in x declares s.
function fromIntersection((TagInt|TagStr) & TagStrOnly x) returns int {
    return x.s;
}

class MethodTagged {
    public string tag = "c";

    public function m() returns int {
        return 5;
    }
}

// The TagInt & TagStrOnly alternative is empty, so x.m is the method value of WithMethod.
function methodFromIntersection((WithMethod|TagInt) & TagStrOnly x) returns int {
    var g = x.m;
    return g();
}

public function main() {
    io:println(fromIntersection(new StrTagged())); // @output 7
    io:println(methodFromIntersection(new MethodTagged())); // @output 5
}
