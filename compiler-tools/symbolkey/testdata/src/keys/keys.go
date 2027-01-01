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

package keys

import (
	"generic"

	m "github.com/ballerina-nutcracker/ballerina/model"
)

type symbolAlias = m.Symbol

type symbolNamed m.Symbol

type wrapper struct {
	m.Symbol
	depth int
}

type scopedRef struct {
	m.SymbolRef
	depth int
}

type symbolField struct {
	sym  m.Symbol
	name string
}

type nestedField struct {
	inner [2]symbolField
}

type named map[m.Symbol]int // want "map is keyed by symbol type m.Symbol; use model.SymbolRef as the key"

// A named map type is reported at its declaration only.
var _ = named{}

var (
	_ map[symbolAlias]int           // want "map is keyed by symbol type symbolAlias"
	_ map[symbolNamed]int           // want "map is keyed by symbol type symbolNamed"
	_ map[wrapper]int               // want "map is keyed by symbol type wrapper"
	_ map[m.ValueSymbol]int         // want "map is keyed by symbol type m.ValueSymbol"
	_ map[*m.VariableSymbol]int     // want "map is keyed by symbol type [*]m.VariableSymbol"
	_ map[*m.SymbolRef]int          // want "map is keyed by symbol type [*]m.SymbolRef"
	_ []map[string]map[m.Symbol]int // want "map is keyed by symbol type m.Symbol"
	_ map[symbolField]int           // want "map is keyed by symbol type symbolField"
	_ map[nestedField]int           // want "map is keyed by symbol type nestedField"
	_ map[[1]m.Symbol]int           // want "map is keyed by symbol type \\[1\\]m.Symbol"
	_ map[struct{ s m.Symbol }]int  // want "map is keyed by symbol type struct"
)

var (
	_ generic.Set[m.Symbol]                // want "instantiating Set creates a map keyed by symbol type model.Symbol; use model.SymbolRef as the key"
	_ generic.Nested[m.Symbol]             // want "instantiating Nested creates"
	_ generic.Map[symbolAlias, int]        // want "instantiating Map creates"
	_ generic.Alias[*m.VariableSymbol]     // want "instantiating Alias creates"
	_ generic.PointerSet[m.VariableSymbol] // want "instantiating PointerSet creates"
	_ generic.Indexed[m.Symbol]            // want "instantiating Indexed creates"
	_ generic.Indexer[m.Symbol]            // want "instantiating Indexer creates"
)

func inferred(symbols []m.Symbol, refs []m.SymbolRef) {
	_ = make(map[m.Symbol]bool)      // want "map is keyed by symbol type m.Symbol"
	counts := generic.Count(symbols) // want "instantiating Count creates"
	_ = counts
	_ = generic.Count(refs)
	_ = generic.Contains(symbols, nil)
}

func constrained[S interface {
	comparable
	m.Symbol
}]() {
	_ = map[S]int{} // want "map is keyed by symbol type S"
}

var (
	_ map[m.SymbolRef]m.Symbol
	_ map[scopedRef]int
	_ map[[1]m.SymbolRef]int
	_ map[*symbolField]int
	_ map[m.SymbolKind]int
	_ map[string]*m.VariableSymbol
	_ generic.Set[m.SymbolRef]
	_ generic.Map[m.SymbolRef, m.Symbol]
	_ generic.List[m.Symbol]
)
