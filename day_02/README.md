# Day 02 — Fulminating Farmland

[Advent of Code 2026 – Day 2](https://adventofcode.com/2026/day/2)

## Programming Language

**Prolog (SWI-Prolog)**

Prolog was chosen because of its support for facts, rules, and recursive list processing.

## Part 1

### Problem

Calculate the total distance traveled by the robot following the given color instructions.

### Approach

Used facts to represent color positions and rules to calculate distances within the cycle. The total distance is accumulated using tail recursion.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n) |
| Space | O(n) |

Where `n` is the number of instructions.

### Running

```bash
swipl part1.pl
```

```prolog
?- main_p1(TotalDist).
```

## Part 2

### Problem

Rearrange the instructions by always selecting the color that produces the longest possible next movement.

### Approach

Used color frequencies and exploited the cyclic nature of the color sequence. Processing colors in reverse cyclic order (`r, v, b, g, y, o`), starting from red, guarantees the greedy selection without repeatedly searching for the maximum distance.

All occurrences of each color are processed together, skipping colors with zero occurrences. The first occurrence requires a calculated distance, while each additional occurrence requires a full cycle of 6 steps.

This eliminates repeated maximum searches and avoids explicitly rearranging the input.

The distance calculation rules from Part 1 are reused.

### Complexity

Same as Part 1.

### Running

```bash
swipl part2.pl
```

```prolog
?- main_p2(TotalDist).
```