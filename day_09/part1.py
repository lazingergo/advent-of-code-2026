DIRECTIONS = [
    (-1, 0),  # up
    (0, 1),   # right
    (1, 0),   # down
    (0, -1)   # left
]

SHAPES = {
    '|': {(-1, 0), (1, 0)},
    '-': {(0, -1), (0, 1)},
    'F': {(1, 0), (0, 1)},
    '7': {(1, 0), (0, -1)},
    'L': {(-1, 0), (0, 1)},
    'J': {(-1, 0), (0, -1)}
}

PRINT_TIMES = {
    '|': 2,
    '-': 3,
    'F': 5,
    '7': 7,
    'L': 11,
    'J': 13
}


# print the mainboard
def print_matrix(matrix):
    for line in matrix:
        print("".join(line))
    print()


# read the mainboard from the input file
def read_matrix(path):
    mainboard = []

    with open(path, "r") as file:
        for line in file:
            mainboard.append(list(line.strip()))

    return mainboard


# check whether a shape can be placed at the given position
def is_valid_shape(mainboard, row, col, shape):
    rows = len(mainboard)
    cols = len(mainboard[0])

    for dr, dc in DIRECTIONS:
        nr = row + dr
        nc = col + dc

        connected = (dr, dc) in SHAPES[shape]

        # check the boundaries
        if not (0 <= nr < rows and 0 <= nc < cols):
            if connected:
                return False
            continue

        neighbor = mainboard[nr][nc]

        # reject connections to obstructions
        if neighbor == '#':
            if connected:
                return False
            continue

        # skip unknown neighbors
        if neighbor == '.':
            continue

        # verify reciprocal connections
        neighbor_connected = (-dr, -dc) in SHAPES[neighbor]

        if connected != neighbor_connected:
            return False

    return True


# find all valid shapes for a damaged cell
def find_valid_shapes(mainboard, row, col):
    valid_shapes = []

    for shape in SHAPES:
        if is_valid_shape(mainboard, row, col, shape):
            valid_shapes.append(shape)

    return valid_shapes


# repair damaged cells until no further changes are possible
def fix_cells(mainboard):
    rows = len(mainboard)
    cols = len(mainboard[0])

    changed = True

    while changed:
        changed = False

        for row in range(rows):
            for col in range(cols):

                # skip known cells and obstructions
                if mainboard[row][col] != '.':
                    continue

                valid_shapes = find_valid_shapes(mainboard, row, col)

                # repair cells with exactly one possible shape
                if len(valid_shapes) == 1:
                    mainboard[row][col] = valid_shapes[0]
                    changed = True


# calculate the total printing time
def calculate_cost(mainboard):
    total = 0

    for row, line in enumerate(mainboard):
        for col, shape in enumerate(line):

            # skip damaged cells and obstructions
            if shape not in PRINT_TIMES:
                continue

            # calculate the position-dependent printing cost
            factor = 1 + row + 1000 * col

            total += PRINT_TIMES[shape] * factor

    return total


# solve part 1 using constraint propagation
def solve_part1(mainboard):
    fix_cells(mainboard)

    return calculate_cost(mainboard)


def main():
    mainboard = read_matrix("input.txt")

    print(solve_part1(mainboard))


if __name__ == "__main__":
    main()