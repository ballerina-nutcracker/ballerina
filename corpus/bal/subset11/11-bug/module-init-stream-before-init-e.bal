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

import ballerina/io;

final int value;

class Gen {
    public isolated function next() returns record {| int value; |}? {
        return {value: value};
    }
}

class LineGen {
    public isolated function next() returns record {| string value; |}|error? {
        return {value: value.toString()};
    }
}

final Gen gen = new;
final stream<string, error?> lines = new (new LineGen());

function init() returns error? {
    check io:fileWriteLinesFromStream("out.txt", lines); // @error
    stream<int> s = new (gen); // @error
    record {| int value; |}? r = s.next(); // @error
    io:println(r);
    var close = function (stream<int> t) {
        error? e = t.close(); // @error
        io:println(e);
    };
    value = 5;
    close(s);
}

public function main() {
    io:println(value);
}
