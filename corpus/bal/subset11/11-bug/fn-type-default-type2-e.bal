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

const NAME = "a";

function name() returns string {
    return "a";
}

type F1 function (int x = ()); // @error incompatible default value for parameter 'x'

type F2 function (int x = name()); // @error incompatible default value for parameter 'x'

type F3 function (int x = NAME); // @error incompatible default value for parameter 'x'

type F4 function (byte x = 256); // @error incompatible default value for parameter 'x'

type F5 function (int? x = "a"); // @error incompatible default value for parameter 'x'

type F6 function (int x, string y = x, int... rest); // @error incompatible default value for parameter 'y'

type F7 isolated function (int x = "a"); // @error incompatible default value for parameter 'x'

public function main() {
}
