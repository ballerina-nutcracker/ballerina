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

import (
	"strings"
	"sync"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

type Object struct {
	Type        semtypes.SemType
	fields      sync.Map // string -> BalValue
	methodKeys  map[string]string
	finalFields map[string]struct{}
	rtable      map[string][]ResourceEntry
	annotations AnnotationValues
	isReadonly  bool
}

type ResourceEntry struct {
	PathSegments      []ResourcePathSegmentDef
	RestSegmentTy     semtypes.SemType
	FunctionLookupKey string
}

type ResourcePathSegmentDef struct {
	// Ty is a singleton string type for literal path segments
	// and the parameter type for path-parameter segments.
	Ty semtypes.SemType
}

// LiteralPathSegment returns the literal string of seg and true if seg is a
// literal path segment, otherwise it returns false.
func LiteralPathSegment(seg ResourcePathSegmentDef) (string, bool) {
	shape := semtypes.SingleShape(seg.Ty)
	if !shape.IsPresent() {
		return "", false
	}
	s, ok := shape.Get().Value.(string)
	return s, ok
}

// NewObject creates an object that, when isReadonly is set, belongs to a readonly
// class and so may only be stored while being initialized. finalFields is the set
// of the class's final fields; it is shared by reference and must not be mutated
// afterwards.
func NewObject(typ semtypes.SemType, fieldValues map[string]BalValue, methodKeys map[string]string, finalFields map[string]struct{}, rtable map[string][]ResourceEntry, annotations AnnotationValues, isReadonly bool) *Object {
	if fieldValues == nil {
		fieldValues = make(map[string]BalValue)
	}
	if methodKeys == nil {
		methodKeys = make(map[string]string)
	}
	if finalFields == nil {
		finalFields = make(map[string]struct{})
	}
	if rtable == nil {
		rtable = make(map[string][]ResourceEntry)
	}
	if annotations == nil {
		annotations = NewAnnotationValues()
	}
	o := &Object{
		Type:        typ,
		methodKeys:  methodKeys,
		finalFields: finalFields,
		rtable:      rtable,
		annotations: annotations,
		isReadonly:  isReadonly,
	}
	for field, value := range fieldValues {
		o.Put(field, value)
	}
	return o
}

// AnnotationValues returns the runtime-visible annotations on the object's
// class or service declaration.
func (o *Object) AnnotationValues() AnnotationValues {
	return o.annotations
}

func (o *Object) ResourceEntries(methodName string) ([]ResourceEntry, bool) {
	entries, ok := o.rtable[methodName]
	return entries, ok
}

// AllResourceMethodNames returns the accessor names (e.g. HTTP methods and
// "default") for which this object declares at least one resource method.
// The order is unspecified.
func (o *Object) AllResourceMethodNames() []string {
	names := make([]string, 0, len(o.rtable))
	for name := range o.rtable {
		names = append(names, name)
	}
	return names
}

// Put stores value in field without checking that the field is final. It is
// unsafe for any write the compiler has not validated; Ballerina code writes
// through the object store instructions, which do the check.
func (o *Object) Put(field string, value BalValue) {
	o.fields.Store(field, value)
}

// IsReadonly reports whether o belongs to a readonly class.
func (o *Object) IsReadonly() bool {
	return o.isReadonly
}

// IsFinal reports whether field is a final field of the object's class.
func (o *Object) IsFinal(field string) bool {
	_, ok := o.finalFields[field]
	return ok
}

func (o *Object) Get(field string) (BalValue, bool) {
	return o.fields.Load(field)
}

func (o *Object) MethodLookupKey(name string) (string, bool) {
	key, ok := o.methodKeys[name]
	return key, ok
}

// HasRemoteMethods reports whether the object declares any remote methods.
// Remote methods are recorded under "$remote$"-prefixed method keys.
func (o *Object) HasRemoteMethods() bool {
	for k := range o.methodKeys {
		if strings.HasPrefix(k, "$remote$") {
			return true
		}
	}
	return false
}

// RemoteMethodNames returns the names, without the "$remote$" prefix, of the
// remote methods the object declares. The order is unspecified.
func (o *Object) RemoteMethodNames() []string {
	var names []string
	for k := range o.methodKeys {
		if name, ok := strings.CutPrefix(k, "$remote$"); ok {
			names = append(names, name)
		}
	}
	return names
}
