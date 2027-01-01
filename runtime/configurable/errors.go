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

package configurable

import (
	"fmt"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/values"
)

// clashError reports variable name given by more than one of spellings in source.
func clashError(name, source string, spellings []string) error {
	return fmt.Errorf("configurable variable '%s' is given more than once in %s: '%s'", name, source, strings.Join(spellings, "', '"))
}

// typeError reports that the value found for path, described by found, does not belong to ty.
func typeError(tc semtypes.Context, ty semtypes.SemType, path, found string) error {
	return fmt.Errorf("configurable variable '%s' is expected to be of type '%s', but found '%s'", path, semtypes.ToString(tc, ty), found)
}

// ambiguityError reports that the value found for path, described by found, belongs to more
// than one member of ty.
func ambiguityError(tc semtypes.Context, ty semtypes.SemType, path, found string) error {
	return fmt.Errorf("%w: ambiguous target types", typeError(tc, ty, path, found))
}

// duplicateKeyError reports that row of the table at path has the key values of an earlier row.
func duplicateKeyError(path string, keySequence []string, row *values.Map) error {
	return fmt.Errorf("configurable variable '%s' has a duplicate key value '%s'", path, values.TableRowKeyString(keySequence, row))
}
