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
    int|string x = 1;
    (function ())[] fs = [];
    int k = 0;
    if x is int {
        match k {
            0 if save(fs, function() {
                x = "s";
            }) => {
            }
            _ => {
                function () g = fs[0];
                g();
                int y = x; // @error
                _ = y;
            }
        }
    }
}

function save((function ())[] fs, function () f) returns boolean {
    fs.push(f);
    return false;
}
