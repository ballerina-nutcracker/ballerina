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

    function init() {
        worker A {
            self.show(); // @error
        }
        self.y = 0;
        self.show(); // @error
        function () f = self.show; // @error
        io:println(self); // @error
        report(self); // @error
        var g = function () {
            self.show(); // @error
        };
        self.x = 5;
        f();
        g();
    }

    function show() {
        io:println(self.x, " ", self.y);
    }
}

type Named object {
    string name;
};

class Labelled {
    *Named;
    int size;

    function init() {
        self.size = 1;
        self.show(); // @error
        self.name = "a";
        self.show();
    }

    function show() {
        io:println(self.name.length());
    }
}

function report(Point p) {
    p.show();
}

public function main() {
    Labelled l = new;
    l.show();
    Point p = new;
    p.show();
}
