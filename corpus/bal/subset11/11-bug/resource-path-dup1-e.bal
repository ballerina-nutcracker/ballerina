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

// A path parameter whose type is a single string denotes the same path as that literal (§5.6.3.5).
type LiteralAndParam client object { // @error
    resource function get a() returns int;
    resource function get ["a" x]() returns int;
};

// Quoted and plain identifiers name the same path.
type QuotedAndPlain client object { // @error
    resource function get 'foo() returns int;
    resource function get foo() returns int;
};

type A client object {
    resource function get foo() returns string;
};

type B client object {
    resource function get foo() returns int;
};

// The same path from two inclusions with different types must be overridden.
type AB client object { // @error
    *A;
    *B;
};

public function main() {
}
