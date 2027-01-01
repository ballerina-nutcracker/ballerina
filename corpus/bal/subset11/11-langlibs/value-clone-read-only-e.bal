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

import ballerina/lang.value;

class Counter {
    int n = 0;
}

// cloneReadOnly is defined only for Cloneable values (spec 5.9.2).
public function main() {
    int[] arr = [1];
    int[] & readonly ok = value:cloneReadOnly(arr);
    _ = ok;

    any a = 1;
    _ = a.cloneReadOnly(); // @error any is not a subtype of Cloneable

    Counter c = new;
    _ = c.cloneReadOnly(); // @error object values have no cloneReadOnly method

    var strm = arr.toStream();
    _ = value:cloneReadOnly(strm); // @error stream is not a subtype of Cloneable

    _ = value:cloneReadOnly(); // @error missing required argument
    _ = value:cloneReadOnly(arr, arr); // @error too many arguments
}
