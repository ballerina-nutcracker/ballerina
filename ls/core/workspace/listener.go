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

// ProjectListener records project changes without waiting for compilation or output.
// Calls run without workspace locks held.
type ProjectListener interface {
	ProjectRegistered(root string)
	ProjectUpdated(root string, generation uint64)
	ProjectEvicted(root string)
	ProjectKindTransitioned(oldRoot, newRoot string)
}

// SetListener installs the single project listener before the workspace is used.
func (s *ProjectService) SetListener(listener ProjectListener) { s.listener = listener }
