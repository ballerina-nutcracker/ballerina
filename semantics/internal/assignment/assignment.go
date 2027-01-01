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

// Package assignment checks that every variable and field is definitely assigned where it is read, by the rules of
// doc/lang/definite-assignment.md.
//
// The rules are proved sound in Lean in doc/proof/definite-assignment, and this package follows the proof. Each
// function takes the set of variables definitely assigned before a construct, reports the errors in the construct,
// which is Checked in the proof, and returns the sets after it, which is Fx. The comment on each case names the
// construct of the proof that it implements.
package assignment

import (
	"sync"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/common/bitset"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/model"
	"github.com/ballerina-nutcracker/ballerina/semantics/internal/common"
	"github.com/ballerina-nutcracker/ballerina/semtypes"
	"github.com/ballerina-nutcracker/ballerina/tools/diagnostics"
)

// moduleVars is the part of the proof's declaration table that covers the variables of the module being checked. The
// variables of other modules are always assigned, so no set lacks them. Each set has the variables of one kind.
type moduleVars struct {
	// all is what code of this module may read, so it must be assigned before that code runs (moduleVars, rdOf .here).
	all bitset.BitSet
	// uninitialized holds the variables without an initializer, which are assigned by the module's init function.
	uninitialized bitset.BitSet
	// annotations holds the variables of the proof's kind `annotation`. The type resolver makes one for each annotation
	// value that is not constant, and its initializer is the value. `t.@a` on a typedesc value reads one of them, and
	// which one is not known, so it needs them all (annotAccessValueExpr, rdOf .annotation).
	annotations bitset.BitSet
}

func newModuleVars(pkg *ast.BLangPackage, vars variables) *moduleVars {
	module := &moduleVars{all: bitset.BitSet{}, uninitialized: bitset.BitSet{}, annotations: bitset.BitSet{}}
	for _, def := range pkg.GlobalVars {
		for _, v := range def.Variables() {
			module.all.Set(vars.positions.Intern(v.Symbol()))
		}
		sym := def.Var.Symbol()
		if def.Var.Expr == nil {
			module.uninitialized.Set(vars.positions.Intern(sym))
		}
	}
	for _, v := range pkg.AnnotationValueVars {
		module.annotations.Set(vars.positions.Intern(v))
	}
	return module
}

// checker checks one body, with the bodies defined in it.
type checker struct {
	ctx    *context.CompilerContext
	tyCtx  semtypes.Context
	vars   variables
	module *moduleVars
	// pkg is the module being checked. It tells the functions, classes and defaults of this module, whose code can read
	// its variables, from those of other modules, whose code can't (the targets here and imported of the proof).
	pkg    model.PackageIdentifier
	object *objectFields // nil outside classes and services
	// moduleCodeErrors counts the errors reported for constructs that run code of this module, so that an expression
	// is not reported for running such code after one of its operands is.
	moduleCodeErrors int
}

// objectFields holds the fields of the class or service that a body belongs to.
type objectFields struct {
	self   model.SymbolRef
	byName map[string]model.SymbolRef
	all    bitset.BitSet
	// uninitialized holds the fields without an initializer.
	uninitialized bitset.BitSet
	nodes         []*ast.BLangVariable
	// included holds the fields that come from included types, which have no declaration in the object.
	included []model.SymbolRef
	position diagnostics.Location
}

func classFields(ctx *context.CompilerContext, class *ast.BLangClassDefinition, vars variables) *objectFields {
	fields := newObjectFields(class.Scope(), class.Fields, class.Name.GetPosition(), vars)
	for _, member := range ctx.SymbolMembers(class.Symbol()) {
		if field, ok := member.(*model.FieldDescriptor); ok && fields.byName[field.MemberName()].IsEmpty() {
			sym := fields.add(class.Scope(), field.MemberName(), false, vars)
			fields.included = append(fields.included, sym)
		}
	}
	return fields
}

func newObjectFields(
	scope model.Scope, nodes []*ast.BLangVariable, position diagnostics.Location, vars variables,
) *objectFields {
	self, _ := scope.GetSymbol("self")
	fields := &objectFields{
		self:          self,
		byName:        make(map[string]model.SymbolRef),
		all:           bitset.BitSet{},
		uninitialized: bitset.BitSet{},
		nodes:         nodes,
		included:      nil,
		position:      position,
	}
	for _, node := range nodes {
		fields.add(scope, node.Name.GetValue(), node.Expr != nil, vars)
	}
	return fields
}

func (o *objectFields) add(scope model.Scope, name string, initialized bool, vars variables) model.SymbolRef {
	field, _ := scope.GetSymbol(name)
	o.byName[name] = field
	pos := vars.positions.Intern(field)
	o.all.Set(pos)
	if !initialized {
		o.uninitialized.Set(pos)
	}
	return field
}

