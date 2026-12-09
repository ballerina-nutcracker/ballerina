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

// Package symbolkey reports maps keyed by a type that implements model.Symbol, or by
// a struct or array type that holds one.
// A map type is reported where it is written, and where instantiating a generic
// type or function puts a symbol in the key of a map in its fields or signatures.
// Maps used only inside the body of a generic function are not checked against
// its type arguments.
package symbolkey

import (
	"errors"
	"go/ast"
	"go/types"

	"golang.org/x/tools/go/analysis"
	"golang.org/x/tools/go/types/typeutil"
)

const modelPkg = "github.com/ballerina-nutcracker/ballerina/model"

// Analyzer reports maps keyed by a symbol; see the package doc.
var Analyzer = &analysis.Analyzer{
	Name: "symbolkey",
	Doc:  "reports maps keyed by a model.Symbol or one of its implementations",
	Run:  run,
}

func run(pass *analysis.Pass) (any, error) {
	model := findModel(pass.Pkg, make(map[*types.Package]bool))
	if model == nil {
		return nil, nil
	}
	obj := model.Scope().Lookup("Symbol")
	if obj == nil || !types.IsInterface(obj.Type()) {
		return nil, errors.New(modelPkg + " does not declare the Symbol interface")
	}
	symbol := obj.Type().Underlying().(*types.Interface)
	for _, file := range pass.Files {
		ast.Inspect(file, func(n ast.Node) bool {
			switch n := n.(type) {
			case *ast.MapType:
				if holdsSymbol(pass.TypesInfo.TypeOf(n.Key), symbol, nil) {
					pass.Reportf(n.Pos(), "map is keyed by symbol type %s; use model.SymbolRef as the key", types.ExprString(n.Key))
				}
			case *ast.Ident:
				instance, ok := pass.TypesInfo.Instances[n]
				if !ok {
					return true
				}
				finder := keyFinder{symbol: symbol}
				if key := finder.find(instance.Type); key != nil {
					pass.Reportf(n.Pos(), "instantiating %s creates a map keyed by symbol type %s; use model.SymbolRef as the key",
						n.Name, types.TypeString(key, (*types.Package).Name))
				}
			}
			return true
		})
	}
	return nil, nil
}

// holdsSymbol reports whether t implements symbol, or is a struct or array type whose
// fields or elements hold a type that does.
func holdsSymbol(t types.Type, symbol *types.Interface, seen map[types.Type]bool) bool {
	if types.Implements(t, symbol) {
		return true
	}
	if seen[t] {
		return false
	}
	if seen == nil {
		seen = make(map[types.Type]bool)
	}
	seen[t] = true
	switch u := t.Underlying().(type) {
	case *types.Struct:
		for field := range u.Fields() {
			if holdsSymbol(field.Type(), symbol, seen) {
				return true
			}
		}
	case *types.Array:
		return holdsSymbol(u.Elem(), symbol, seen)
	}
	return false
}

// findModel returns the model package if pkg is it or depends on it, and nil otherwise.
// A package can use symbols without importing model directly.
func findModel(pkg *types.Package, seen map[*types.Package]bool) *types.Package {
	if pkg.Path() == modelPkg {
		return pkg
	}
	seen[pkg] = true
	for _, imp := range pkg.Imports() {
		if !seen[imp] {
			if model := findModel(imp, seen); model != nil {
				return model
			}
		}
	}
	return nil
}

// keyFinder searches a type for a map keyed by a symbol.
type keyFinder struct {
	symbol *types.Interface
	seen   typeutil.Map
}

// find returns the symbol type that keys a map in t, or nil if there is none. It does not
// look into non-generic named types, which are checked where they are declared.
func (f *keyFinder) find(t types.Type) types.Type {
	t = types.Unalias(t)
	if f.seen.Set(t, true) != nil {
		return nil
	}
	switch t := t.(type) {
	case *types.Map:
		if holdsSymbol(t.Key(), f.symbol, nil) {
			return t.Key()
		}
		return f.findAny(t.Key(), t.Elem())
	case *types.Named:
		if t.TypeArgs().Len() == 0 {
			return nil
		}
		for method := range t.Methods() {
			if key := f.find(method.Type()); key != nil {
				return key
			}
		}
		return f.find(t.Underlying())
	case *types.Struct:
		for field := range t.Fields() {
			if key := f.find(field.Type()); key != nil {
				return key
			}
		}
	case *types.Interface:
		for method := range t.Methods() {
			if key := f.find(method.Type()); key != nil {
				return key
			}
		}
	case *types.Signature:
		return f.findAny(t.Params(), t.Results())
	case *types.Tuple:
		for v := range t.Variables() {
			if key := f.find(v.Type()); key != nil {
				return key
			}
		}
	case interface{ Elem() types.Type }: // pointer, slice, array or channel
		return f.find(t.Elem())
	}
	return nil
}

func (f *keyFinder) findAny(first, second types.Type) types.Type {
	if key := f.find(first); key != nil {
		return key
	}
	return f.find(second)
}
