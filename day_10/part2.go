package main

import (
	"fmt"
)

type State struct {
	Positions []Point
}

// generate a unique key for the combined positions
func stateKey(positions []Point) string {
	return fmt.Sprint(positions)
}

func search(
	matrix [][]rune,
	positions []Point,
	remaining int,
	visited map[string]int,
) bool {

	// check whether all robots are in shelters
	if isGoal(matrix, positions) {
		return true
	}

	// stop when move limit is reached

	if remaining == 0 {
		return false
	}

	key := stateKey(positions)

	// skip states already explored with an equal or larger move budget
	if previous, exists := visited[key]; exists && previous >= remaining {
		return false
	}

	visited[key] = remaining

	for _, direction := range directions {
		next := moveRobot(matrix, positions, direction)

		if search(matrix, next, remaining-1, visited) {
			return true
		}
	}

	return false
}

func moveRobot(matrix [][]rune, positions []Point, direction Point) []Point {

	newPositions := make([]Point, len(positions))

	n := len(matrix)
	m := len(matrix[0])

	for i := range positions {
		current := positions[i]

		current.Row += direction.Row
		current.Col += direction.Col

		if current.Row >= 0 && current.Row < n && current.Col >= 0 && current.Col < m && matrix[current.Row][current.Col] != '#' {
			newPositions[i] = current
		} else {
			newPositions[i] = positions[i]
		}
	}

	return newPositions

}

func solveRegion(matrix [][]rune) int {
	robots, _ := findPositions(matrix)

	for limit := 0; ; limit++ {
		visited := make(map[string]int)

		if search(matrix, robots, limit, visited) {
			return limit
		}
	}
}

func isGoal(matrix [][]rune, positions []Point) bool {

	for i := range positions {
		if matrix[positions[i].Row][positions[i].Col] != 'S' {
			return false
		}
	}
	return true
}
