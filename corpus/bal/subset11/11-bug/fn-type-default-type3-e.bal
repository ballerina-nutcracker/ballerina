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
    function (int x = "a") f; // @error incompatible default value for parameter 'x'
|};

type N function (function (int x = "a") f); // @error incompatible default value for parameter 'x'

type O object {
    function (int x = "a") f; // @error incompatible default value for parameter 'x'
    function m(function (int x = "a") f); // @error incompatible default value for parameter 'x'
};

class C {
    function (int x = "a")? f = (); // @error incompatible default value for parameter 'x'
}

function apply(function (int x = "a") f) { // @error incompatible default value for parameter 'x'
    var _ = f;
}

function make() returns (function (int x = "a"))? { // @error incompatible default value for parameter 'x'
    return ();
}

public function main() {
    any v = 1;
    function (int x = "a")? f = (); // @error incompatible default value for parameter 'x'
    boolean b = v is function (int x = "a"); // @error incompatible default value for parameter 'x'
    var g = function (function (int x = "a") h) { // @error incompatible default value for parameter 'x'
        var _ = h;
    };
    var _ = [f, b, g];
}
