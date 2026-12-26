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

class A {
    isolated function get() returns int {
        return 1;
    }
}

class B {
    isolated function get() returns int {
        return 2;
    }
}

class C {
    final isolated function () returns int get = isolated function () returns int {
        return 3;
    };
}

function run(isolated function () returns int f) returns int {
    return f();
}

public function main() {
    A a = new;
    _ = run(a.get); // @error
    A|B ab = new A();
    _ = run(ab.get); // @error
    A|C ac = new C();
    _ = run(ac.get); // @error
}
