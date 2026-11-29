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

package main

import (
	"fmt"
	"go/ast"
	"go/parser"
	"go/token"
	"slices"
	"strings"
)

// sharedKindNode is the one node that shares its kind with another node: the short form of a
// field binding pattern, whose only slot is the first slot of the full form.
const (
	sharedKindNode = "FieldBindingPatternVarnameNode"
	sharedKindWith = "FieldBindingPatternFullNode"
)

// cstNode is a concrete node of nodes.json as the cst templates see it.
type cstNode struct {
	Name        string
	Short       string     // Name without a trailing "Node", used in accessor names
	TypeConst   string     // the NodeType constant TypeOf returns for its kinds
	OwnType     bool       // whether TypeConst is declared for this node
	ParserOnly  bool       // never in a finished unit, so it has no Unit accessors
	Constructor string     // name of the Builder method that creates it
	Kind        string     // the fixed kind, empty when the kind is a constructor argument
	Kinds       []string   // every kind of the node
	Attributes  []cstAttr  // child slots in slot order
	Params      []cstParam // constructor parameters after the kind
}

type cstAttr struct {
	Name  string // accessor suffix
	Index int
}

type cstParam struct {
	Name string
}

// cstNodes derives the node table of the cst templates from nodes.json. It rejects a kind
// claimed by two nodes, other than the shared field binding pattern kind.
func cstNodes(nodes []NodeDef) ([]cstNode, error) {
	var result []cstNode
	kindOwner := map[string]string{}
	byName := map[string]NodeDef{}
	for _, node := range nodes {
		byName[node.Name] = node
	}
	for _, node := range nodes {
		if node.IsAbstract {
			continue
		}
		if len(node.Attributes) > 11 {
			return nil, fmt.Errorf("%s has %d slots, more than the 11 an entry can mark", node.Name, len(node.Attributes))
		}
		kinds := node.Kinds
		if node.Kind != "" {
			if len(node.Kinds) != 0 {
				return nil, fmt.Errorf("%s has both kind and kinds", node.Name)
			}
			kinds = []string{node.Kind}
		}
		if len(kinds) == 0 {
			return nil, fmt.Errorf("%s has no kind and no kinds", node.Name)
		}
		typeConst := "Type" + node.Name
		ownType := true
		if node.Name == sharedKindNode {
			full, ok := byName[sharedKindWith]
			if !ok || len(node.Attributes) == 0 || len(full.Attributes) < len(node.Attributes) ||
				!slices.Equal(attrNames(node.Attributes), attrNames(full.Attributes[:len(node.Attributes)])) {
				return nil, fmt.Errorf("%s must use the leading slots of %s", sharedKindNode, sharedKindWith)
			}
			typeConst = "Type" + sharedKindWith
			ownType = false
		} else {
			for _, kind := range kinds {
				if owner, ok := kindOwner[kind]; ok {
					return nil, fmt.Errorf("kind %s is claimed by %s and %s", kind, owner, node.Name)
				}
				kindOwner[kind] = node.Name
			}
		}
		constructor := node.Constructor
		if constructor == "" {
			constructor = "Create" + node.Name
		}
		cn := cstNode{
			Name:        node.Name,
			Short:       strings.TrimSuffix(node.Name, "Node"),
			TypeConst:   typeConst,
			OwnType:     ownType,
			Constructor: constructor,
			Kind:        node.Kind,
			Kinds:       kinds,
			ParserOnly:  node.ParserOnly,
		}
		for i, attr := range node.Attributes {
			cn.Attributes = append(cn.Attributes, cstAttr{Name: upperFirst(attr.Name), Index: i})
			cn.Params = append(cn.Params, cstParam{Name: paramName(attr.Name)})
		}
		result = append(result, cn)
	}
	return result, nil
}

func attrNames(attrs []Attribute) []string {
	names := make([]string, len(attrs))
	for i, attr := range attrs {
		names[i] = attr.Name
	}
	return names
}

func upperFirst(s string) string {
	if s == "" {
		return s
	}
	return strings.ToUpper(s[:1]) + s[1:]
}

// paramName keeps an attribute name usable as a Go parameter name.
func paramName(name string) string {
	if token.IsKeyword(name) {
		return name + "Node"
	}
	return name
}

// syntaxKinds returns, in declaration order, the names of the SyntaxKind constants declared in
// the Go file at path.
func syntaxKinds(path string) ([]string, error) {
	file, err := parser.ParseFile(token.NewFileSet(), path, nil, 0)
	if err != nil {
		return nil, err
	}
	var kinds []string
	for _, decl := range file.Decls {
		gen, ok := decl.(*ast.GenDecl)
		if !ok || gen.Tok != token.CONST {
			continue
		}
		inBlock := false
		for _, spec := range gen.Specs {
			value := spec.(*ast.ValueSpec)
			if ident, ok := value.Type.(*ast.Ident); ok {
				inBlock = ident.Name == "SyntaxKind"
			}
			if !inBlock {
				continue
			}
			for _, name := range value.Names {
				if name.Name != "_" {
					kinds = append(kinds, name.Name)
				}
			}
		}
	}
	if len(kinds) == 0 {
		return nil, fmt.Errorf("no SyntaxKind constants in %s", path)
	}
	return kinds, nil
}
