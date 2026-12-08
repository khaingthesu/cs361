# Standard ML (SML)

CS361 lecture examples covering basic expressions, functions, recursion, lists, pattern matching, higher-order functions, datatypes, and binary trees.

## Run an Example

Install Standard ML of New Jersey (SML/NJ), then run from the repository root:

```bash
cd SML
sml < recursion.sml
```

Or start `sml` and load a file:

```sml
use "recursion.sml";
```

Load examples separately because some files reuse function names. Intentional errors in `error_examples.sml` are commented out.

## Results

The `test_results/` folder contains execution output for each source file.

To save fresh output:

```bash
sml < recursion.sml > test_results/recursion_results.txt
```
