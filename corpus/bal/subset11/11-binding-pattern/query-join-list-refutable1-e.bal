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
    [int, int][] xs = [[1, 2]];
    int[][] ys = [[1, 2]];
    int[] r = from var x in xs
        join var [a, b] in ys on x[0] equals a // @error
        select b;
    int[] s = from var x in xs
        outer join var [c, d] in ys on x[0] equals c // @error
        select d ?: 0;
    _ = [r, s];
}
