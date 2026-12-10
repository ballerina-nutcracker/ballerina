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
// @productions byte-array-literal intersection-type-descriptor union-type-descriptor type-test-expr
import ballerina/io;

// The applicable contextually expected type is the list part of the expected
// type, so a mutable mapping member doesn't stop the literal from being
// constructed read-only when that part is a subtype of readonly (spec 6.5).
public function main() {
    (byte[] & readonly)|map<int> x = base16 `AB`;
    io:println(x, " ", x is readonly); // @output [171] true
    (byte[] & readonly)|map<int> y = base64 `AQI=`;
    io:println(y, " ", y is readonly); // @output [1,2] true
    byte[]|(map<int> & readonly) z = base16 `AB`;
    io:println(z, " ", z is readonly); // @output [171] false
}
