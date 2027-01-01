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

type Named object {
    function name() returns string;
};

isolated int total = 0;

// A worker or lambda that uses a narrowed self follows the same final-field and
// lock rules as one that uses self.
isolated class Box {
    private int n = 1;
    final int m = 1;

    function inWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            self.m = 2; // @error final field
            self.m += 2; // @error final field
            self.n = 3; // @error mutable field outside lock
            lock {
                total = self.n; // @error second restricted variable
            }
            return self.n; // @error mutable field outside lock
        }
        return wait w;
    }

    function inLambda() returns int {
        if self is Named {
            return 0;
        }
        function () returns int f = function() returns int {
            self.m = 2; // @error final field
            self.m += 2; // @error final field
            self.n = 3; // @error mutable field outside lock
            lock {
                total = self.n; // @error second restricted variable
            }
            return self.n; // @error mutable field outside lock
        };
        return f();
    }

    function narrowedInside() returns int {
        worker w returns int {
            if self is Named {
                return 0;
            }
            function () returns int f = function() returns int {
                self.m = 2; // @error final field
                return self.n; // @error mutable field outside lock
            };
            return f() + self.n; // @error mutable field outside lock
        }
        return wait w;
    }
}

class Open {
    int n = 1;
    final int m = 1;

    function inWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            self.m = 2; // @error final field
            self.n = 3;
            return self.n;
        }
        return wait w;
    }
}

public function main() {
    Box b = new;
    io:println(b.inWorker() + b.inLambda() + b.narrowedInside());
    Open o = new;
    io:println(o.inWorker());
}
