// Copyright (c) 2027, WSO2 LLC. (http://www.wso2.com).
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
Holder holder = new;
FieldClass fieldValue = new;
MethodClass methodValue = new;
Plain plainValue = new;

class Holder {
    MethodClass|int held = 1;
}

class FieldClass {
    Missing f = 1;
    int g = 1;

    function put(Missing a) {

    }
}

class MethodClass {
    function put(Missing a) {}
}

class InitClass {
    function init(Missing a) {}
}

client class RemoteClass {
    remote function send() returns Missing {
        panic error("unreachable");
    }
}

class Plain {
    int g = 1;
}