// Analyze checks every body, initializer and type descriptor of pkg.
func Analyze(ctx *context.CompilerContext, pkg *ast.BLangPackage, parent context.TraceSpan) {
	vars := newVariables()
	a := &moduleChecker{
		ctx:    ctx,
		vars:   vars,
		module: newModuleVars(pkg, vars),
		pkg:    model.PackageIdentifierFromID(pkg.PackageID),
		parent: parent,
	}
	for _, fn := range pkg.Functions {
		a.start(fn.Name.GetValue(), a.vars, nil, func(c *checker) { c.function(varSet{}, fn) })
	}
	for _, def := range pkg.GlobalVars {
		a.start(def.Var.Name.GetValue(), a.vars, nil, func(c *checker) { c.moduleVarDecl(def) })
	}
	a.start("init", a.vars, nil, func(c *checker) { c.moduleInit(pkg) })
	for _, class := range pkg.ClassDefinitions {
		a.class(class)
	}
	for _, service := range pkg.Services {
		a.service(service)
	}
	for _, def := range pkg.Constants {
		// The value of a constant refers to no variable, but its type can have defaults.
		if ty := def.Var.TypeNode(); ty != nil {
			a.start(def.Var.Name.GetValue(), a.vars, nil, func(c *checker) { c.typeDescriptor(varSet{}, ty) })
		}
	}
	for _, defn := range pkg.TypeDefinitions {
		if ty, ok := defn.GetTypeData().TypeDescriptor.(ast.BType); ok {
			a.start(defn.Name.GetValue(), a.vars, nil, func(c *checker) { c.typeDescriptor(varSet{}, ty) })
		}
	}
	for _, annotation := range pkg.Annotations {
		if ty, ok := annotation.GetTypeDescriptor().(ast.BType); ok {
			a.start(annotation.Name.GetValue(), a.vars, nil, func(c *checker) { c.typeDescriptor(varSet{}, ty) })
		}
	}
	for _, value := range pkg.UnkeptAnnotationValues {
		a.start("annotation", a.vars, nil, func(c *checker) { c.expression(varSet{}, value) })
	}
	a.wg.Wait()
}

// moduleChecker checks the declarations of a module concurrently.
type moduleChecker struct {
	ctx    *context.CompilerContext
	vars   variables // has the module variables, and is extended for each class, service and body
	module *moduleVars
	pkg    model.PackageIdentifier
	parent context.TraceSpan
	wg     sync.WaitGroup
}

func (a *moduleChecker) start(name string, vars variables, object *objectFields, check func(*checker)) {
	a.wg.Go(func() {
		span := a.parent.StartChild("Definite Assignment", name)
		defer span.End()
		check(&checker{
			ctx:              a.ctx,
			tyCtx:            semtypes.ContextFrom(a.ctx.GetTypeEnv()),
			vars:             vars.extend(),
			module:           a.module,
			pkg:              a.pkg,
			object:           object,
			moduleCodeErrors: 0,
		})
	})
}

func (a *moduleChecker) class(class *ast.BLangClassDefinition) {
	name := class.Name.GetValue()
	vars := a.vars.extend()
	fields := classFields(a.ctx, class, vars)
	a.start(name, vars, fields, func(c *checker) { c.objectInit(varSet{}, class.InitFunction) })
	for _, method := range class.Methods {
		a.start(name, vars, fields, func(c *checker) { c.function(varSet{}, method) })
	}
	for _, method := range class.ResourceMethods {
		a.start(name, vars, fields, func(c *checker) { c.function(varSet{}, method) })
	}
}

// service checks a service (the proof's CheckedService). A service is built and attached before the module's init runs,
// so only its remote and resource methods, which run for a request, start with every module variable assigned.
func (a *moduleChecker) service(service *ast.BLangService) {
	name := a.ctx.SymbolName(service.Symbol())
	vars := a.vars.extend()
	fields := newObjectFields(service.Scope(), service.Fields, service.GetPosition(), vars)
	built := varSet{missing: a.module.uninitialized}
	if ty, ok := service.GetTypeData().TypeDescriptor.(ast.BType); ok {
		a.start(name, a.vars, nil, func(c *checker) { c.typeDescriptor(varSet{}, ty) })
	}
	a.start(name, vars, fields, func(c *checker) { c.objectInit(built, service.InitFunction) })
	a.start(name, a.vars, nil, func(c *checker) {
		before := built
		for _, expr := range service.AttachedExprs {
			before = c.expression(before, expr).after
		}
	})
	for _, method := range service.Methods {
		start := built
		if method.IsRemote() {
			start = varSet{}
		}
		a.start(name, vars, fields, func(c *checker) { c.function(start, method) })
	}
	for _, method := range service.ResourceMethods {
		a.start(name, vars, fields, func(c *checker) { c.function(varSet{}, method) })
	}
}

