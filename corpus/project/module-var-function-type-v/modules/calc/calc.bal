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

public type ReturnedFunction function (int returnedArg = 10) returns int;

public class CalculatorImpl {
    public function add(int x, int y = 5) returns int => x + y;
}

public function getFunction(int outerArg = 1) returns ReturnedFunction {
    int _ = outerArg;
    return function (int implementationArg) returns int => implementationArg;
}
