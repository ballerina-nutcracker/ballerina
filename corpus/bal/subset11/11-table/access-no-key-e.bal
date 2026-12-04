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

type R record {|
    readonly int id;
    string name;
|};

// Key values are plain data, so the key constraint of table<R> is anydata and a
// key expression that is not anydata is rejected (spec 5.4.3, 6.11).
function lookup(table<R> t, function () f) returns R? {
    return t[f]; // @error
}

public function main() {
}
