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

package workspace

type recordingListener struct {
	registered   func(string)
	updated      func(string, uint64)
	evicted      func(string)
	transitioned func(string, string)
}

func (l recordingListener) ProjectRegistered(root string) {
	if l.registered != nil {
		l.registered(root)
	}
}
func (l recordingListener) ProjectUpdated(root string, gen uint64) {
	if l.updated != nil {
		l.updated(root, gen)
	}
}
func (l recordingListener) ProjectEvicted(root string) {
	if l.evicted != nil {
		l.evicted(root)
	}
}
func (l recordingListener) ProjectKindTransitioned(oldRoot, newRoot string) {
	if l.transitioned != nil {
		l.transitioned(oldRoot, newRoot)
	}
}
