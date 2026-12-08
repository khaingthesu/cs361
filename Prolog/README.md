# Prolog

CS361 lecture examples 

## Run an Example

Install SWI-Prolog, then run from the repository root:

```bash
cd Prolog
swipl -s factorial.pl
```

Enter a query at the Prolog prompt:

```prolog
factorial(5, X).
```

The result is `X = 120`. Enter `halt.` to exit.

Load each file in a separate session because some examples reuse predicate names.

## Results

The `test_results/` folder contains example queries and their recorded results for each source file.

`arithmetic.pl` and `builtin_lists.pl` are empty after removing their commented queries. Their result files show the built-in queries from the original notes.

To run a query and save fresh output:

```bash
swipl -q -s factorial.pl -g 'factorial(5, X), writeln(X)' -t halt > test_results/factorial_single_result.txt
```
