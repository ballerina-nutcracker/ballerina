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

package codec

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"math"

	"github.com/ballerina-nutcracker/ballerina/bir"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// MarshalProgram serializes a compiled program, the BIR of a root package and
// all its dependencies, into the program payload format described in
// SPEC.md. pkgs must be in dependency order, which UnmarshalProgram preserves.
// It fails if pkgs is empty.
func MarshalProgram(tyEnv semtypes.Env, pkgs []*bir.BIRPackage) ([]byte, error) {
	if len(pkgs) == 0 {
		return nil, fmt.Errorf("no BIR packages to marshal")
	}
	if len(pkgs) > math.MaxUint32 {
		return nil, fmt.Errorf("too many BIR packages: %d", len(pkgs))
	}
	buf := binary.BigEndian.AppendUint32(nil, uint32(len(pkgs)))
	for _, pkg := range pkgs {
		writer := &birWriter{
			cp:  newConstantPool(),
			tp:  semtypes.NewTypePool(),
			env: tyEnv,
		}
		data, err := writer.serialize(pkg)
		if err != nil {
			return nil, fmt.Errorf("serializing %s: %w", pkg.PackageID.PkgName.Value(), err)
		}
		if len(data) > math.MaxUint32 {
			return nil, fmt.Errorf("serialized BIR package too large: %d bytes", len(data))
		}
		buf = binary.BigEndian.AppendUint32(buf, uint32(len(data)))
		buf = append(buf, data...)
	}
	return buf, nil
}

// UnmarshalProgram decodes a program payload written by MarshalProgram. It
// returns the packages in dependency order, the order in which they must be
// passed to runtime.Runtime.Init, and the type environment they were decoded
// into, which runtime.NewRuntime takes. It fails if the payload framing is
// malformed or declares no packages; it does not validate untrusted input.
func UnmarshalProgram(data []byte) ([]*bir.BIRPackage, semtypes.Env, error) {
	if len(data) < 4 {
		return nil, nil, fmt.Errorf("payload too short")
	}

	tyEnv := semtypes.CreateTypeEnv()
	ctx := context.NewCompilerContext(context.NewCompilerEnvironment(tyEnv, context.TraceOff))

	count := int(binary.BigEndian.Uint32(data[:4]))
	if count == 0 {
		return nil, nil, fmt.Errorf("payload contains no BIR packages")
	}
	if count > (len(data)-4)/4 {
		return nil, nil, fmt.Errorf("invalid package count %d", count)
	}
	pos := 4
	pkgs := make([]*bir.BIRPackage, 0, count)

	for i := range count {
		if pos+4 > len(data) {
			return nil, nil, fmt.Errorf("truncated at package %d", i)
		}
		pkgLen := int(binary.BigEndian.Uint32(data[pos : pos+4]))
		pos += 4

		if pos+pkgLen > len(data) {
			return nil, nil, fmt.Errorf("truncated BIR at package %d", i)
		}
		reader := &birReader{
			r:   bytes.NewReader(data[pos : pos+pkgLen]),
			ctx: ctx,
		}
		pkg, err := reader.readPackage()
		if err != nil {
			return nil, nil, fmt.Errorf("deserializing package %d: %w", i, err)
		}
		pos += pkgLen
		pkgs = append(pkgs, pkg)
	}
	if pos != len(data) {
		return nil, nil, fmt.Errorf("unexpected trailing payload data")
	}
	return pkgs, tyEnv, nil
}
