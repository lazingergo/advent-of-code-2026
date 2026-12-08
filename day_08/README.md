# Day 08 — Word Pass

[Advent of Code 2026 – Day 8](https://adventofcode.com/2026/day/8)

## Programming Language

**C++**

## Part 1

### Problem

Generate a growing string from an initial seed by repeatedly copying, reversing, and appending substrings.

Extract the password using the given starting position and length.

### Approach

- Initialize the sequence with the original seed.
- At step `i`, extract `i` characters starting from position `i`.
- Reverse the extracted substring and append it to the sequence.
- Repeat until the sequence is long enough to contain the entire password.
- Extract the password using `substr()`.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(P) |
| Space | O(P) |

Where `P` is the largest required character position.

## Part 2

### Problem

Repeat the password extraction process after increasing the starting position by `100000000000000`.

The resulting sequence is too large to construct and store in memory.

### Approach

Instead of constructing the sequence, trace each character's position back to the original seed.

At step `n`, exactly `n` characters are appended. Therefore, the total sequence length follows the triangular number formula:

```text
L(n) = S + n * (n + 1) / 2
```

Where `S` is the length of the original seed.

Using the quadratic formula, determine the step in which a character at position `p` was appended:

```text
n = ceil((sqrt(1 + 8 * (p - S)) - 1) / 2)
```

Since the appended substring is reversed, its last character corresponds to position `n` in the original sequence.

The distance from the end of the sequence can therefore be used to calculate the character's previous position:

```text
p = n + L(n) - p
```

Repeat this process until the position falls within the original seed.

Each iteration reduces the position to approximately its square root in order of magnitude, making it possible to resolve extremely large positions in only a few iterations.

The password is constructed by independently resolving each of its characters.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(K · log log P) |
| Auxiliary space | O(1) |
| Output space | O(K) |

Where:

- `K` is the password length.
- `P` is the largest required character position.

## Running

### Part 1

```bash
g++ -O2 part1.cpp -o part1
./part1
```

### Part 2

```bash
g++ -O2 part2.cpp -o part2
./part2
```