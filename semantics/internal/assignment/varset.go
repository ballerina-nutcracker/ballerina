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

package assignment

import (
	"slices"

	"github.com/ballerina-nutcracker/ballerina/model"
)

// varSet is a set of definitely assigned variables, the VSet of the proof. Every set of the rules holds all but
// finitely many variables, so it is held as the variables that are missing from it. The zero value is the universal
// set. A varSet is never modified: each operation returns a new one.
type varSet struct {
	missing []model.SymbolRef // without duplicates
}

func (s varSet) contains(v model.SymbolRef) bool {
	return !slices.Contains(s.missing, v)
}

func (s varSet) union(vs ...model.SymbolRef) varSet {
	if !slices.ContainsFunc(s.missing, func(v model.SymbolRef) bool { return slices.Contains(vs, v) }) {
		return s
	}
	var missing []model.SymbolRef
	for _, v := range s.missing {
		if !slices.Contains(vs, v) {
			missing = append(missing, v)
		}
	}
	return varSet{missing: missing}
}

func (s varSet) minus(vs ...model.SymbolRef) varSet {
	missing := slices.Clip(s.missing)
	for _, v := range vs {
		if !slices.Contains(missing, v) {
			missing = append(missing, v)
		}
	}
	return varSet{missing: missing}
}

func (s varSet) intersect(o varSet) varSet {
	if len(s.missing) == 0 || slices.Equal(s.missing, o.missing) {
		return o
	}
	return s.minus(o.missing...)
}
