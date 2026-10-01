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

package analysis

import (
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/analysis/scope"
	semcommon "github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
)

// validateWorkerAsyncSend checks the value sent, and that a failure of the
// receiver can be observed: an async send to a worker that can fail must be
// followed by a sync send or flush to it.
func validateWorkerAsyncSend(cx scope.Context, e *ast.BLangWorkerAsyncSendAction, expected semtypes.SemType) (scope.Facts, bool) {
	if !validateWorkerMessageValue(cx, e.Expr) {
		return scope.NoFacts, false
	}
	failureTy := semcommon.WorkerFailureType(cx.TyCtx(), cx.CompilerCtx().SymbolType(e.Peer.Symbol))
	if !e.Covered && !semtypes.IsEmpty(cx.TyCtx(), failureTy) {
		cx.SemanticErr("async send to a worker that can fail must be followed by a sync send or flush to it", e.GetPosition())
		return scope.NoFacts, false
	}
	return validateWorkerMessageResult(cx, e, expected)
}

func validateWorkerSyncSend(cx scope.Context, e *ast.BLangWorkerSyncSendAction, expected semtypes.SemType) (scope.Facts, bool) {
	if !validateWorkerMessageValue(cx, e.Expr) {
		return scope.NoFacts, false
	}
	return validateWorkerMessageResult(cx, e, expected)
}

func validateWorkerMessageValue(cx scope.Context, expr ast.BLangExpression) bool {
	if _, ok := validateActionOrExpr(cx, expr, semtypes.SemType{}); !ok {
		return false
	}
	if !semtypes.IsSubtype(cx.TyCtx(), expr.Type(), semtypes.CreateCloneable(cx.TyCtx())) {
		cx.SemanticErr("worker message value must be a subtype of value:Cloneable", expr.GetPosition())
		return false
	}
	return true
}

func validateWorkerMessageResult(cx scope.Context, e ast.BLangActionOrExpression, expected semtypes.SemType) (scope.Facts, bool) {
	f := scope.FactsOfType(cx, e)
	return f, validateResolvedType(cx, e, expected)
}

// validateWorkerMultipleReceive rejects a multiple receive from several
// workers whose error the worker could handle: a failed multiple receive takes
// none of its messages, so the other senders wait until the receiving worker
// terminates.
func validateWorkerMultipleReceive(cx scope.Context, e *ast.BLangWorkerMultipleReceiveAction, expected semtypes.SemType) (scope.Facts, bool) {
	if len(e.Fields) > 1 && !semtypes.IsEmpty(cx.TyCtx(), semtypes.Intersect(e.Type(), semtypes.Error)) {
		cx.UnimplementedErr("a multiple receive that can fail must be the operand of check, checkpanic or return", e.GetPosition())
		return scope.NoFacts, false
	}
	return validateWorkerMessageResult(cx, e, expected)
}

// trapsMultipleReceive reports whether trap's operand is a multiple receive
// from more than one worker, directly or under parentheses, check or
// checkpanic. The trap would let the worker go on after the receive failed or
// panicked, leaving the other senders' messages unreceived.
func trapsMultipleReceive(operand ast.BLangActionOrExpression) bool {
	switch e := operand.(type) {
	case *ast.BLangWorkerMultipleReceiveAction:
		return len(e.Fields) > 1
	case *ast.BLangGroupExpr:
		return trapsMultipleReceive(e.Expression)
	case *ast.BLangCheckedExpr:
		return trapsMultipleReceive(e.Expr)
	case *ast.BLangCheckPanickedExpr:
		return trapsMultipleReceive(e.Expr)
	case *ast.BLangAlternateWaitAction,
		*ast.BLangAnnotAccessExpr,
		*ast.BLangArrowFunction,
		*ast.BLangBadExprOrAction,
		*ast.BLangBinaryExpr,
		*ast.BLangClientResourceAccessAction,
		*ast.BLangCommitExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangConstRef,
		*ast.BLangDefaultArg,
		*ast.BLangErrorConstructorExpr,
		*ast.BLangFieldBaseAccess,
		*ast.BLangIndexBasedAccess,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangInvocation,
		*ast.BLangLambdaFunction,
		*ast.BLangListConstructorExpr,
		*ast.BLangLiteral,
		*ast.BLangMappingConstructorExpr,
		*ast.BLangMultipleWaitAction,
		*ast.BLangNamedArgsExpression,
		*ast.BLangNewExpression,
		*ast.BLangNilConditionalExpr,
		*ast.BLangNumericLiteral,
		*ast.BLangQueryExpr,
		*ast.BLangRemoteMethodCallAction,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangSingleWaitAction,
		*ast.BLangStartAction,
		*ast.BLangTemplateExpr,
		*ast.BLangTernaryExpr,
		*ast.BLangTrapExpr,
		*ast.BLangTypeConversionExpr,
		*ast.BLangTypeTestExpr,
		*ast.BLangTypedescExpr,
		*ast.BLangUnaryExpr,
		*ast.BLangVarRef,
		*ast.BLangWildCardBindingPattern,
		*ast.BLangWorkerAsyncSendAction,
		*ast.BLangWorkerFlushAction,
		*ast.BLangWorkerReceiveAction,
		*ast.BLangWorkerSyncSendAction,
		*ast.BLangXMLCommentLiteral,
		*ast.BLangXMLElementLiteral,
		*ast.BLangXMLFilterExpression,
		*ast.BLangXMLPILiteral,
		*ast.BLangXMLSequenceLiteral,
		*ast.BLangXMLStepExpression,
		*ast.BLangXMLTemplateExpr,
		*ast.BLangXMLTextLiteral,
		*ast.AbstractExpression:
		return false
	}
	return false
}

