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

function stop() returns never {
    panic error("stop");
}

function use(never value) {
    use(value);
}

public never [_, ...r] = stop(); // @error

var [_, ...moduleRest] = stop(); // @error

function typedDecls() {
    never [] = stop(); // @error
    never [a, [b]] = stop(); // @error
    use(a);
    use(b);
    never [_, ...s] = stop(); // @error
    use(s);
}

function inferredDecls() {
    var [_] = stop(); // @error
    var [c, _] = stop(); // @error
    use(c);
    var [_, ...t] = stop(); // @error
    use(t);
}

public function main() {
    use(moduleRest);
}
