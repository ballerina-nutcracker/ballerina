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

package model

type Symbol interface {
	Name() string
	Copy() Symbol
}

type ValueSymbol interface {
	Symbol
	IsConst() bool
}

type SymbolRef struct{ Index, SpaceIndex int }

// As in the real package, *SymbolRef implements Symbol but SymbolRef does not.
func (*SymbolRef) Name() string { panic("unexpected") }
func (*SymbolRef) Copy() Symbol { panic("unexpected") }

type SymbolKind uint

type symbolBase struct{ name string }

func (s *symbolBase) Name() string { return s.name }

type VariableSymbol struct{ symbolBase }

func (s *VariableSymbol) Copy() Symbol { return s }

var (
	_ map[Symbol]int // want "map is keyed by symbol type Symbol; use model.SymbolRef as the key"
	_ map[SymbolRef]Symbol
)
