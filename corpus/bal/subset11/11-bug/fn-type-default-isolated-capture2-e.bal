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

function test(any v, int n, int[] nums) returns boolean {
    final int m = 1;
    final int[] others = [1];
    boolean b1 = v is isolated function (int x = n, int y = m);
    boolean b2 = v is isolated function (int[] x = nums); // @error invalid capture of mutable variable
    boolean b3 = v is isolated function (int[] x = others); // @error invalid capture of mutable variable
    return b1 || b2 || b3;
}

public function main() {
    var _ = test(1, 1, []);
}
