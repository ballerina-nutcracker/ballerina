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

package corpus

import (
	"testing"

	"github.com/ballerina-nutcracker/ballerina/bir"
	bircodec "github.com/ballerina-nutcracker/ballerina/bir/codec"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/test_util"
	"github.com/ballerina-nutcracker/ballerina/test_util/testharness"
)

// roundtripSuffixes selects the corpus tests that produce BIR.
const roundtripSuffixes = test_util.SuffixValid | test_util.SuffixPanic

func TestBIRSerializationRoundtrip(t *testing.T) {
	cases, err := testharness.GetSingleFileTestCases("../corpus/bal", test_util.Integration, roundtripSuffixes)
	runBIRSerializationRoundtrips(t, cases, err)
}

func TestLibBIRSerializationRoundtrip(t *testing.T) {
	cases, err := testharness.GetNestedSingleFileTestCases(corpusLibBaseDir, test_util.Integration, roundtripSuffixes)
	runBIRSerializationRoundtrips(t, cases, err)
}

// TestProjectBIRSerializationRoundtrip roundtrips the BIR of every package, including the root one.
// TestProjectSerializationRoundtrip instead compiles the root package against deserialized dependencies.
func TestProjectBIRSerializationRoundtrip(t *testing.T) {
	cases, err := testharness.GetProjectTestCases(corpusProjectBaseDir, test_util.Integration, roundtripSuffixes)
	runBIRSerializationRoundtrips(t, cases, err)
}

func TestWorkspaceBIRSerializationRoundtrip(t *testing.T) {
	cases, err := testharness.GetProjectTestCases(corpusWorkspaceBaseDir, test_util.Integration, roundtripSuffixes)
	runBIRSerializationRoundtrips(t, cases, err)
}

// runBIRSerializationRoundtrips checks that each case behaves as its integration golden and markers
// expect when it is interpreted from deserialized BIR.
func runBIRSerializationRoundtrips(t *testing.T, cases []test_util.TestCase, discoveryErr error) {
	if discoveryErr != nil {
		t.Fatalf("discovery: %v", discoveryErr)
	}
	for _, tc := range cases {
		t.Run(tc.Name, func(t *testing.T) {
			t.Parallel()
			if harnessSkip(tc) {
				t.Skipf("Skipping BIR serialization roundtrip test for %s", tc.Name)
			}
			pal := testharness.NewTestPal()
			testharness.RunTransformed(t, tc, pal, nil, func(pkgs []*bir.BIRPackage, tyEnv semtypes.Env) ([]*bir.BIRPackage, semtypes.Env) {
				return roundtripBIR(t, pkgs, tyEnv)
			})
			testharness.Validate(t, tc, pal)
		})
	}
}

// roundtripBIR serializes pkgs and deserializes them, in order, into a new type environment.
func roundtripBIR(t *testing.T, pkgs []*bir.BIRPackage, tyEnv semtypes.Env) ([]*bir.BIRPackage, semtypes.Env) {
	t.Helper()
	freshEnv := context.NewCompilerEnvironment(semtypes.CreateTypeEnv(), context.TraceOff)
	freshCtx := context.NewCompilerContext(freshEnv)
	deserialized := make([]*bir.BIRPackage, len(pkgs))
	for i, pkg := range pkgs {
		serialized, err := bircodec.Marshal(tyEnv, pkg)
		if err != nil {
			t.Fatalf("BIR serialization failed for package %s: %v", pkg.PackageID.PkgName.Value(), err)
		}
		deserialized[i], err = bircodec.Unmarshal(freshCtx, serialized)
		if err != nil {
			t.Fatalf("BIR deserialization failed for package %s: %v", pkg.PackageID.PkgName.Value(), err)
		}
	}
	return deserialized, freshEnv.GetTypeEnv()
}
