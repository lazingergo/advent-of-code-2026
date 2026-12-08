# Day 06 — Obscured Airfield

[Advent of Code 2026 – Day 6](https://adventofcode.com/2026/day/6)

## Programming Language

**Rust**

## Part 1

### Problem

Find the center node of a square grid represented as an undirected graph.

### Approach

- Build the graph using `HashMap` and `HashSet`.
- Identify the four corners as nodes with exactly two neighbors.
- Perform Breadth-First Search (BFS) from each corner.
- Find the node that has equal distances from all four corners.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Time | O(V + E) |
| Space | O(V + E) |

## Part 2

### Problem

Determine the absolute coordinates of node `2026` using the graph structure and the known coordinates of three reference nodes.

### Approach

Reuse the BFS distance maps from Part 1 to reconstruct a relative coordinate system.

Select an arbitrary corner `A` as the origin and its nearest corner `B` as the endpoint of the x-axis. The distance between these corners gives the side length `L`.

Since shortest path distances in a regular grid correspond to Manhattan distances, the relative coordinates of any node can be calculated using its distances from the two selected corners:

```text
x = (da - db + L) / 2
y = da - x
```

Where `da` and `db` are the distances from corners `A` and `B`.

The relative coordinate system may be rotated or reflected compared to the absolute coordinate system. There are eight possible orientations of a square: four rotations and four reflections.

For each orientation:

- Transform the relative coordinates of the three reference nodes.
- Calculate the translation vector using the known coordinates of node `1`.
- Verify that nodes `2` and `3` match their known absolute coordinates.
- Apply the correct transformation and translation to node `2026`.

This approach avoids reconstructing the entire grid. Only the relative coordinates of the three reference nodes and the target node are needed.

### Complexity

| Metric | Complexity |
| :--- | :--- |
| Preprocessing time | O(V + E) |
| Coordinate reconstruction time | O(1) |
| Total time | O(V + E) |
| Total space | O(V + E) |

Where `V` is the number of vertices and `E` is the number of edges.

After BFS preprocessing, the coordinate reconstruction requires only a fixed number of arithmetic operations, hash map lookups, and transformations.

## Running

```bash
rustc -O src/main.rs -o main
./main
```

The program prints the solutions to both parts.