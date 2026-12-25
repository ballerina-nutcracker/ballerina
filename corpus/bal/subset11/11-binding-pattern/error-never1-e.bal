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

public never error(moduleMessage) = stop(); // @error

var error(inferredMessage) = stop(); // @error

function typedDecls() {
    never error(_) = stop(); // @error
    never error(m, c, a = d) = stop(); // @error
    _ = m;
    _ = c is error;
    use(d);
}

function inferredDecls() {
    var error(_) = stop(); // @error
    var error(n, code = [_, {e}]) = stop(); // @error
    _ = n;
    use(e);
}

public function main() {
    _ = inferredMessage;
}
