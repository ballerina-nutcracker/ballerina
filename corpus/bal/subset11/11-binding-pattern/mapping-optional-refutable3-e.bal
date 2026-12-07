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

type P record {|
    int[] a?;
    int? b?;
|};

public function main() {
    P p = {};
    // b may be absent, which makes the pattern refutable, whatever the order of the fields
    var {a, b} = p; // @error
    var {b: c, a: d} = p; // @error
    _ = [a, b, c, d];
}
