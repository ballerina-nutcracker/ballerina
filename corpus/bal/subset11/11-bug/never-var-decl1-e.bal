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

public never moduleTyped = stop(); // @error

var moduleInferred = stop(); // @error

never _ = stop(); // @error

function stop() returns never {
    panic error("stop");
}

function use(never value) {
    use(value);
}

function typedDecls() {
    never _ = stop(); // @error
    never x = stop(); // @error
    use(x);
    final never y = stop(); // @error
    use(y);
}

function inferredDecls() returns error? {
    var _ = stop(); // @error
    var x = stop(); // @error
    use(x);
    final var y = stop(); // @error
    use(y);
    var z = check error("z"); // @error
    use(z);
}

function inWorker() {
    worker w {
        never x = stop(); // @error
        use(x);
    }
}

function fromParam(never p) {
    never _ = p; // @error
    var x = p; // @error
    use(x);
}

public function main() {
    use(moduleInferred);
}
