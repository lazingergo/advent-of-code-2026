# Day 04 — Perilous Pier

[Advent of Code 2026 – Day 4](https://adventofcode.com/2026/day/4)

## Programming Language

**Haskell**

Haskell was chosen because of its functional approach to list processing, pattern matching, and recursion.

## Part 1

### Problem

Find the shortest repeating instruction sequence for each barcode, where `?` represents an unknown color, and calculate the sum of their minimum lengths.

### Approach

Counted the distinct known colors in each barcode to determine the lower bound of the instruction length.

Tested increasing period lengths by grouping characters at equal intervals using a recursive function. A period is valid if every group contains at most one distinct known color.

The first valid period is the minimum instruction length. The results are summed across all barcodes.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n³) |
| Space | O(n) |

Where `n` is the length of an individual barcode. The time complexity is an upper bound for the recursive implementation.

### Running

Run from the `day_04` directory. This GHC installation requires `-dynamic`;
with a complete default GHC installation, it can be omitted. Add `-O2` for
optimization if needed. Part 1 requires `-main-is Part1` because its module
is named `Part1` so Part 2 can import it.

```bash
ghc -dynamic Part1.hs -main-is Part1 -o part1
./part1
```

## Part 2

### Problem

Find the shortest repeating instruction sequence for the single giant barcode obtained by concatenating all input lines.

### Approach

Concatenated all input lines into a single barcode and reused the recursive algorithm from Part 1 through a Haskell module import.

The original algorithm remains unchanged, as the only difference is the structure of the input.

### Complexity

| Metric | Complexity |
|---|---|
| Time | O(n³) |
| Space | O(n) |

Where `n` is the total length of the concatenated barcode. The time complexity is an upper bound.

### Running

```bash
ghc -dynamic Part2.hs -o part2
./part2
```
