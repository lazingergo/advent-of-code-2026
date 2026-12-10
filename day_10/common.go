package day10

import (
	"bufio"
	"os"
)

func readInput(path string) [][][]rune {
	file, err := os.Open(path)

	if err != nil {
		panic(err)
	}

	defer file.Close()

	scanner := bufio.NewScanner(file)

	var regions [][][]rune

	var matrix [][]rune

	for scanner.Scan() {
		line := scanner.Text()

		// store the current region at an empty line

		if line == "" {
			if len(matrix) > 0 {
				regions = append(regions, matrix)
				matrix = nil
			}

			continue
		}

		matrix = append(matrix, []rune(line))
	}

	if len(matrix) > 0 {
		regions = append(regions, matrix)
	}

	if err := scanner.Err(); err != nil {
		panic(err)
	}

	return regions
}

type Point struct {
	Row int
	Col int
}

// collect the positions of all robots and shelters
func findPositions(matrix [][]rune) ([]Point, []Point) {

	var robots []Point
	var shelters []Point

	n := len(matrix)
	m := len(matrix[0])

	for i := range n {
		for j := range m {
			if matrix[i][j] == '@' {
				robots = append(robots, Point{i, j})
			} else if matrix[i][j] == 'S' {
				shelters = append(shelters, Point{i, j})
			}
		}
	}

	return robots, shelters
}

var directions = []Point{
	{-1, 0}, // up
	{0, 1},  // right
	{1, 0},  // down
	{0, -1}, // left
}
