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

// Configured lists, maps, xml and tables are readonly, so mutating them panics.
// lang.table has no mutating functions yet, so the table case mutates a row.

import ballerina/io;

configurable int[] ports = ?;
configurable map<int> limits = ?;
configurable xml:Element elem = ?;
configurable table<Row> key(id) rows = ?;

type Row record {|
    readonly int id;
    string name;
|};

public function main() {
    any x = ports;
    if x is int[] {
        error? e = trap x.push(2);
        io:println(e is error, " ", x); // @output true [1]
    }
    any y = limits;
    if y is map<int> {
        error? e = trap setMember(y);
        io:println(e is error, " ", y); // @output true {"a":1}
    }
    any z = elem;
    if z is xml:Element {
        error? e = trap z.setName("f");
        io:println(e is error, " ", z); // @output true <e/>
    }
    any w = rows;
    io:println(w is readonly); // @output true
    if w is table<Row> key(id) {
        foreach Row r in w {
            any v = r;
            if v is Row {
                error? e = trap setName(v);
                io:println(e is error, " ", w); // @output true [{"id":1,"name":"a"}]
            }
        }
    }
}

function setMember(map<int> m) {
    m["z"] = 9;
}

function setName(Row r) {
    r.name = "z";
}
