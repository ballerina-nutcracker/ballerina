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

package types

import (
	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

type bindingFlags uint8

const (
	bindingFlagFunctionBoundary bindingFlags = 1 << iota
	bindingFlagQueryAggregated
)

type binding struct {
	// ref is the base symbol this entry applies to. This is never a narrowed symbol
	ref            model.SymbolRef
	narrowedSymbol model.SymbolRef
	prev           *binding
	flags          bindingFlags
	// assignmentPositions are the assignments to ref on the paths that reach this entry
	// and that no entry below it on the chain records. On an unnarrowing entry that is the
	// assignment that created it. A merge moves the positions of both sides to the entry
	// it creates. Loop arms report them for variables narrowed outside the loop.
	assignmentPositions []diagnostics.Location
	// defaultType is used for unreachable branches (e.g. false branch of constant true)
	// see https://github.com/ballerina-platform/ballerina-spec/issues/1029
	defaultType semtypes.SemType
	// captures is set on an entry that records an effective capture rather than a
	// variable binding. The bindings in the group cannot acquire a conditional
	// refinement while this entry applies.
	captures model.CaptureGroupRef
}

// isCaptureEntry reports whether this entry records a capture rather than a
// binding. Such an entry has no symbol, so binding walks skip it.
func (b *binding) isCaptureEntry() bool {
	return b.captures != 0
}

// addCaptureGroup extends chain with group's capture restrictions. An empty
// group has no effect. Neither input is mutated.
func addCaptureGroup(chain *binding, group model.CaptureGroupRef) *binding {
	if group == 0 {
		return chain
	}
	return &binding{prev: chain, captures: group}
}

func (b *binding) hasFlag(flag bindingFlags) bool {
	return b.flags&flag != 0
}

func (b *binding) isUnnarrowing() bool {
	return b.ref == b.narrowedSymbol
}

type expressionEffect struct {
	ifTrue  *binding
	ifFalse *binding
}

type expressionResult struct {
	ty                semtypes.SemType
	effect            expressionEffect
	functionSignature model.FunctionSignatureRef
	symbol            model.SymbolRef // resolved callee of an invocation or action, narrowed symbol of a var/const ref; empty otherwise
	lax               bool            // field access resolved as lax access
}

type statementEffect struct {
	binding *binding
	// nonCompletion indicates the statement is return/panic etc which spec treats narrowed type as never
	nonCompletion bool
}

// canNarrow reports whether a conditional refinement of ref applies at this
// point. Only local variables and parameters can be narrowed, so module-level
// variables, constants and functions are never eligible. Final locals and
// parameters cannot be reassigned, so they stay eligible. A mutable local stops
// being eligible once a capture entry that contains it is on the chain. A
// narrowed copy inherits the flags of the symbol it copies, so eligibility is
// read from the original declaration.
func canNarrow(t typeResolver, chain *binding, ref model.SymbolRef) bool {
	ref = t.unnarrowedSymbol(ref)
	cx := t.compilerContext()
	metadata, isValue := cx.ValueSymbolMetadata(ref)
	if !isValue || metadata.TopLevel {
		return false
	}
	if isStableMetadata(metadata) {
		return true
	}
	for c := chain; c != nil; c = c.prev {
		if c.isCaptureEntry() && cx.CaptureGroupContains(c.captures, ref) {
			return false
		}
	}
	return true
}

// isStableDeclaration reports whether ref names a final or parameter declaration,
// which nothing can reassign, so no capture can invalidate a refinement of it.
func isStableDeclaration(t typeResolver, ref model.SymbolRef) bool {
	metadata, _ := t.compilerContext().ValueSymbolMetadata(t.unnarrowedSymbol(ref))
	return isStableMetadata(metadata)
}

func isStableMetadata(metadata context.ValueSymbolMetadata) bool {
	return metadata.Final || metadata.Parameter
}

// lookupBinding returns the effective symbol for a base symbol at the current
// point, and whether that symbol is a substitution for the base one. A refinement
// the eligibility policy rejects is not reported: the base symbol is effective
// instead. Unconditional query aggregation is not a conditional refinement and is
// never suppressed this way.
func lookupBinding(t typeResolver, chain *binding, ref model.SymbolRef) (model.SymbolRef, bool) {
	if ref.IsEmpty() {
		return ref, false
	}
	effective, isNarrowed := lookupBindingInner(t, chain, ref, false)
	if !isNarrowed || lookupQueryAggregatedBinding(chain, ref) {
		return effective, isNarrowed
	}
	if !canNarrow(t, chain, ref) {
		return t.unnarrowedSymbol(ref), false
	}
	return effective, isNarrowed
}

// lookupQueryAggregatedBinding reports unconditional query aggregation, which is
// not a conditional refinement, so the eligibility policy never applies to it and
// it needs no resolver.
//
//shallow:allow shared aggregation query starts before crossing a binding boundary
func lookupQueryAggregatedBinding(chain *binding, ref model.SymbolRef) bool {
	return lookupQueryAggregatedBindingInner(chain, ref, false)
}

func lookupQueryAggregatedBindingInner(chain *binding, ref model.SymbolRef, crossedBoundary bool) bool {
	if chain == nil {
		return false
	}
	if chain.hasFlag(bindingFlagFunctionBoundary) {
		return lookupQueryAggregatedBindingInner(chain.prev, ref, true)
	}
	if chain.isCaptureEntry() {
		return lookupQueryAggregatedBindingInner(chain.prev, ref, crossedBoundary)
	}
	if chain.ref == ref || chain.narrowedSymbol == ref {
		return !crossedBoundary && !chain.isUnnarrowing() && chain.hasFlag(bindingFlagQueryAggregated)
	}
	return lookupQueryAggregatedBindingInner(chain.prev, ref, crossedBoundary)
}

func lookupBindingInner(t typeResolver, chain *binding, ref model.SymbolRef, crossedBoundary bool) (model.SymbolRef, bool) {
	if chain == nil {
		return ref, false
	}
	if chain.hasFlag(bindingFlagFunctionBoundary) {
		return lookupBindingInner(t, chain.prev, ref, true)
	}
	if chain.isCaptureEntry() {
		if !isStableDeclaration(t, ref) && t.compilerContext().CaptureGroupContains(chain.captures, t.unnarrowedSymbol(ref)) {
			// A capture between here and the refinement invalidates it.
			return t.unnarrowedSymbol(ref), false
		}
		return lookupBindingInner(t, chain.prev, ref, crossedBoundary)
	}
	if chain.ref == ref {
		isNarrowed := !chain.isUnnarrowing()
		if crossedBoundary && isNarrowed && chain.hasFlag(bindingFlagQueryAggregated) {
			// Aggregation keeps its function-boundary restriction; ordinary
			// refinements are governed by eligibility instead.
			return ref, false
		}
		return chain.narrowedSymbol, isNarrowed
	}
	return lookupBindingInner(t, chain.prev, ref, crossedBoundary)
}

func narrowSymbol(t typeResolver, underlying model.SymbolRef, ty semtypes.SemType) model.SymbolRef {
	narrowedSymbol := t.createNarrowedSymbol(underlying)
	t.setSymbolType(narrowedSymbol, ty)
	return narrowedSymbol
}

// narrowByType splits the current type of ref, which may be a narrowed symbol, by ty: the true outcome narrows the
// base symbol to the part inside ty and the false outcome to the rest.
func narrowByType(t typeResolver, chain *binding, ref model.SymbolRef, ty semtypes.SemType) expressionEffect {
	symbolTy := t.symbolType(ref)
	base := t.unnarrowedSymbol(ref)
	trueSym := narrowSymbol(t, base, semtypes.Intersect(symbolTy, ty))
	falseSym := narrowSymbol(t, base, semtypes.Diff(symbolTy, ty))
	return expressionEffect{
		ifTrue:  &binding{ref: base, narrowedSymbol: trueSym, prev: chain},
		ifFalse: &binding{ref: base, narrowedSymbol: falseSym, prev: chain},
	}
}

// unnarrowSymbolAt unnarrows symbol and records the position of the
// assignment that triggered the unnarrowing. Loop arms use this position to
// report assignments to variables narrowed outside the loop whose effect
// reaches the loop top. An assignment to a symbol that is not narrowed at this
// point is not recorded: if the symbol is narrowed at the top of the loop, an
// earlier assignment on this path unnarrowed it and is reported.
func unnarrowSymbolAt(t typeResolver, chain *binding, symbol model.SymbolRef, pos diagnostics.Location) statementEffect {
	_, isNarrowed := lookupBinding(t, chain, symbol)
	if !isNarrowed {
		return statementEffect{chain, false}
	}
	var positions []diagnostics.Location
	if !diagnostics.IsLocationEmpty(pos) {
		positions = []diagnostics.Location{pos}
	}
	chain = &binding{
		ref:                 symbol,
		narrowedSymbol:      symbol,
		prev:                chain,
		assignmentPositions: positions,
	}
	return statementEffect{chain, false}
}

// reportOutsideLoopAssignments walks chains that flow back to the top of an
// enclosing loop (the body's natural completion and every continue path) and
// emits a semantic error for each recorded assignment on such a path whose
// target is narrowed in the loop's entry chain (spec section 7.12). A later
// narrowing of the target does not hide the assignment: the rule is about
// assignments, not about the type the target has at the end of the path. A
// chain marked unreachable is not such a path. An assignment made while the
// target is already unnarrowed is not recorded, so only the assignment that
// ended the narrowing is reported. The walk stops at loopEntry: anything below
// it belongs to the surrounding scope.
func reportOutsideLoopAssignments(t typeResolver, chains []*binding, loopEntry *binding) {
	reported := make(map[diagnostics.Location]struct{})
	for _, chain := range chains {
		if unreachableSince(chain, loopEntry) {
			continue
		}
		for c := chain; c != nil && c != loopEntry; c = c.prev {
			if len(c.assignmentPositions) == 0 || !isNarrowedAt(t, loopEntry, c.ref) {
				continue
			}
			for _, pos := range c.assignmentPositions {
				if _, ok := reported[pos]; ok {
					continue
				}
				reported[pos] = struct{}{}
				t.semanticError("cannot assign to a variable narrowed outside the enclosing loop", pos)
			}
		}
	}
}

// unreachableSince reports whether chain carries an unreachable marker above
// ancestor: the point it belongs to follows the outcome a condition of a
// singleton boolean type cannot have, so no run gets there.
func unreachableSince(chain, ancestor *binding) bool {
	for c := chain; c != nil && c != ancestor; c = c.prev {
		if !semtypes.IsZero(c.defaultType) {
			return true
		}
	}
	return false
}

// isNarrowedAt reports whether ref has, at chain, a type that does not contain
// its declared type.
func isNarrowedAt(t typeResolver, chain *binding, ref model.SymbolRef) bool {
	effective, isNarrowed := lookupBinding(t, chain, ref)
	if !isNarrowed {
		return false
	}
	return !semtypes.IsSubtype(t.typeContext(), t.symbolType(t.unnarrowedSymbol(ref)), t.symbolType(effective))
}

// chainDepth counts the entries above a chain's nil tail.
func chainDepth(c *binding) int {
	depth := 0
	for ; c != nil; c = c.prev {
		depth++
	}
	return depth
}

// commonAncestor returns the deepest chain the two arguments share by pointer
// identity. Every pair of chains merged by the resolver descends from the
// expression or statement's incoming chain, so this is that shared history.
// Chains with no shared entry meet at their nil tail, so the result is nil.
func commonAncestor(c1, c2 *binding) *binding {
	d1, d2 := chainDepth(c1), chainDepth(c2)
	for d1 > d2 {
		c1 = c1.prev
		d1--
	}
	for d2 > d1 {
		c2 = c2.prev
		d2--
	}
	for c1 != c2 {
		c1 = c1.prev
		c2 = c2.prev
	}
	return c1
}

// prefixBinding is what one side of a merge contributes for a single symbol.
type prefixBinding struct {
	ty    semtypes.SemType
	flags bindingFlags
	// assignmentPositions are the assignments to the symbol on this side of the
	// merge, which the loop diagnostic reads and a merge must therefore not drop.
	assignmentPositions []diagnostics.Location
}

// accumPrefix collects the refinements and capture groups chain introduces above
// ancestor, and returns the unreachable-branch default type if it has one.
//
// A merged prefix never contains a function boundary marker: a lambda body's
// chain stays inside resolveLambdaFunctionExpr, resolveInferredLambdaFunctionExpr
// and resolveDefaultExpression, each of which returns the chain the construction
// leaves behind rather than the body's own.
func accumPrefix(t typeResolver, chain, ancestor *binding, accum map[model.SymbolRef]prefixBinding, groups *[]model.CaptureGroupRef) semtypes.SemType {
	for c := chain; c != ancestor; c = c.prev {
		if c.isCaptureEntry() {
			*groups = append(*groups, c.captures)
			continue
		}
		if !semtypes.IsZero(c.defaultType) {
			// An unreachable marker overrides every narrowing below it (spec issue #1029).
			return c.defaultType
		}
		if newest, seen := accum[c.ref]; seen {
			// Only the newest entry gives the type, but every assignment on the way
			// is still an assignment on this path.
			if len(c.assignmentPositions) > 0 {
				newest.assignmentPositions = joinAssignmentPositions(newest.assignmentPositions, c.assignmentPositions)
				accum[c.ref] = newest
			}
			continue
		}
		accum[c.ref] = prefixBinding{
			ty:                  t.symbolType(c.narrowedSymbol),
			flags:               c.flags,
			assignmentPositions: c.assignmentPositions,
		}
	}
	return semtypes.SemType{}
}

// ancestorBinding is the contribution of a side that introduces no refinement of
// its own: the effective binding already present in the shared history.
func ancestorBinding(t typeResolver, ancestor *binding, ref model.SymbolRef) prefixBinding {
	effective, _ := lookupBinding(t, ancestor, ref)
	var flags bindingFlags
	if lookupQueryAggregatedBinding(ancestor, ref) {
		flags = bindingFlagQueryAggregated
	}
	return prefixBinding{ty: t.symbolType(effective), flags: flags}
}

// mergeChains combines two chains with mergeOp. The merged refinements are consed
// onto the chains' shared history, so function boundaries, query aggregation and
// assignment provenance below the divergence point survive the merge.
func mergeChains(t typeResolver, c1 *binding, c2 *binding, mergeOp func(semtypes.SemType, semtypes.SemType) semtypes.SemType) *binding {
	if c1 == c2 {
		return c1
	}
	ancestor := commonAncestor(c1, c2)
	m1 := make(map[model.SymbolRef]prefixBinding)
	var g1, g2 []model.CaptureGroupRef
	d1 := accumPrefix(t, c1, ancestor, m1, &g1)
	m2 := make(map[model.SymbolRef]prefixBinding)
	d2 := accumPrefix(t, c2, ancestor, m2, &g2)
	type bindingPair struct{ b1, b2 prefixBinding }
	pairs := make(map[model.SymbolRef]bindingPair, len(m1)+len(m2))
	for ref, b1 := range m1 {
		b2, ok := m2[ref]
		if !ok {
			b2 = otherSideBinding(t, ancestor, ref, d2)
		}
		pairs[ref] = bindingPair{b1, b2}
	}
	for ref, b2 := range m2 {
		if _, ok := m1[ref]; ok {
			continue
		}
		pairs[ref] = bindingPair{otherSideBinding(t, ancestor, ref, d1), b2}
	}
	// An unreachable-branch default applies to every refinement the shared history
	// carries, so those have to be materialized before the merge drops the default
	// of a single unreachable side.
	if !semtypes.IsZero(d1) || !semtypes.IsZero(d2) {
		for _, ref := range ancestorRefs(ancestor) {
			if _, ok := pairs[ref]; ok {
				continue
			}
			pairs[ref] = bindingPair{otherSideBinding(t, ancestor, ref, d1), otherSideBinding(t, ancestor, ref, d2)}
		}
	}
	// A capture on a path that reaches the join is still in effect after it. A path
	// marked unreachable is not such a path, so its captures stay behind.
	result := ancestor
	if semtypes.IsZero(d1) {
		for _, group := range g1 {
			result = addCaptureGroup(result, group)
		}
	}
	if semtypes.IsZero(d2) {
		for _, group := range g2 {
			result = addCaptureGroup(result, group)
		}
	}
	for ref, pair := range pairs {
		ty := mergeOp(pair.b1.ty, pair.b2.ty)
		// Only a refinement both sides agree is an unconditional aggregation stays
		// one. Boundary markers are never recreated by a merge.
		flags := pair.b1.flags & pair.b2.flags & bindingFlagQueryAggregated
		inherited := ancestorBinding(t, ancestor, ref)
		positions := joinAssignmentPositions(pair.b1.assignmentPositions, pair.b2.assignmentPositions)
		if flags == inherited.flags && semtypes.IsSameType(t.typeContext(), ty, inherited.ty) {
			// The merge changed nothing for this symbol, so the shared history keeps
			// its entry along with its aggregation flag. An assignment on either side
			// still happened, so inside a loop, where the loop arm reads it, it stays on
			// the chain with the symbol the shared history gives.
			if len(positions) > 0 && inLoop(t) {
				effective, _ := lookupBinding(t, ancestor, ref)
				result = &binding{ref: ref, narrowedSymbol: effective, prev: result, flags: flags, assignmentPositions: positions}
			}
			continue
		}
		result = &binding{
			ref:                 ref,
			narrowedSymbol:      narrowSymbol(t, ref, ty),
			prev:                result,
			flags:               flags,
			assignmentPositions: positions,
		}
	}
	if !semtypes.IsZero(d1) && !semtypes.IsZero(d2) {
		// No run reaches a join of two unreachable paths, so the result stays marked.
		result = &binding{defaultType: mergeOp(d1, d2), prev: result}
	}
	return result
}

// ancestorRefs lists the symbols refined by the shared history, stopping at a
// function boundary so that an inherited refinement is not lifted across it.
func ancestorRefs(ancestor *binding) []model.SymbolRef {
	var refs []model.SymbolRef
	seen := make(map[model.SymbolRef]struct{})
	for c := ancestor; c != nil; c = c.prev {
		if c.hasFlag(bindingFlagFunctionBoundary) {
			break
		}
		if c.isCaptureEntry() || !semtypes.IsZero(c.defaultType) {
			continue
		}
		if _, ok := seen[c.ref]; ok {
			continue
		}
		seen[c.ref] = struct{}{}
		refs = append(refs, c.ref)
	}
	return refs
}

// joinAssignmentPositions keeps the assignment positions of both arguments, so
// the loop diagnostic reports every assignment that reaches a join.
func joinAssignmentPositions(p1, p2 []diagnostics.Location) []diagnostics.Location {
	if len(p1) == 0 {
		return p2
	}
	if len(p2) == 0 {
		return p1
	}
	positions := make([]diagnostics.Location, 0, len(p1)+len(p2))
	positions = append(positions, p1...)
	return append(positions, p2...)
}

// otherSideBinding is the contribution of the side that does not refine ref: the
// unreachable-branch default when that side has one, else the shared history.
func otherSideBinding(t typeResolver, ancestor *binding, ref model.SymbolRef, sideDefault semtypes.SemType) prefixBinding {
	inherited := ancestorBinding(t, ancestor, ref)
	if !semtypes.IsZero(sideDefault) {
		return prefixBinding{ty: sideDefault, flags: inherited.flags}
	}
	return inherited
}

func mergeStatementEffects(t typeResolver, s1, s2 statementEffect) statementEffect {
	if s1.nonCompletion {
		return s2
	}
	if s2.nonCompletion {
		return s1
	}
	combined := mergeChains(t, s1.binding, s2.binding, semtypes.Union)
	return statementEffect{combined, false}
}

// sequentialChain is the chain that continues after an expression evaluated for
// its value rather than tested as a condition. Both outcomes of that expression
// are possible, so they join the same way a variable initializer joins them.
//
//shallow:allow shared effect-join operation consistently combines both outcomes after value evaluation
func sequentialChain(t typeResolver, effect expressionEffect) *binding {
	return mergeChains(t, effect.ifTrue, effect.ifFalse, semtypes.Union)
}

// singletonResultEffect represents the outcome a constant-valued condition cannot
// take. The impossible outcome keeps the expression's incoming chain: no
// reachable use reads it, and importing the produced effects there would make an
// already reported unreachable region report again.
func singletonResultEffect(chain *binding, ty semtypes.SemType) (expressionEffect, bool) {
	if semtypes.IsZero(ty) {
		return expressionEffect{}, false
	}
	if isSingletonBool(ty, true) {
		return expressionEffect{ifTrue: chain, ifFalse: &binding{defaultType: semtypes.Never, prev: chain}}, true
	} else if isSingletonBool(ty, false) {
		return expressionEffect{ifTrue: &binding{defaultType: semtypes.Never, prev: chain}, ifFalse: chain}, true
	}
	return expressionEffect{}, false
}

func defaultExpressionEffect(chain *binding) expressionEffect {
	return expressionEffect{ifTrue: chain, ifFalse: chain}
}

func defaultStmtEffect(chain *binding) statementEffect {
	return statementEffect{binding: chain, nonCompletion: false}
}

// varRefExp returns the symbol, as currently narrowed in chain, of the
// variable expr references, and reports whether expr is a reference to a
// variable whose type can be narrowed. A named worker reference is not such a
// reference: narrowing applies only to variables (spec §7.12, §7.21.2).
func varRefExp(t typeResolver, chain *binding, expr ast.BLangActionOrExpression) (model.SymbolRef, bool) {
	baseSymbol, isVarRef := varRefExpInner(t, expr)
	if !isVarRef || t.getSymbol(baseSymbol).Kind() == model.SymbolKindWorker {
		return model.SymbolRef{}, false
	}
	narrowedSym, isNarrowed := lookupBinding(t, chain, baseSymbol)
	if isNarrowed {
		return narrowedSym, true
	}
	return baseSymbol, true
}

func varRefExpInner(t typeResolver, expr ast.BLangActionOrExpression) (model.SymbolRef, bool) {
	if expr == nil {
		return model.SymbolRef{}, false
	}
	switch expr := expr.(type) {
	case *ast.BLangVarRef:
		return t.nodeSymbol(expr), true
	case *ast.BLangConstRef:
		return t.nodeSymbol(expr), true
	case *ast.BLangAlternateWaitAction,
		*ast.BLangAlternateWorkerReceive,
		*ast.BLangAnnotAccessExpr,
		*ast.BLangArrowFunction,
		*ast.BLangBadExprOrAction,
		*ast.BLangBinaryExpr,
		*ast.BLangCheckPanickedExpr,
		*ast.BLangCheckedExpr,
		*ast.BLangClientResourceAccessAction,
		*ast.BLangCommitExpr,
		*ast.BLangDefaultArg,
		*ast.BLangErrorConstructorExpr,
		*ast.BLangFieldBaseAccess,
		*ast.BLangGroupExpr,
		*ast.BLangIndexBasedAccess,
		*ast.BLangInferredTypedescDefault,
		*ast.BLangRequiredDefaultValueExpr,
		*ast.BLangConfigurableDefaultExpr,
		*ast.BLangInvocation,
		*ast.BLangLambdaFunction,
		*ast.BLangListConstructorExpr,
		*ast.BLangLiteral,
		*ast.BLangMappingConstructorExpr,
		*ast.BLangTableConstructorExpr,
		*ast.BLangMultipleWaitAction,
		*ast.BLangNamedArgsExpression,
		*ast.BLangNewExpression,
		*ast.BLangNilConditionalExpr,
		*ast.BLangNumericLiteral,
		*ast.BLangQueryExpr,
		*ast.BLangRemoteMethodCallAction,
		*ast.BLangSingleWaitAction,
		*ast.BLangStartAction,
		*ast.BLangTemplateExpr,
		*ast.BLangTernaryExpr,
		*ast.BLangTrapExpr,
		*ast.BLangTypeConversionExpr,
		*ast.BLangTypeTestExpr,
		*ast.BLangTypedescExpr,
		*ast.BLangUnaryExpr,
		*ast.BLangWildCardBindingPattern,
		*ast.BLangWorkerReceive,
		*ast.BLangXMLCommentLiteral,
		*ast.BLangXMLElementLiteral,
		*ast.BLangXMLFilterExpression,
		*ast.BLangXMLPILiteral,
		*ast.BLangXMLSequenceLiteral,
		*ast.BLangXMLStepExpression,
		*ast.BLangXMLTemplateExpr,
		*ast.BLangXMLTextLiteral,
		*ast.AbstractExpression:
		return model.SymbolRef{}, false
	}
	panic("unreachable: unhandled expression in varRefExpInner") //nolint:forbidigo // Every expression variant is handled above; nil is handled before the switch.
}

// withSingletonEffect replaces the effect of a result whose type is a boolean singleton: the branch that cannot be
// taken narrows every symbol to never.
func withSingletonEffect(chain *binding, result expressionResult) expressionResult {
	singletonEffect, isSingleton := singletonResultEffect(chain, result.ty)
	if !isSingleton {
		return result
	}
	if isSingletonBool(result.ty, true) {
		singletonEffect.ifTrue = result.effect.ifTrue
	} else {
		singletonEffect.ifFalse = result.effect.ifFalse
	}
	result.effect = singletonEffect
	return result
}

// withRawSymbol records the committed callee of an already resolved invocation in result.
func withRawSymbol(result expressionResult, symbol model.Symbol) expressionResult {
	if callee, ok := symbol.(*model.SymbolRef); ok {
		result.symbol = *callee
	}
	return result
}
