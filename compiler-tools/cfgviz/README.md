# CFG Visualization Tool

Renders the control flow graph (CFG) of a Ballerina source file as an image, using the interpreter to produce the graph in DOT format and Graphviz to draw it.

## Prerequisites

- **Go**, to run the interpreter
- **Graphviz**, to render the graph
  - macOS: `brew install graphviz`
  - Ubuntu/Debian: `sudo apt install graphviz`
  - Fedora: `sudo dnf install graphviz`
  - Windows: `choco install graphviz` or download from [graphviz.org](https://graphviz.org/download/)

## Usage

The examples run from the repository root, but the script works from any directory:

```bash
# Write corpus/bal/subset1/01-loop/while2-v.cfg.png and open it
python3 compiler-tools/cfgviz/cfgviz.py corpus/bal/subset1/01-loop/while2-v.bal

# Choose the format and output path, and don't open the result
python3 compiler-tools/cfgviz/cfgviz.py corpus/bal/subset1/01-loop/while2-v.bal -f svg -o while2.svg --no-open
```

`-o` does not set the format; pass `-f` as well for anything other than PNG. Run with `--help` for all options.

## How It Works

1. The script runs `bal run --dump-cfg --format=dot` on the source file. This also executes the program, so the script waits for it to finish.
2. The interpreter writes the graph to stderr between `BEGIN CFG` and `END CFG` marker lines. The script takes the graph from between the markers and prints the rest of stderr. The program's stdout is discarded.
3. Graphviz's `dot` command renders the graph.

Only single-module programs are supported. The interpreter dumps one graph per module without naming the module, and the dumps of concurrently compiled modules can interleave, so the script reports an error when it finds more than one.

## Reading the Graph

Each function is a separate cluster of basic blocks. The entry block is green and other blocks with no successors are red. The edges of a two-way branch are labelled `true` and `false`.

## Troubleshooting

- **"No CFG output found in interpreter output"**: compilation stopped before the CFG was created, usually because of an error in the source file. The compiler's messages are printed above this error.
- **"Found CFGs for N modules"**: the input is a multi-module package; see [How It Works](#how-it-works).

## Related Files

- CFG construction and DOT export: [`semantics/internal/cfg/`](../../semantics/internal/cfg/)
- Expected CFGs for the test corpus, in the text format: [`corpus/cfg/`](../../corpus/cfg/)
