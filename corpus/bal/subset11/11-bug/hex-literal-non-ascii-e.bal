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

// Ł (U+0141), š (U+0161), İ (U+0130) and 🙁 (U+1F641) are not hex digits, but their low bytes are
// the ASCII hex digits A, a, 0 and A.

public function main() {
    int _ = 0x1Ł; // @error
    int _ = 0xŁ; // @error
    int _ = 0x1š; // @error
    int _ = 0x1İ; // @error
    int _ = 0x1🙁; // @error
    float _ = 0x1Łp1; // @error
    float _ = 0x1.8Ł; // @error
    float _ = 0x1.8Łp1; // @error
}
