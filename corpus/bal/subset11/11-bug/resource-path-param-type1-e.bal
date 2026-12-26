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
    int a;
|};

type Id int;

// Path parameter types must be subtypes of int|string|float|boolean|decimal.
type T client object {
    resource function get a/[R r]() returns int; // @error
    resource function get b/[int? x]() returns int; // @error
    resource function get c/[anydata x]() returns int; // @error
    resource function get d/[int[] xs]() returns int; // @error
    resource function get e/[()|Id x]() returns int; // @error
    resource function get f/[R... rs]() returns int; // @error
    resource function get g/[byte b]/[int|string... rest]() returns int;
};

client class C {
    resource function get a/[map<int> m]() returns int { // @error
        return 1;
    }

    resource function get b/[json... js]() returns int { // @error
        return 2;
    }
}

service class S {
    resource function get a/[xml x]() returns int { // @error
        return 1;
    }
}

public function main() {
}