// moduleVarDecl checks the declaration of a module variable. The proof checks an initializer from the initialized
// variables that it names (TwoStage, stage1Set). An initializer names every variable that it refers to, other than its
// own, so what it may read is every initialized variable but its own.
func (c *checker) moduleVarDecl(def *ast.BLangVariableDef) {
	if ty := def.Var.TypeNode(); ty != nil {
		c.typeDescriptor(varSet{}, ty)
	}
	if def.Var.Expr == nil {
		return
	}
	start := varSet{missing: c.module.uninitialized}.intersect(varSet{missing: c.module.annotations})
	start = c.vars.minus(start, definedVariables(def)...)
	c.expression(start, def.Var.Expr)
}

// moduleInit checks the module's init function (TwoStage, stage2Set). A module without one is treated as having an
// empty one.
func (c *checker) moduleInit(pkg *ast.BLangPackage) {
	done := varSet{missing: c.module.uninitialized}
	if pkg.InitFunction != nil {
		done = c.function(done, pkg.InitFunction)
	}
	for _, def := range pkg.GlobalVars {
		if !c.vars.contains(done, def.Var.Symbol()) {
			name := def.Var.Name
			c.ctx.SemanticError("variable '"+name.GetValue()+"' is not initialized", name.GetPosition())
		}
	}
}

// objectInit checks the fields and the init method of a class or service (TwoStageClass, fieldStart, fieldStage2).
// before has the module variables that are assigned when the object is built, and every field.
func (c *checker) objectInit(before varSet, init *ast.BLangFunction) {
	fieldStart := before.intersect(varSet{missing: c.object.all})
	for _, field := range c.object.nodes {
		if ty := field.TypeNode(); ty != nil {
			c.typeDescriptor(before, ty)
		}
		if field.Expr != nil {
			c.expression(fieldStart, field.Expr)
		}
	}
	done := before.intersect(varSet{missing: c.object.uninitialized})
	if init != nil {
		done = c.function(done, init)
	}
	for _, field := range c.object.nodes {
		name := field.Name.GetValue()
		if !c.vars.contains(done, c.object.byName[name]) {
			c.ctx.SemanticError("field '"+name+"' is not initialized", field.GetPosition())
		}
	}
	for _, field := range c.object.included {
		if !c.vars.contains(done, field) {
			c.ctx.SemanticError("field '"+c.ctx.SymbolName(field)+"' is not initialized", c.object.position)
		}
	}
}

// function checks a function, method or anonymous function, and returns what is assigned wherever it completes or
// returns something that may not be an error (CheckedFn, paramsRun).
func (c *checker) function(before varSet, fn common.FunctionDecl) varSet {
	c.signature(before, fn)
	start := before
	for _, param := range fn.Parameters() {
		start = c.vars.union(start, param.Symbol())
	}
	switch body := fn.GetBody().(type) {
	case nil, *ast.BLangExternFunctionBody:
		return start
	case *ast.BLangExprFunctionBody:
		return c.returnValue(start, body.Expr)
	case *ast.BLangBlockFunctionBody:
		return c.functionBody(start, body)
	default:
		c.ctx.InternalError("unexpected function body", fn.GetPosition())
		return start
	}
}

func (c *checker) functionBody(before varSet, body *ast.BLangBlockFunctionBody) varSet {
	init := c.statements(before, body.InitStmts)
	for _, worker := range body.Workers {
		// deferred, namedWorkerDecl
		if worker.ReturnType != nil {
			c.typeDescriptor(init.after, worker.ReturnType)
		}
		c.functionBody(init.after, worker.Body)
	}
	rest := c.statements(init.after, body.Stmts)
	return rest.after.intersect(init.atReturn).intersect(rest.atReturn)
}

// signature checks the types and defaults of the parameters, and the return type, of a function or function type. A
// parameter is assigned in the defaults after its own.
func (c *checker) signature(before varSet, sig ast.FunctionSignature) {
	params := sig.Parameters()
	start := before
	for _, param := range params {
		if !param.Symbol().IsEmpty() {
			start = c.vars.minus(start, param.Symbol())
		}
	}
	for _, param := range params {
		if ty := param.Type(); ty != nil {
			c.typeDescriptor(start, ty)
		}
		if param.DefaultExpr() != nil {
			c.expression(start, param.DefaultExpr())
		}
		if !param.Symbol().IsEmpty() {
			start = c.vars.union(start, param.Symbol())
		}
	}
	if rest := sig.RestParameter(); rest != nil && rest.Type() != nil {
		c.typeDescriptor(before, rest.Type())
	}
	if ty, ok := sig.ReturnType().(ast.BType); ok && ty != nil {
		c.typeDescriptor(before, ty)
	}
}
