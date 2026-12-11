import sys

from part1 import (
    SHAPES,
    read_matrix,
    is_valid_shape,
    find_valid_shapes,
    fix_cells,
    calculate_cost
)


# check whether all traces form a single closed loop
def is_single_loop(mainboard):
    cells = []

    for row, line in enumerate(mainboard):
        for col, shape in enumerate(line):
            if shape != '#':
                cells.append((row, col))

    visited = set()
    stack = [cells[0]]

    while stack:
        row, col = stack.pop()

        if (row, col) in visited:
            continue

        shape = mainboard[row][col]

        # verify the connections
        if not is_valid_shape(mainboard, row, col, shape):
            return False

        visited.add((row, col))

        # follow both connections
        for dr, dc in SHAPES[shape]:
            stack.append((row + dr, col + dc))

    # verify that every trace belongs to the same loop
    return len(visited) == len(cells)


# check whether the new shape creates a premature loop
def has_premature_loop(mainboard, row, col, total_cells):
    visited = set()
    stack = [(row, col)]

    while stack:
        r, c = stack.pop()

        if (r, c) in visited:
            continue

        shape = mainboard[r][c]

        # the circuit is still open if an unknown cell is reached
        if shape == '.':
            return False

        visited.add((r, c))

        # follow the existing connections
        for dr, dc in SHAPES[shape]:
            stack.append((r + dr, c + dc))

    # reject closed loops that do not contain every trace
    return len(visited) < total_cells


# recursively explore valid shape combinations
def backtrack(mainboard, damaged_cells, index, total_cells):

    # validate the completed mainboard
    if index == len(damaged_cells):
        return is_single_loop(mainboard)

    row, col = damaged_cells[index]

    # try only locally valid shapes
    for shape in find_valid_shapes(mainboard, row, col):
        mainboard[row][col] = shape

        # reject premature loops before continuing
        if not has_premature_loop(mainboard, row, col, total_cells):
            if backtrack(mainboard, damaged_cells, index + 1, total_cells):
                return True

    # restore the cell when no valid solution is found
    mainboard[row][col] = '.'

    return False


# solve part 2 using backtracking and cycle detection
def solve_part2(mainboard):

    # repair all determinable cells using part 1
    fix_cells(mainboard)

    damaged_cells = []
    total_cells = 0

    # collect damaged cells and count all traces
    for row, line in enumerate(mainboard):
        for col, shape in enumerate(line):
            if shape != '#':
                total_cells += 1

            if shape == '.':
                damaged_cells.append((row, col))

    # adjust the recursion limit to the search depth
    sys.setrecursionlimit(max(1000, len(damaged_cells) + 100))

    return backtrack(mainboard, damaged_cells, 0, total_cells)


def main():
    mainboard = read_matrix("input.txt")

    if solve_part2(mainboard):
        print(calculate_cost(mainboard))
    else:
        print("no solution found")


if __name__ == "__main__":
    main()