// validateErrorEndingOperand validates the operand of a check, checkpanic or
// return, whose error ends the worker, so a multiple receive there may fail.
func validateErrorEndingOperand(cx scope.Context, expr ast.BLangActionOrExpression, expected semtypes.SemType) (scope.Facts, bool) {
	switch e := expr.(type) {
	case *ast.BLangWorkerMultipleReceiveAction:
		return validateWorkerMessageResult(cx, e, expected)
	case *ast.BLangGroupExpr:
		inner, ok := validateErrorEndingOperand(cx, e.Expression, expected)
		if !ok {
			return scope.NoFacts, false
		}
		return scope.Either(scope.FactsOfType(cx, e), inner), true
	case *ast.BLangAlternateWaitAction,
		*ast.BLangAnnotAccessExpr,
		*ast.BLangArrowFunction,
		*ast.BLangBadExprOrAction,
		*ast.BLangBinaryExpr,
		*ast.BLangCheckPanickedExpr,
		*ast.BLangCheckedExpr,
		*ast.BLangClientResourceAccessAction,
		*ast.BLangCommitExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangConstRef,
		*ast.BLangDefaultArg,
		*ast.BLangErrorConstructorExpr,
		*ast.BLangFieldBaseAccess,
		*ast.BLangIndexBasedAccess,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangInvocation,
		*ast.BLangLambdaFunction,
		*ast.BLangListConstructorExpr,
		*ast.BLangLiteral,
		*ast.BLangMappingConstructorExpr,
		*ast.BLangMultipleWaitAction,
		*ast.BLangNamedArgsExpression,
		*ast.BLangNewExpression,
		*ast.BLangNilConditionalExpr,
		*ast.BLangNumericLiteral,
		*ast.BLangQueryExpr,
		*ast.BLangRemoteMethodCallAction,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangSingleWaitAction,
		*ast.BLangStartAction,
		*ast.BLangTemplateExpr,
		*ast.BLangTernaryExpr,
		*ast.BLangTrapExpr,
		*ast.BLangTypeConversionExpr,
		*ast.BLangTypeTestExpr,
		*ast.BLangTypedescExpr,
		*ast.BLangUnaryExpr,
		*ast.BLangVarRef,
		*ast.BLangWildCardBindingPattern,
		*ast.BLangWorkerAsyncSendAction,
		*ast.BLangWorkerFlushAction,
		*ast.BLangWorkerReceiveAction,
		*ast.BLangWorkerSyncSendAction,
		*ast.BLangXMLCommentLiteral,
		*ast.BLangXMLElementLiteral,
		*ast.BLangXMLFilterExpression,
		*ast.BLangXMLPILiteral,
		*ast.BLangXMLSequenceLiteral,
		*ast.BLangXMLStepExpression,
		*ast.BLangXMLTemplateExpr,
		*ast.BLangXMLTextLiteral,
		*ast.AbstractExpression:
		return validateActionOrExpr(cx, expr, expected)
	}
	return validateActionOrExpr(cx, expr, expected)
}
