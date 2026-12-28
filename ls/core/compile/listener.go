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

package compile

import "github.com/ballerina-nutcracker/ballerina/ls/core/workspace"

// DiagnosticsListener records ready results without waiting for output.
// The result owns its diagnostics independently of the snapshot cache.
// Calls run without compiler locks held.
type DiagnosticsListener interface {
	DiagnosticsReady(result DiagnosticsResult)
	ProjectEvicted(root string)
}

// DiagnosticsResult carries the immutable diagnostics of one accepted generation.
type DiagnosticsResult struct {
	Key         CompilationKey
	Diagnostics map[workspace.DocumentURI][]CompilerDiagnostic
}

// SetListener installs the single diagnostics listener before compilation starts.
func (s *CompilationService) SetListener(listener DiagnosticsListener) { s.listener = listener }

func (s *CompilationService) ProjectRegistered(root string) {
	s.knownRootsMu.Lock()
	s.knownRoots[root] = struct{}{}
	s.knownRootsMu.Unlock()
	s.evictGenState(root)
	s.clearFailedGen(root)
}

func (s *CompilationService) ProjectEvicted(root string) {
	s.knownRootsMu.Lock()
	delete(s.knownRoots, root)
	s.knownRootsMu.Unlock()
	s.store.evictRoot(root)
	s.evictGenState(root)
	s.clearFailedGen(root)
	if s.listener != nil {
		s.listener.ProjectEvicted(root)
	}
}

func (s *CompilationService) ProjectKindTransitioned(oldRoot, newRoot string) {
	s.ProjectEvicted(oldRoot)
	s.ProjectRegistered(newRoot)
}

func (s *CompilationService) ProjectUpdated(root string, generation uint64) {
	s.enqueue(root, generation, false)
}
