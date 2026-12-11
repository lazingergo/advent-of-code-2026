package main

import "fmt"

// generate a unique key for the combined positions
func stateKey(positions []Point) string {
	return fmt.Sprint(positions)
}

// calculate distances from all shelters
func buildGoalDistances(matrix [][]rune) map[Point]int {
	_, shelters := findPositions(matrix)

	goalDistances := make(map[Point]int)

	for _, shelter := range shelters {
		distances := bfs(matrix, shelter)

		for point, distance := range distances {
			previous, exists := goalDistances[point]

			if !exists || distance < previous {
				goalDistances[point] = distance
			}
		}
	}

	return goalDistances
}

// estimate the minimum number of remaining instructions
func heuristic(positions []Point, goalDistances map[Point]int) int {
	longest := 0

	for _, position := range positions {
		distance := goalDistances[position]

		if distance > longest {
			longest = distance
		}
	}

	return longest
}

// recursively search within the remaining move limit
func search(
	matrix [][]rune,
	positions []Point,
	remaining int,
	visited map[string]int,
	goalDistances map[Point]int,
) bool {

	// prune states that cannot reach the goal within the remaining budget
	if heuristic(positions, goalDistances) > remaining {
		return false
	}

	// check whether all robots are in shelters
	if isGoal(matrix, positions) {
		return true
	}

	// stop when the move limit is reached
	if remaining == 0 {
		return false
	}

	key := stateKey(positions)

	// skip states already explored with an equal or larger move budget
	if previous, exists := visited[key]; exists && previous >= remaining {
		return false
	}

	visited[key] = remaining

	// try all four broadcast directions
	for _, direction := range directions {
		next := moveRobot(matrix, positions, direction)

		if search(matrix, next, remaining-1, visited, goalDistances) {
			return true
		}
	}

	return false
}

// move all robots in the same direction
func moveRobot(matrix [][]rune, positions []Point, direction Point) []Point {
	newPositions := make([]Point, len(positions))

	n := len(matrix)
	m := len(matrix[0])

	for i := range positions {
		current := positions[i]

		current.Row += direction.Row
		current.Col += direction.Col

		if current.Row >= 0 && current.Row < n &&
			current.Col >= 0 && current.Col < m &&
			matrix[current.Row][current.Col] != '#' {

			newPositions[i] = current
		} else {
			newPositions[i] = positions[i]
		}
	}

	return newPositions
}

// find the minimum number of broadcast instructions
func solveRegion(matrix [][]rune) int {
	robots, _ := findPositions(matrix)

	goalDistances := buildGoalDistances(matrix)

	// ensure that every robot can reach a shelter
	for _, robot := range robots {
		if _, reachable := goalDistances[robot]; !reachable {
			panic("robot cannot reach a shelter")
		}
	}

	// start searching from the theoretical minimum
	minimum := heuristic(robots, goalDistances)

	for limit := minimum; ; limit++ {
		visited := make(map[string]int)

		if search(matrix, robots, limit, visited, goalDistances) {
			return limit
		}
	}
}

// check whether all robots are in shelters
func isGoal(matrix [][]rune, positions []Point) bool {
	for i := range positions {
		if matrix[positions[i].Row][positions[i].Col] != 'S' {
			return false
		}
	}

	return true
}
