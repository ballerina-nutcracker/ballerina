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
    if x is int {
        from int i in [1, 2] do {
            int k = x;
            _ = k + i;
            x = "a"; // @error x is narrowed before the query action
        };
    }

    int|string z = 1;
    if z is int {
        error? result = from int i in [1, 2] do {
            if i == 2 {
                z = "b"; // @error z is narrowed before the query action
            }
        };
        boolean _ = result is ();
    }

    int|string a = 1;
    from int i in [1, 2] where a is int order by i do {
        _ = a + i;
        a = "d"; // @error order by does not run the where clause again for each frame
    };

    int|string b = 1;
    from int i in [1, 2] where b is int from int j in [1, 2] do {
        _ = b + i + j;
        b = "e"; // @error the second from does not run the where clause again for each frame
    };

    int|string c = 1;
    from int i in [1, 2] where c is int join int j in [1, 2] on i equals j do {
        _ = c + i + j;
        c = "f"; // @error join does not run the where clause again for each frame
    };

    int|string d = 1;
    from int i in [1, 2] where d is int group by i do {
        _ = d + i;
        d = "g"; // @error group by does not run the where clause again for each frame
    };

    int|string v = 1;
    if v is int {
        foreach int n in [1, 2] {
            from int i in [n] do {
                _ = i;
                v = "c"; // @error continue carries the assignment to the next foreach iteration
                continue;
            };
        }
    }
}
