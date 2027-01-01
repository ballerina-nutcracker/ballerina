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

class Point {
    int x;
    int y;
    int z = 9;

    function init(boolean b) {
        io:println(self.z); // @output 9
        self.z = 3;
        if b {
            self.x = 1;
        } else {
            self.x = 2;
        }
        self.y = self.x + self.z;
        self.show(); // @output 1 4
        function () f = self.show;
        f(); // @output 1 4
        report(self); // @output 3
    }

    function show() {
        io:println(self.x, " ", self.y);
    }
}

function report(Point p) {
    io:println(p.z);
}

type Named object {
    string name;
};

class Labelled {
    *Named;
    int size;

    function init() {
        self.name = "abc";
        self.size = self.name.length();
    }
}

class Defaulted {
    int x;
    int z = 9;

    function init(boolean b) {
        if b {
            self.z = 3;
        }
        self.x = self.z;
        var f = function () returns int => self.z;
        self.x += f();
    }
}

class Resettable {
    int x;

    function init() {
        var reset = function () {
            self.x = 0;
        };
        self.x = 5;
        reset();
    }
}

class Assigning {
    int x;
    int y;

    function init(boolean b) {
        var assign = function () {
            if b {
                self.x = 1;
            } else {
                self.x = 2;
            }
            io:println(self.x); // @output 1
            self.y = self.x + 1;
            self.show(); // @output 1 2
        };
        self.x = 5;
        self.y = 6;
        assign();
    }

    function show() {
        io:println(self.x, " ", self.y);
    }
}

public function main() {
    Point p = new (true);
    Assigning a = new (true);
    p.show(); // @output 1 4
    Labelled l = new;
    io:println(l.size); // @output 3
    Resettable r = new;
    io:println(r.x); // @output 0
    a.show(); // @output 1 2
    Defaulted d = new (false);
    io:println(d.x); // @output 18
}
