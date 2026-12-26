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

type T client object {
    resource function get foo() returns int;
};

// An included declaration with a different path is not implemented.
client class OtherPath {
    *T; // @error

    resource function get bar() returns int {
        return 1;
    }
}

// An implementation with the same path must have a subtype of the declared type.
client class WrongReturn {
    *T;

    resource function get foo() returns string { // @error
        return "x";
    }
}
