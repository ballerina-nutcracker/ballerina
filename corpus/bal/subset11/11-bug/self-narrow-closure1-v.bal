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

isolated class Counter {
    private int n = 7;

    isolated function next() returns int {
        lock {
            self.n += 1;
            return self.n;
        }
    }
}

// A lock in a worker or lambda can use the fields of a narrowed self. An
// isolated field needs no lock, but a lock may use it.
isolated class Box {
    private int n = 1;
    private map<int> scores = {};
    final int m = 5;
    final Counter c = new;
    final Counter d = new;

    function inWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            lock {
                self.n += self.m;
            }
            lock {
                return self.n;
            }
        }
        return wait w;
    }

    function inLambda() returns int {
        if self is Named {
            return 0;
        }
        function () returns int f = function() returns int {
            lock {
                self.scores["a"] = 3;
                return self.scores.length();
            }
        };
        return f();
    }

    function isolatedField() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            lock {
                total = self.c.next();
            }
            return self.c.next();
        }
        return wait w;
    }

    function lockOneIsolatedInWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            lock {
                return self.c.next();
            }
        }
        return wait w;
    }

    function lockTwoIsolatedInWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            lock {
                return self.c.next() + self.d.next();
            }
        }
        return wait w;
    }

    function lockIsolatedThenMutableInWorker() returns int {
        if self is Named {
            return 0;
        }
        worker w returns int {
            lock {
                int next = self.c.next();
                self.n += next;
                return self.n;
            }
        }
        return wait w;
    }

    function lockOneIsolatedInLambda() returns int {
        if self is Named {
            return 0;
        }
        function () returns int f = function() returns int {
            lock {
                return self.c.next();
            }
        };
        return f();
    }

    function lockTwoIsolatedInLambda() returns int {
        if self is Named {
            return 0;
        }
        function () returns int f = function() returns int {
            lock {
                return self.c.next() + self.d.next();
            }
        };
        return f();
    }

    function lockIsolatedThenMutableInLambda() returns int {
        if self is Named {
            return 0;
        }
        function () returns int f = function() returns int {
            lock {
                int next = self.c.next();
                self.n += next;
                return self.n;
            }
        };
        return f();
    }
}

public isolated function getTotal() returns int {
    lock {
        return total;
    }
}

public function main() {
    Box b = new;
    io:println(b.inWorker()); // @output 6
    io:println(b.inLambda()); // @output 1
    io:println(b.isolatedField()); // @output 9
    io:println(getTotal()); // @output 8
    Box inWorker = new;
    io:println(inWorker.lockOneIsolatedInWorker()); // @output 8
    io:println(inWorker.lockTwoIsolatedInWorker()); // @output 17
    io:println(inWorker.lockIsolatedThenMutableInWorker()); // @output 11
    Box inLambda = new;
    io:println(inLambda.lockOneIsolatedInLambda()); // @output 8
    io:println(inLambda.lockTwoIsolatedInLambda()); // @output 17
    io:println(inLambda.lockIsolatedThenMutableInLambda()); // @output 11
}
