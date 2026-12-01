# Day 01 — Dusty Shed

[Advent of Code 2026 – Day 1](https://adventofcode.com/2026/day/1)

## Programming Language

**AWK (GNU AWK)**

AWK was chosen because of its built-in support for text processing, automatic input handling and associative arrays.

## Part 1

### Problem

Find the three most frequently occurring IDs in the input and calculate their product.

### Approach
Used an associative array to count the occurrences of each ID and identified the three most frequent IDs in a single pass without sorting.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n) |
| Space | O(k) |

Where:
- `n` is the total number of IDs.
- `k` is the number of unique IDs.

### Running

```bash
awk -f part1.awk input.txt
```

## Part 2

### Approach

Same approach as Part 1, but finding the three least frequent IDs instead of the most frequent ones.

### Complexity

Same as Part 1.

### Running

    awk -f part2.awk input.txt