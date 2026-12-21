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

import (
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// OpaqueSymbol is a symbol whose definition cannot be written in Ballerina
// source, so its real form is built in Go by OpaqueSymbols. It is serialized by
// its package-scoped index (OpaqueID) rather than by its underlying symbol.
type OpaqueSymbol interface {
	Symbol
	// OpaqueID is the symbol's index into OpaqueSymbols(pkg PackageIdentifier) for its
	// package. Together with the owning package it uniquely identifies the
	// symbol. It exists purely so the symbol can be serialized and rebuilt (and,
	// for functions, so the type resolver can pick the monomorphizer); it is not
	// a lookup key, so resolve these symbols by name.
	OpaqueID() int
}

// OpaqueFunctionSymbol represents a function that uses `typeParam` annotation.
// Actualy type validation and resolution of these functions can't be represented within
// normal ballerina typing rules. Instead we have logic implemented for these in the type resolver.
type OpaqueFunctionSymbol struct {
	name        string
	ID          int          // per-package opaque id; serialization handle and (with the package) selects the monomorphizer
	SymbolSpace *SymbolSpace // space the monomorphized function is added to
	public      bool
}

const (
	// lang.array
	OpaqueFnArrayPush      = 0
	OpaqueFnArrayMap       = 1
	OpaqueFnArrayIndexOf   = 2
	OpaqueFnArrayRemove    = 3
	OpaqueFnArrayRemoveAll = 4
	OpaqueFnArrayToStream  = 5
	OpaqueFnArrayPop       = 6
	OpaqueFnArrayShift     = 7
	OpaqueFnArrayUnshift   = 8
	OpaqueFnArrayReduce    = 9
	OpaqueFnArraySort      = 10
	// lang.map
	OpaqueFnMapRemove = 0
	OpaqueFnMapGet    = 1
	// lang.xml
	OpaqueFnXMLIterator  = 4
	OpaqueFnXMLGet       = 5
	OpaqueFnXMLSlice     = 6
	OpaqueFnXMLMap       = 7
	OpaqueFnXMLForEach   = 8
	OpaqueFnXMLFilter    = 9
	OpaqueFnXMLStepIndex = 10
	// lang.value
	OpaqueFnValueClone = 0
)

func newOpaqueFunctionSymbolWithVisibility(name string, id int, public bool) *OpaqueFunctionSymbol {
	return &OpaqueFunctionSymbol{name: name, ID: id, public: public}
}

func (s *OpaqueFunctionSymbol) Name() string     { return s.name }
func (s *OpaqueFunctionSymbol) OpaqueID() int    { return s.ID }
func (s *OpaqueFunctionSymbol) Kind() SymbolKind { return SymbolKindFunction }
func (s *OpaqueFunctionSymbol) Location() diagnostics.Location {
	return diagnostics.NewBuiltinLocation()
}
func (s *OpaqueFunctionSymbol) IsPublic() bool { return s.public }
func (s *OpaqueFunctionSymbol) Type() semtypes.SemType {
	panic("opaque function must be monomorphized")
}

func (s *OpaqueFunctionSymbol) SetType(semtypes.SemType) {
	panic("opaque function must be monomorphized")
}

func (s *OpaqueFunctionSymbol) Copy() Symbol {
	panic("opaque function must be monomorphized")
}

var (
	_ Symbol       = &OpaqueFunctionSymbol{}
	_ OpaqueSymbol = &OpaqueFunctionSymbol{}
)

// OpaqueTypeSymbol wraps the real TypeSymbol built for a builtin lang library
// and carries its package-scoped opaque id. Embedding TypeSymbol forwards
// Name/Type/Kind/IsPublic/SetType/Copy to the wrapped symbol.
type OpaqueTypeSymbol struct {
	TypeSymbol
	opaqueID int
}

func (o *OpaqueTypeSymbol) OpaqueID() int { return o.opaqueID }

var (
	_ Symbol       = &OpaqueTypeSymbol{}
	_ OpaqueSymbol = &OpaqueTypeSymbol{}
)

func newOpaqueTypeSymbol(name string, ty semtypes.SemType, index int) *OpaqueTypeSymbol {
	ts := NewTypeSymbol(name, true, diagnostics.NewBuiltinLocation())
	ts.SetType(ty)
	return &OpaqueTypeSymbol{TypeSymbol: ts, opaqueID: index}
}

// OpaqueSymbols returns the Go-defined symbols for a builtin lang library,
// built against env. The slice index is the symbol's opaque id, scoped to the
// package. Returns nil for a non-builtin package. The dispatch matches on
// organization and package name only, so it is independent of the bundle
// version.
func OpaqueSymbols(pkg PackageIdentifier) []Symbol {
	if pkg.Organization != "ballerina" {
		return nil
	}
	switch pkg.Package {
	case "lang.int":
		return langIntOpaqueSymbols()
	case "lang.string":
		return langStringOpaqueSymbols()
	case "lang.xml":
		return langXMLOpaqueSymbols()
	case "lang.array":
		return []Symbol{
			newOpaqueFunctionSymbolWithVisibility("push", OpaqueFnArrayPush, true),
			newOpaqueFunctionSymbolWithVisibility("map", OpaqueFnArrayMap, true),
			newOpaqueFunctionSymbolWithVisibility("indexOf", OpaqueFnArrayIndexOf, true),
			newOpaqueFunctionSymbolWithVisibility("remove", OpaqueFnArrayRemove, true),
			newOpaqueFunctionSymbolWithVisibility("removeAll", OpaqueFnArrayRemoveAll, true),
			newOpaqueFunctionSymbolWithVisibility("toStream", OpaqueFnArrayToStream, true),
			newOpaqueFunctionSymbolWithVisibility("pop", OpaqueFnArrayPop, true),
			newOpaqueFunctionSymbolWithVisibility("shift", OpaqueFnArrayShift, true),
			newOpaqueFunctionSymbolWithVisibility("unshift", OpaqueFnArrayUnshift, true),
			newOpaqueFunctionSymbolWithVisibility("reduce", OpaqueFnArrayReduce, true),
			newOpaqueFunctionSymbolWithVisibility("sort", OpaqueFnArraySort, true),
		}
	case "lang.map":
		return []Symbol{
			newOpaqueFunctionSymbolWithVisibility("remove", OpaqueFnMapRemove, true),
			newOpaqueFunctionSymbolWithVisibility("get", OpaqueFnMapGet, true),
		}
	case "lang.value":
		return []Symbol{newOpaqueFunctionSymbolWithVisibility("clone", OpaqueFnValueClone, true)}
	default:
		return nil
	}
}

func langIntOpaqueSymbols() []Symbol {
	defs := []struct {
		name string
		ty   semtypes.SemType
	}{
		{"Signed8", semtypes.SignedInt8},
		{"Signed16", semtypes.SignedInt16},
		{"Signed32", semtypes.SignedInt32},
		{"Unsigned8", semtypes.UnsignedInt8},
		{"Unsigned16", semtypes.UnsignedInt16},
		{"Unsigned32", semtypes.UnsignedInt32},
	}
	syms := make([]Symbol, len(defs))
	for i, def := range defs {
		syms[i] = newOpaqueTypeSymbol(def.name, def.ty, i)
	}
	return syms
}

func langStringOpaqueSymbols() []Symbol {
	return []Symbol{newOpaqueTypeSymbol("Char", semtypes.Char, 0)}
}

func langXMLOpaqueSymbols() []Symbol {
	defs := []struct {
		name string
		ty   semtypes.SemType
	}{
		{"Element", semtypes.XMLElement},
		{"Comment", semtypes.XMLComment},
		{"Text", semtypes.XMLText},
		{"ProcessingInstruction", semtypes.XMLProcessingInstruction},
	}
	syms := make([]Symbol, 11)
	for i, def := range defs {
		syms[i] = newOpaqueTypeSymbol(def.name, def.ty, i)
	}
	syms[OpaqueFnXMLIterator] = newOpaqueFunctionSymbolWithVisibility("iterator", OpaqueFnXMLIterator, true)
	syms[OpaqueFnXMLGet] = newOpaqueFunctionSymbolWithVisibility("get", OpaqueFnXMLGet, true)
	syms[OpaqueFnXMLSlice] = newOpaqueFunctionSymbolWithVisibility("slice", OpaqueFnXMLSlice, true)
	syms[OpaqueFnXMLMap] = newOpaqueFunctionSymbolWithVisibility("map", OpaqueFnXMLMap, true)
	syms[OpaqueFnXMLForEach] = newOpaqueFunctionSymbolWithVisibility("forEach", OpaqueFnXMLForEach, true)
	syms[OpaqueFnXMLFilter] = newOpaqueFunctionSymbolWithVisibility("filter", OpaqueFnXMLFilter, true)
	syms[OpaqueFnXMLStepIndex] = newOpaqueFunctionSymbolWithVisibility("$stepIndex", OpaqueFnXMLStepIndex, false)
	return syms
}
