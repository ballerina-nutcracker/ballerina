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

// Package generic declares generic types and functions that do not mention symbols.
package generic

type Set[T comparable] struct{ values map[T]struct{} }

type Nested[T comparable] struct{ sets []*Set[T] }

type Map[K comparable, V any] map[K]V

type Alias[K comparable] = map[K]int

type PointerSet[T any] map[*T]bool

type List[T comparable] struct {
	value T
	next  *List[T]
}

type Indexed[T comparable] struct{ values []T }

func (x Indexed[T]) Index() map[T]int { return nil }

type Indexer[T comparable] interface{ Index() map[T]int }

func Count[T comparable](values []T) map[T]int { return nil }

func Contains[T comparable](values []T, value T) bool { return false }
