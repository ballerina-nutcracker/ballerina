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

package cfg

import (
	"cmp"
	"fmt"
	"slices"
	"sort"
	"strings"

	"github.com/ballerina-nutcracker/ballerina/ast"
	"github.com/ballerina-nutcracker/ballerina/context"
	"github.com/ballerina-nutcracker/ballerina/prettyprint"
)

// CFGPrettyPrinter prints a PackageCFG in a human-readable format
type CFGPrettyPrinter struct {
	ctx    *context.CompilerContext
	buffer strings.Builder
}

// NewCFGPrettyPrinter creates a new CFG pretty printer
func NewCFGPrettyPrinter(ctx *context.CompilerContext) *CFGPrettyPrinter {
	return &CFGPrettyPrinter{
		ctx: ctx,
	}
}

// Print generates a string representation of the CFG
func (p *CFGPrettyPrinter) Print(cfg *PackageCFG) string {
	p.buffer.Reset()

	type fnEntry struct {
		name string
		cfg  functionCFG
	}

	type classEntry struct {
		name    string
		initCfg *functionCFG
		methods []fnEntry
	}

	var classes []classEntry
	for classRef, classMethods := range cfg.methodCfgs {
		ce := classEntry{name: p.ctx.SymbolName(classRef)}
		for methodRef, fcfg := range classMethods {
			name := p.ctx.SymbolName(methodRef)
			if name == "init" {
				ce.initCfg = &fcfg
				continue
			}
			ce.methods = append(ce.methods, fnEntry{name: name, cfg: fcfg})
		}
		slices.SortFunc(ce.methods, func(a, b fnEntry) int {
			return compareFunctionPrintOrder(a.name, b.name)
		})
		classes = append(classes, ce)
	}
	sort.Slice(classes, func(i, j int) bool {
		return classes[i].name < classes[j].name
	})

	// Collect top-level functions. Methods of different service declarations may
	// share a name, so the rendered graph breaks the tie.
	var topLevel []fnEntry
	for ref, fnCfg := range cfg.funcCfgs {
		topLevel = append(topLevel, fnEntry{name: p.ctx.SymbolName(ref), cfg: fnCfg})
	}
	slices.SortFunc(topLevel, func(a, b fnEntry) int {
		if order := compareFunctionPrintOrder(a.name, b.name); order != 0 {
			return order
		}
		return compareSameNamedCFGs(p.ctx, a.name, a.cfg, b.cfg)
	})

	// Build fills lambdaCfgs concurrently, so sort for a stable rendering.
	var lambdas []fnEntry
	for i := range cfg.lambdaCfgs {
		lambda := &cfg.lambdaCfgs[i]
		lambdas = append(lambdas, fnEntry{name: p.ctx.SymbolName(lambda.fn.Symbol()), cfg: lambda.cfg})
	}
	sort.Slice(lambdas, func(i, j int) bool {
		return lambdas[i].name < lambdas[j].name
	})
	topLevel = append(topLevel, lambdas...)

	// Named worker bodies have their own function-like graphs, independent of
	// the default worker they were declared in. Sibling functions may declare
	// workers with the same name, so the rendered graph breaks the tie.
	var workers []string
	for ref, worker := range cfg.workers {
		workers = append(workers, p.renderFunctionCFG("worker "+p.ctx.SymbolName(ref), worker.cfg))
	}
	sort.Strings(workers)

	printed := 0
	for _, ce := range classes {
		if ce.initCfg == nil && len(ce.methods) == 0 {
			continue
		}
		if printed > 0 {
			p.buffer.WriteString("\n")
		}
		p.buffer.WriteString("(")
		p.buffer.WriteString(ce.name)
		p.buffer.WriteString("\n")
		if ce.initCfg != nil {
			p.printFunctionCFG("init", *ce.initCfg, 2)
			p.buffer.WriteString("\n")
		}
		for _, me := range ce.methods {
			p.printFunctionCFG(me.name, me.cfg, 2)
			p.buffer.WriteString("\n")
		}
		p.buffer.WriteString(")")
		printed++
	}

	for _, entry := range topLevel {
		if printed > 0 {
			p.buffer.WriteString("\n")
		}
		p.printFunctionCFG(entry.name, entry.cfg, 0)
		printed++
	}

	for _, worker := range workers {
		if printed > 0 {
			p.buffer.WriteString("\n")
		}
		p.buffer.WriteString(worker)
		printed++
	}

	return p.buffer.String()
}

