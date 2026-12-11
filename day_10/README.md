# Day 10 — Icy Expanse

[Advent of Code 2026 – Day 10](https://adventofcode.com/2026/day/10)

## Programming Language

**Go**

Go was chosen for its efficient execution, simple data structures, and built-in concurrency support through goroutines and channels.

## Part 1

### Problem

The input contains multiple regions consisting of robots, shelters, walkable cells, and impassable time crystals.

The goal is to determine the minimum total number of individual robot movements required to reach their shelters in each region and multiply these results together.

### Approach

- Read the input into separate two-dimensional matrices.
- Identify the coordinates of all robots and shelters.
- Perform Breadth-First Search (BFS) from each robot's starting position.
- Calculate the shortest distance to its reachable shelter.
- Sum the distances within each region.
- Multiply the results of all regions.

Since each robot occupies a separate connected component containing its own shelter, no assignment algorithm is required.

### Complexity

Let N be the number of cells in a region and R the number of robots.

| Complexity | Value |
|---|---|
| Time | O(R · N) upper bound |
| Space | O(N) |

## Part 2

### Problem

Instead of controlling robots individually, each movement instruction is broadcast to every robot within a region.

Robots move in the specified direction whenever possible, otherwise remaining stationary. Robots already inside shelters continue to follow instructions.

The goal is to find the shortest instruction sequence that places every robot in a shelter simultaneously.

### Initial Approach

The initial implementation uses Iterative Deepening Depth-First Search (IDDFS).

- Represent a state using the combined positions of all robots.
- Explore all four broadcast movement directions recursively.
- Store visited states together with their remaining movement budget.
- Gradually increase the search depth until a valid solution is found.

Although correct, this approach becomes inefficient for larger regions due to repeated state exploration.

### Optimized Approach

The optimized implementation introduces a BFS-based heuristic, transforming the original search into an Iterative Deepening A* (IDA*) approach.

- Perform BFS from each shelter to precompute the shortest distance from every reachable cell.
- Estimate the minimum number of remaining instructions using the maximum distance among all robots.
- Start the search from this theoretical lower bound.
- Prune branches whenever the estimated remaining distance exceeds the available movement budget.
- Avoid redundant state exploration using the visited-state map.

The heuristic is admissible because a single broadcast instruction can reduce each robot's individual distance by at most one.

Additionally, each region is processed concurrently using a separate goroutine. Results are collected through a channel and multiplied together.

### Complexity

Let N be the number of cells, R the number of robots, D the optimal instruction sequence length, and S the maximum number of stored combined states within a search iteration.

| Complexity | Value |
|---|---|
| Distance precomputation | O(R · N) upper bound |
| Search time | O(R · 4ᴰ) worst case |
| Search space | O(N + R · (S + D)) |

Although the search retains exponential worst-case complexity, heuristic pruning and visited-state tracking significantly reduce unnecessary exploration.

## Running

```bash
go run *.go
```

Both parts are executed from the same entry point.