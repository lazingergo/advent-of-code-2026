# Day 11 — Sprawling Warehouse

[Advent of Code 2026 – Day 11](https://adventofcode.com/2026/day/11)

## Programming Language

**Bash + C**

Instead of implementing a traditional interpreter, Bash and `sed` are used to translate the custom assembly instructions into C source code. The generated code is then compiled and executed manually using GCC.

This approach combines shell-based text processing, automatic code generation, and efficient native execution.

## Part 1

### Problem

The input contains a program written in a custom assembly language with a single accumulator, two arithmetic operations, and optional conditional expressions.

The goal is to initialize the accumulator with `2026`, execute all instructions sequentially, and determine its final value.

### Approach

- Transform the custom assembly instructions into valid C statements using `sed`.
- Convert conditional instructions into C `if` statements.
- Generate the surrounding C program, including accumulator initialization and result output.
- Write the generated source code to standard output.
- Compile and execute the generated C program manually.

Rather than interpreting the instructions at runtime, the solution acts as a simple source-to-source compiler (transpiler).

### Complexity

Let N be the number of instructions.

| Complexity | Value |
|---|---|
| Execution time | O(N) |
| Auxiliary space | O(1) |
| Generated source size | O(N) |

## Part 2

### Problem

Determine how many integer initial accumulator values produce exactly `2026` after executing the entire program.

Since the possible input values are unconstrained and may be negative, exhaustive forward execution is impractical.

### Initial Approach

The initial implementation uses backward execution with explicit candidate enumeration.

- Initialize a collection containing only `2026`.
- Reverse the instruction order using `tac`.
- Apply the inverse of each arithmetic operation.
- For conditional instructions, independently evaluate both the executed and skipped branches.
- Retain only candidates satisfying the corresponding original conditions.

Although mathematically correct, this approach requires storing every possible accumulator value individually.

The number of candidates grows exponentially in the worst case, resulting in excessive memory consumption on the actual puzzle input.

### Optimized Approach

The optimized implementation uses **backward interval propagation**.

Instead of storing individual values, consecutive integers are represented using closed intervals `[min, max]`.

For an interval `[a, b]`, the inverse arithmetic operations are:

| Original operation | Inverse interval transformation |
|---|---|
| `acc = acc + X` | `[a - X, b - X]` |
| `acc = X - acc` | `[X - b, X - a]` |

For each conditional instruction:

- Apply the inverse operation to the current interval.
- Restrict the resulting interval to values satisfying the original condition.
- Independently consider the unchanged interval for the skipped branch.
- Restrict the skipped branch to values for which the original condition is false.
- Discard empty intervals.
- Sort and merge overlapping or adjacent intervals.

After processing every instruction in reverse order, the final intervals represent all valid initial accumulator values.

The number of solutions is calculated by summing `max - min + 1` for every remaining interval.

Bash and `sed` generate the corresponding C function calls and write the complete program to a source file.

### Complexity

Let N be the number of instructions, M the maximum number of individual candidates, and K the maximum number of intervals generated during any instruction.

| Complexity | Initial Approach | Optimized Approach |
|---|---|---|
| Time | O(N · M) | O(N · K log(K + 1)) |
| Required state storage | O(M) | O(K) |

The interval-based representation significantly reduces memory consumption by representing potentially billions of consecutive integers using only two endpoints.

Although the number of intervals remains input-dependent, this optimization eliminates the need to enumerate individual values.

## Input Requirements

The `input.txt` file must end with a newline character (`\n`) to ensure that `tac` correctly reverses the instruction order.

## Running

### Part 1

Generate the C source code:

```bash
bash part1.sh > part1.c
```

Compile and execute:

```bash
gcc -O2 part1.c -o part1
./part1
```

### Part 2

Generate the C source file:

```bash
bash part2.sh
```

Compile and execute:

```bash
gcc -O2 generated.c -o part2
./part2
```

### Requirements

- Bash
- GNU sed
- GNU coreutils
- GCC