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
	"github.com/ballerina-nutcracker/ballerina/common/bitset"
	"github.com/ballerina-nutcracker/ballerina/model"
)

// varSet is a set of definitely assigned variables, the VSet of the proof. Every set of the rules holds all but
// finitely many variables, so it is held as the variables that are missing from it. The zero value is the universal
// set. A varSet is never modified: each operation returns a new one.
type varSet struct {
	missing bitset.BitSet
}

func (s varSet) intersect(o varSet) varSet {
	if s.missing.IsEmpty() {
		return o
	}
	if o.missing.IsEmpty() {
		return s
	}
	missing := s.missing.Clone()
	missing.Or(&o.missing)
	return varSet{missing: missing}
}

// lacksAnyOf reports whether a variable of vars is not in s.
func (s varSet) lacksAnyOf(vars bitset.BitSet) bool {
	return s.missing.Intersects(&vars)
}

// variables assigns the bit positions of variables in the sets of a checker.
type variables struct {
	positions *bitset.Context[model.SymbolRef]
}

func newVariables() variables {
	return variables{positions: bitset.NewContext[model.SymbolRef]()}
}

// extend returns variables that keep the positions of vs, for sets that start from those of vs.
func (vs variables) extend() variables {
	return variables{positions: vs.positions.Extend()}
}

func (vs variables) contains(s varSet, v model.SymbolRef) bool {
	// A variable without a position was never removed from a set.
	pos, ok := vs.positions.Lookup(v)
	return !ok || !s.missing.Has(pos)
}

func (vs variables) union(s varSet, added ...model.SymbolRef) varSet {
	for _, v := range added {
		if pos, ok := vs.positions.Lookup(v); ok && s.missing.Has(pos) {
			missing := s.missing.Clone()
			missing.Clear(pos)
			s = varSet{missing: missing}
		}
	}
	return s
}

func (vs variables) minus(s varSet, removed ...model.SymbolRef) varSet {
	missing := s.missing.Clone()
	for _, v := range removed {
		missing.Set(vs.positions.Intern(v))
	}
	return varSet{missing: missing}
}
