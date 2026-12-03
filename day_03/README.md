# Day 03 — Foggy Forest

[Advent of Code 2026 – Day 3](https://adventofcode.com/2026/day/3)

## Programming Language

**Julia**

Julia was chosen because of its built-in support for multidimensional arrays and mathematical computations.

## Part 1

### Problem

Count all grid-aligned squares whose four corners contain trees.

### Approach

Examined each tree as a potential top-left corner and moved diagonally to check all possible square sizes. Each square is counted exactly once from its top-left corner.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n · m · min(n, m)) |
| Space | O(n · m) |

Where `n` and `m` are the dimensions of the forest.

### Running

```bash
julia part1.jl
```

## Part 2

### Problem

Count all squares, including rotated ones.

### Approach

Collected all tree coordinates and examined each distinct pair as a potential side of a square.

The side vector is rotated by +90° and −90° to determine the remaining two corners. A hash set is used for average O(1) coordinate lookup.

Since each square is counted once for each of its four sides, the final result is divided by four.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n · m + k²) |
| Space | O(n · m + k) |

Where:
- `n` and `m` are the dimensions of the forest.
- `k` is the number of trees.

### Running

```bash
julia part2.jl
```