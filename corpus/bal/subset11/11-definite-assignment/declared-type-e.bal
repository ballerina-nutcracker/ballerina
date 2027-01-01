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

public function main() {
    final function (int x = g(0)) returns int g = function (int x) returns int { // @error
        return x;
    };
    _ = g(1);

    int[] ys = from int x in [1]
        let function (int y = h(0)) returns int h = function (int y) returns int { // @error
            return y;
        }
        select h(x);
    _ = ys;

    foreach function (int x = k(0)) returns int k in [g] { // @error
        _ = k(1);
    }
}
