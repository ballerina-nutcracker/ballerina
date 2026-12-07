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

package values

import "github.com/ballerina-nutcracker/ballerina/semtypes"

// Clone implements the clone abstract operation defined in the Ballerina spec
// (https://ballerina.io/spec/lang/master/#Clone).
//
// Unlike CloneWithType there is no target type, so every cloned container keeps
// the source's own inherent type, atomic type and filler, no numeric conversion
// happens and the operation always succeeds.
//
// An immutable value is returned as-is rather than copied, and the graph
// structure of the source is preserved: a cyclic value clones to a
// correspondingly cyclic clone, and a value reachable by more than one path is
// cloned once and shared by the clone's corresponding paths.
func Clone(value BalValue) BalValue {
	return (&cloner{seen: make(map[BalValue]BalValue)}).cloneGraph(value)
}

// CloneReadOnly returns ImmutableClone(value) (spec 5.9.2.2) for a value belonging to Cloneable.
//
// It copies like Clone, except that each copy has its readonly flag on and the
// inherent type of its source intersected with readonly, and keeps its
// source's atomic type (a list copy has no filler).
func CloneReadOnly(value BalValue) BalValue {
	return (&cloner{readonly: true, seen: make(map[BalValue]BalValue)}).cloneGraph(value)
}

// cloner walks a value graph, copying each mutable container once.
type cloner struct {
	readonly bool                  // construct copies read-only (ImmutableClone)
	seen     map[BalValue]BalValue // source container → its copy
	tables   []Table               // table copies whose index is built once the whole graph is copied
}

// cloneGraph returns the clone of value, indexing each table copy only after
// every row copy is complete: a row can reach its own table through a cycle.
func (c *cloner) cloneGraph(value BalValue) BalValue {
	cloned := c.clone(value)
	for _, t := range c.tables {
		t.reindex()
	}
	return cloned
}

// clone returns the clone of value.
func (c *cloner) clone(value BalValue) BalValue {
	switch v := value.(type) {
	case *Map:
		if v.isReadonly {
			return v
		}
	case *List:
		if v.isReadonly {
			return v
		}
	case Table:
		if v.IsReadonly() {
			return v
		}
	case XMLValue:
		if v.Readonly() {
			return v
		}
	default:
		return value
	}
	if cloned, found := c.seen[value]; found {
		return cloned
	}
	switch v := value.(type) {
	case *Map:
		return c.cloneMap(v)
	case *List:
		return c.cloneList(v)
	case Table:
		return c.cloneTable(v)
	default:
		return c.cloneXML(v.(XMLValue))
	}
}

func (c *cloner) cloneMap(m *Map) *Map {
	ty := m.Type
	if c.readonly {
		ty = semtypes.Intersect(ty, semtypes.ValReadonly)
	}
	cloned := NewMap(ty, m.atomic, c.readonly, nil)
	c.seen[m] = cloned
	for _, key := range m.Keys() {
		value, _ := m.Get(key)
		cloned.putUnchecked(key, c.clone(value))
	}
	return cloned
}

func (c *cloner) cloneList(l *List) *List {
	var cloned *List
	if c.readonly {
		// Keep the source atomic type: the intersection has no single list atom.
		cloned = NewList(semtypes.Intersect(l.Type, semtypes.ValReadonly), l.atomic, true, nil, 0, nil)
	} else {
		cloned = NewList(l.Type, l.atomic, false, l.filler, 0, nil)
	}
	c.seen[l] = cloned
	cloned.elems = make([]BalValue, len(l.elems))
	for i, elem := range l.elems {
		cloned.elems[i] = c.clone(elem)
	}
	return cloned
}

func (c *cloner) cloneTable(t Table) Table {
	rows := make([]*Map, t.Len())
	cloned := t.withRows(rows, c.readonly)
	c.seen[t] = cloned
	for i := range rows {
		rows[i] = c.clone(t.Member(i)).(*Map)
	}
	c.tables = append(c.tables, cloned)
	return cloned
}

func (c *cloner) cloneXML(x XMLValue) XMLValue {
	switch v := x.(type) {
	case *XMLElement:
		cloned := &XMLElement{
			Prefix:       v.Prefix,
			LocalName:    v.LocalName,
			NamespaceURI: v.NamespaceURI,
			semType:      v.semType,
		}
		if c.readonly {
			cloned.semType = semtypes.ReadonlyXMLElement
			cloned.isReadonly = true
		}
		c.seen[v] = cloned
		cloned.Attributes = c.clone(v.Attributes).(*Map)
		cloned.Children = c.clone(v.Children).(XMLValue)
		return cloned
	case *XMLSequence:
		cloned := &XMLSequence{semType: v.semType, isReadonly: c.readonly}
		c.seen[v] = cloned
		cloned.Children = make([]XMLValue, len(v.Children))
		for i, child := range v.Children {
			cloned.Children[i] = c.clone(child).(XMLValue)
		}
		if c.readonly {
			itemType, _ := xmlSequenceProperties(cloned.Children)
			cloned.semType = semtypes.XMLSequence(itemType)
		}
		return cloned
	case *XMLComment:
		cloned := &XMLComment{Body: v.Body, semType: v.semType}
		if c.readonly {
			cloned.semType = semtypes.ReadonlyXMLComment
			cloned.isReadonly = true
		}
		c.seen[v] = cloned
		return cloned
	case *XMLProcessingInstruction:
		cloned := &XMLProcessingInstruction{Target: v.Target, Data: v.Data, semType: v.semType}
		if c.readonly {
			cloned.semType = semtypes.ReadonlyXMLProcessingInstruction
			cloned.isReadonly = true
		}
		c.seen[v] = cloned
		return cloned
	default:
		panic("values.cloneXML: unexpected mutable xml value")
	}
}
