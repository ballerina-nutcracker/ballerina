// Copyright (c) 2027, WSO2 LLC. (http://www.wso2.com).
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
type Nested Alias[];
type Alias Missing;

function make() returns Missing {
    panic error("unreachable");
}
function use(Missing p, int q, function (Missing) returns int g) returns int {
    Missing m = 1;
    Missing[] n = [];
    Missing|int o = 2;
    Alias alias = 3;
    Nested nested = [];
    record {Missing value;} box = {value: 4};
    any declared = 5;
    int count = 6;

}
