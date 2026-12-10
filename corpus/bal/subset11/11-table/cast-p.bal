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

// A cast to a table type the value's inherent type does not belong to panics
// (spec 6.29).
public function main() {
    table<R> key(id) a = table [{id: 1, name: "x"}];
    anydata x = a;
    table<R> key<string> b = <table<R> key<string>>x; // @panic
    _ = b;
}
