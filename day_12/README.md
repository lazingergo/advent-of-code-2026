# Day 12 — Unfathomable Workshop

[Advent of Code 2026 – Day 12](https://adventofcode.com/2026/day/12)

## Programming Language

**Java**

## Part 1

### Problem

The input describes different room types, each containing two matrices: a recursive room layout and a traditional floor plan.

Starting from room `T`, the workshop must be recursively expanded eight times before replacing each room with its actual floor plan.

The goal is to find the minimum number of steps required to travel from any walkable cell on the leftmost column to any walkable cell on the rightmost column.

### Key Observation

Each traditional room has exactly four doors, one in the middle of each side. Instead of storing the entire floor plan, a room can be represented by the shortest distances between these doors.

An additional observation about the input is that, after combining smaller rooms into a larger room, only the four central outer doors can participate in connections between distinct outer doors.

Furthermore, the connectivity between these central doors follows the same pattern as in the original room type. Only the distances change.

This allows the same 4×4 distance matrix representation to be reused at every recursive level.

### Approach

- Read and store all room types and their corresponding matrices.
- Use BFS to calculate the shortest distances between the four doors of each traditional room.
- Store these distances in a 4×4 matrix for each room type.
- Construct a weighted graph from the recursive room layout, representing each smaller room using four vertices.
- Connect doors within each room using the previously calculated distances.
- Connect adjacent rooms using edges with a weight of 1.
- Use Dijkstra's algorithm to calculate the shortest distances between the four central outer doors.
- Repeat this process for nine levels, using the distance matrices from the previous level.
- Return the distance between the left and right central doors of room `T`.

The complete workshop is never explicitly constructed. Instead, only the information required to calculate shortest paths is preserved at each level.

### Complexity

Let R be the number of room types, N the side length of the room matrices, and D the number of processed recursive levels.

| Complexity | Value |
|---|---|
| BFS precomputation | O(R · N²) |
| Graph construction | O(N²) per room |
| Dijkstra | O(N² log N) per search |
| Total time | O(D · R · N² log N) |
| Space | O(R · N²) |

Although the workshop grows exponentially, the number of stored distances remains constant between levels, and the execution time grows linearly with the number of recursive levels for fixed room templates.

The solution relies on the specific connectivity properties of the puzzle input.

## Part 2

No additional algorithm or implementation is required.

The final star is awarded after completing the previous puzzles.

## Running

```bash
javac *.java
java Main
```