// renderFunctionCFG returns the unindented rendering of one function's graph.
func (p *CFGPrettyPrinter) renderFunctionCFG(funcName string, cfg functionCFG) string {
	rendering := NewCFGPrettyPrinter(p.ctx)
	rendering.printFunctionCFG(funcName, cfg, 0)
	return rendering.buffer.String()
}

// compareSameNamedCFGs orders two graphs of functions that share a name, such as methods
// of different service declarations, by their rendering, so that output does not depend
// on map iteration order.
func compareSameNamedCFGs(ctx *context.CompilerContext, name string, a, b functionCFG) int {
	printer := NewCFGPrettyPrinter(ctx)
	return cmp.Compare(printer.renderFunctionCFG(name, a), printer.renderFunctionCFG(name, b))
}

func compareFunctionPrintOrder(a, b string) int {
	return cmp.Or(prettyprint.CompareFunctionPrintOrder(a, b), cmp.Compare(a, b))
}

func (p *CFGPrettyPrinter) printFunctionCFG(funcName string, cfg functionCFG, indent int) {
	prefix := strings.Repeat(" ", indent)
	p.buffer.WriteString(prefix)
	p.buffer.WriteString("(")
	p.buffer.WriteString(funcName)
	p.buffer.WriteString("\n")

	for _, bb := range cfg.bbs {
		p.printBasicBlock(&bb, indent)
	}

	p.buffer.WriteString(prefix)
	p.buffer.WriteString(")")
}

func (p *CFGPrettyPrinter) printBasicBlock(bb *basicBlock, indent int) {
	prefix := strings.Repeat(" ", indent+2)
	nodePrefix := strings.Repeat(" ", indent+4)

	p.buffer.WriteString(prefix)
	p.buffer.WriteString("(bb")
	fmt.Fprintf(&p.buffer, "%d", bb.id)
	p.buffer.WriteString(" ")

	// Print parents
	p.buffer.WriteString("(")
	for i, parent := range bb.parents {
		if i > 0 {
			p.buffer.WriteString(" ")
		}
		fmt.Fprintf(&p.buffer, "bb%d", parent)
	}
	p.buffer.WriteString(")")
	p.buffer.WriteString(" ")

	// Print children
	p.buffer.WriteString("(")
	for i, child := range bb.children {
		if i > 0 {
			p.buffer.WriteString(" ")
		}
		fmt.Fprintf(&p.buffer, "bb%d", child)
	}
	p.buffer.WriteString(")")

	// Print nodes if any
	if len(bb.nodes) > 0 {
		p.buffer.WriteString("\n")
		p.printNodes(bb.nodes, nodePrefix)
		p.buffer.WriteString(prefix)
	}

	p.buffer.WriteString(")\n")
}

func (p *CFGPrettyPrinter) printNodes(nodes []ast.Node, prefix string) {
	for _, node := range nodes {
		if blangNode, ok := node.(ast.BLangNode); ok {
			printer := &ast.PrettyPrinter{DiagnosticEnv: p.ctx.DiagnosticEnv()}
			nodeStr := printer.Print(blangNode)

			lines := strings.SplitSeq(nodeStr, "\n")
			for line := range lines {
				if line != "" {
					p.buffer.WriteString(prefix)
					p.buffer.WriteString(line)
					p.buffer.WriteString("\n")
				}
			}
		}
	}
}
