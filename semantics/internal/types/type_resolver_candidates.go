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

package types

import (
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

type candidateOutcome uint8

const (
	candidateNone candidateOutcome = iota
	candidateOne
	candidateAmbiguous
	// candidateUnsupported means no candidate survived and a trial reported an unimplemented error.
	candidateUnsupported
)

// selectCandidate runs trial once per candidate, each on a fresh trial resolver forked from t, and returns the only
// candidate whose trial succeeded. A trial resolves the expression's operands against its candidate without committing
// anything except the XML step lowering (see resolveXMLStepExpr), so the caller resolves them again, for real, against
// the selected candidate.
func selectCandidate[C any](t typeResolver, candidates []C, trial func(typeResolver, C) bool) (C, candidateOutcome) {
	var selected C
	if len(candidates) < 2 {
		t.internalError("candidate selection requires at least two candidates", diagnostics.Location{})
		return selected, candidateNone
	}
	context := t.resolutionContext()
	var survivors []C
	reported := false
	for _, candidate := range candidates {
		tt := newTrial(t)
		defaultMark := len(context.defaults)
		if trial(tt, candidate) {
			survivors = append(survivors, candidate)
		}
		// Drop the default bodies the trial collected.
		context.defaults = context.defaults[:defaultMark]
		reported = reported || tt.reported
	}
	switch {
	case len(survivors) == 1:
		return survivors[0], candidateOne
	case len(survivors) > 1:
		return selected, candidateAmbiguous
	case reported:
		return selected, candidateUnsupported
	default:
		return selected, candidateNone
	}
}
