# Day 05 — Rhythmic Factory

[Advent of Code 2026 – Day 5](https://adventofcode.com/2026/day/5)

## Programming Language

**Elixir**

Elixir was chosen for its functional programming features, immutable data structures, pattern matching, and recursive approach to graph traversal.

## Part 1

### Problem

Starting from the number `0` on a microwave display, determine all distinct numbers that can be reached by pressing the available buttons at most three times.

The answer is the sum of all reachable distinct numbers.

### Approach

- Parse the button instructions from the input file.
- Represent each button as an operation that transforms the current number.
- Use Breadth-First Search (BFS), starting from `0`.
- Generate all possible values by applying every button to each value in the current BFS level.
- Use `MapSet` to eliminate duplicates and previously visited states.
- Stop after three BFS levels and calculate the sum of all visited values.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(b³ · c) |
| Space | O(b³) |

Where:

- `b` is the number of available buttons.
- `c` is the maximum cost of executing a button operation.

### Running

```bash
elixir part1.exs
```

## Part 2

### Problem

Determine all distinct numbers reachable using an unlimited number of button presses, without exceeding the maximum display value of `9999`.

The answer is the sum of all reachable distinct numbers.

### Approach

- Reuse the button parsing and execution functions from `microwave.exs`.
- Perform BFS without a fixed depth limit.
- Discard generated values greater than `9999`.
- Use `MapSet` to track visited states and prevent repeated exploration.
- Continue until no new valid states can be reached.
- Calculate the sum of all visited values.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(n · b · c) |
| Space | O(n · b) |

Where:

- `n` is the number of reachable valid states (at most 10,000).
- `b` is the number of available buttons.
- `c` is the maximum cost of executing a button operation.

### Running

```bash
elixir part2.exs
```