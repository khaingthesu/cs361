
# CS361 – Programming Languages

**Fall 2026 | Pace University**

## Overview

This repository contains Standard ML (SML) and Prolog programming examples based on the CS361 lecture slides.

The purpose of this assignment is to practice functional programming and logic programming, execute the lecture examples, and demonstrate extensive testing through recorded execution results.

## Repository Structure

```text
CS361/
├── README.md
├── SML/
│   ├── README.md
│   ├── *.sml
│   └── test_results/
└── Prolog/
    ├── README.md
    ├── *.pl
    └── test_results/
```

## 1. Standard ML (SML)

SML examples demonstrate functional programming, static typing, type inference, recursion, and data structures.

### Source Files

| File | Description |
|---|---|
| `basics.sml` | Basic expressions, types, and Boolean operations |
| `functions.sml` | Function definitions |
| `tuples.sml` | Tuples and component access |
| `lists.sml` | Lists and built-in operations |
| `list_functions.sml` | Concatenation, length, and reverse |
| `recursion.sml` | Factorial and GCD |
| `pattern_matching.sml` | Pattern matching and recursion |
| `curried.sml` | Currying and partial application |
| `higher_order.sml` | Higher-order functions, apply and map |
| `datatypes.sml` | Natural number datatypes |
| `binary_trees.sml` | Binary tree lookup and traversals |
| `error_examples.sml` | Type errors and exceptions |

### How to Run

Install [Standard ML of New Jersey (SML/NJ)](https://www.smlnj.org/).

Navigate to the SML directory:

```bash
cd SML
```

Run an individual source file:

```bash
sml < recursion.sml
```

Alternatively, start the SML interpreter:

```bash
sml
```

Load the source file and execute a function:

```sml
use "recursion.sml";
factorial(5);
```

Expected output:

```text
val it = 120 : int
```

### Generate Execution Results

To execute a source file and save its output:

```bash
sml < recursion.sml > test_results/recursion_results.txt 2>&1
```

To execute all SML source files separately:

```bash
mkdir -p test_results

for file in *.sml; do
    sml < "$file" > "test_results/${file%.sml}_results.txt" 2>&1
done
```

### SML Test Results

All recorded execution results are available in the following directory:

[SML Test Results](SML/test_results/)

## 2. Prolog

Prolog examples demonstrate logic programming through facts, rules, queries, unification, recursion, and backtracking.

### Source Files

| File | Description |
|---|---|
| `arithmetic.pl` | Arithmetic operations and comparisons |
| `builtin_lists.pl` | Built-in list operations |
| `append.pl` | Recursive list concatenation |
| `member.pl` | List membership |
| `bubble_sort.pl` | Bubble sort algorithm |
| `cut.pl` | Cut operator |
| `explicit_functions.pl` | Arithmetic rules and functions |
| `factorial.pl` | Recursive factorial |
| `fibonacci.pl` | Recursive Fibonacci |
| `family.pl` | Family relationships |
| `languages.pl` | Language relationships |
| `likes.pl` | Facts and queries |
| `logic_program.pl` | Logical inference |

### How to Run

Install [SWI-Prolog](https://www.swi-prolog.org/).

Navigate to the Prolog directory:

```bash
cd Prolog
```

Load an individual source file:

```bash
swipl -s factorial.pl
```

Enter a query:

```prolog
factorial(5, X).
```

Expected output:

```text
X = 120.
```

Exit the interpreter:

```prolog
halt.
```

### Generate Execution Results

To execute a query and save its output:

```bash
swipl -q -s factorial.pl \
-g 'factorial(5, X), writeln(X)' \
-t halt > test_results/factorial_single_result.txt
```

Each Prolog source file should be loaded separately because some examples reuse predicate names.

### Prolog Test Results

All recorded queries and execution results are available in the following directory:

[Prolog Test Results](Prolog/test_results/)

## 3. Proof of Extensive Testing

The repository includes recorded execution results for:

- 12 Standard ML source files
- 13 Prolog source files
- 25 corresponding execution result files

The testing process covers:

- Normal input values
- Base cases
- Empty lists
- Recursive function calls
- Duplicate elements
- Successful and unsuccessful queries
- Multiple solutions
- Boolean expressions
- Arithmetic operations
- List manipulation
- Binary tree traversal

### SML Sample Test Cases

| Test Case | Expected Result | Recorded Result |
|---|---|---|
| `factorial(5)` | `120` | `120` |
| `factorial(10)` | `3628800` | `3628800` |
| `gcd(12,30)` | `6` | `6` |
| `reverse[1,2,3]` | `[3,2,1]` | `[3,2,1]` |
| `length[]` | `0` | `0` |
| `map square [2,3,4]` | `[4,9,16]` | `[4,9,16]` |
| `lookup(Tree,6)` | `true` | `true` |
| `lookup(Tree,9)` | `false` | `false` |

### Prolog Sample Test Cases

| Test Case | Expected Result | Recorded Result |
|---|---|---|
| `factorial(0,X).` | `X = 1` | `X = 1` |
| `factorial(5,X).` | `X = 120` | `X = 120` |
| `factorial(10,X).` | `X = 3628800` | `X = 3628800` |
| `fib(10,X).` | `X = 89` | `X = 89` |
| `member1(1,[1,2,3]).` | `true` | `true` |
| `member1(5,[1,2,3]).` | `false` | `false` |
| `append1([],[],X).` | `X = []` | `X = []` |
| `bsort([3,1,3,2],X).` | `X = [1,2,3,3]` | `X = [1,2,3,3]` |

### Testing Notes

- Each source file was executed separately.
- Execution results are stored in corresponding `.txt` files.
- Intentional SML error examples are commented out to allow the remaining code to execute.
- Some SML examples produce warnings related to polymorphic equality and value restriction.
- Prolog tests include both successful and unsuccessful queries.
- The `arithmetic.pl` and `builtin_lists.pl` files are empty because their examples use built-in Prolog operations directly through the interpreter. Their queries and results are documented in the corresponding test result files.

## 4. Development Environment

| Component | Environment |
|---|---|
| Operating System | macOS |
| SML Interpreter | SML/NJ 2026.2 (64-bit) |
| Prolog Interpreter | SWI-Prolog 11.0.1 (ARM64) |
| Version Control | Git |
| Repository Hosting | GitHub |

## 5. References

- CS361 Fall 2026 – Standard ML Lecture Slides
- CS361 Fall 2026 – Prolog Lecture Slides
- [Standard ML of New Jersey](https://www.smlnj.org/)
- [SWI-Prolog Documentation](https://www.swi-prolog.org/pldoc/)

---

**Course:** CS361 – Programming Languages  
**Semester:** Fall 2026  
**University:** Pace University
