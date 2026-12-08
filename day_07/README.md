# Day 07 — Lava Flows

[Advent of Code 2026 – Day 7](https://adventofcode.com/2026/day/7)

## Programming Language

**GNU Octave**

Originally, Zig was chosen for this challenge. Then Part 2 happened.

## Part 1

### Problem

Determine the coordinates of locations based on absolute positions, relative offsets, and midpoint relationships.

### Approach

- Parse the instructions and store them in a `containers.Map`.
- Represent coordinates as two-element vectors.
- Recursively resolve the coordinates of each location.
- Handle absolute positions, relative offsets, and midpoints using vector arithmetic.

The recursion terminates when a location with known absolute coordinates is reached.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(N + 2^D) |
| Space | O(N + D) |

Where `N` is the number of instructions and `D` is the maximum recursion depth.

Without memoization, shared dependencies may be resolved multiple times.

## Part 2

### Problem

Determine the coordinates of the unknown location `X` using multiple, potentially interdependent location instructions.

### Approach

Instead of recursively resolving individual locations, represent every instruction as a linear equation.

Each instruction produces one of the following equations:

- Absolute position: `P = coordinates`
- Relative position: `P - Q = offset`
- Midpoint: `2P - Q - R = 0`

Assign a matrix column to each unique location and construct the linear system:

```text
A * P = B
```

The matrix `A` contains the coefficients of the equations, while `B` contains the corresponding x and y coordinate values.

Unlike Part 1, all instructions are preserved, including multiple definitions of the same location.

Use Octave's `rref()` function to reduce the augmented matrix `[A, B]` to reduced row echelon form.

Finally, identify the pivot corresponding to `X` and extract its coordinates if they are uniquely determined.

This approach handles interdependent equations without requiring a specific dependency resolution order.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(M · N · min(M, N)) |
| Space | O(M · N) |

Where `M` is the number of equations and `N` is the number of unique locations.

For a square system, the time complexity becomes O(N³).

## Running

### Part 1

```bash
octave --quiet part1.m
```

### Part 2

```bash
octave --quiet part2.m
```