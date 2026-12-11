# Day 09 — Peaceful Parlor

[Advent of Code 2026 – Day 9](https://adventofcode.com/2026/day/9)

## Programming Language

**Python**

## Part 1

### Problem

The input represents a damaged circuit board containing known pipe shapes, missing pieces, and obstacles. Each pipe connects exactly two neighboring cells.

The goal is to identify all missing pieces that can be uniquely determined from their surrounding cells and calculate their printing cost.

### Approach

- Represent the six possible pipe shapes using sets of connection directions.
- Examine each damaged cell and determine which shapes are compatible with its neighbors.
- Check board boundaries, obstacles, and reciprocal connections between neighboring pipes.
- Replace a damaged cell whenever exactly one valid shape remains.
- Repeat the process until no further cells can be determined.
- Calculate the total printing cost using the shape-specific costs and position-based multipliers.

This approach uses iterative constraint propagation.

### Complexity

Let N be the total number of cells.

| Complexity | Value |
|---|---|
| Time | O(N²) worst case |
| Space | O(N) |

## Part 2

### Problem

Restore all remaining damaged pieces so that every non-obstacle cell belongs to a single continuous closed loop.

### Approach

- Reuse the constraint propagation algorithm from Part 1 to resolve all uniquely determined cells.
- Collect the coordinates of the remaining damaged cells.
- Use recursive backtracking to explore locally valid pipe shapes.
- After each placement, detect whether a premature closed loop has been formed.
- Immediately discard branches that contain a closed loop covering only a subset of the board.
- Verify that the completed board contains exactly one continuous loop.
- Calculate the final printing cost.

Premature loop detection significantly reduces the search space by eliminating configurations that cannot lead to a valid solution.

### Complexity

Let N be the total number of cells and D the number of damaged cells remaining after constraint propagation.

| Complexity | Value |
|---|---|
| Time | O(N · 6ᴰ) worst case |
| Space | O(N + D) |

Although backtracking has exponential worst-case complexity, constraint propagation and early pruning substantially reduce the number of explored configurations.

## Running

Part 1:

```bash
python part1.py
```

Part 2:

```bash
python part2.py
```