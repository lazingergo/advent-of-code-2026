package main

import "fmt"

func solvePart1(regions [][][]rune) {
	var result int64 = 1

	for _, matrix := range regions {
		robots, shelters := findPositions(matrix)

		total := 0

		for _, robot := range robots {
			distances := bfs(matrix, robot)

			for _, shelter := range shelters {
				if distance, reachable := distances[shelter]; reachable {
					total += distance
					break
				}
			}
		}

		result *= int64(total)
	}

	fmt.Println("Part1:", result)
}

func solvePart2(regions [][][]rune) int64 {
	var result int64 = 1

	results := make(chan int, len(regions))

	// start a separate goroutine for each region
	for i, matrix := range regions {
		go func(i int, matrix [][]rune) {
			steps := solveRegion(matrix)

			fmt.Printf("Region %d: %d\n", i, steps)

			results <- steps
		}(i, matrix)
	}

	// collect and multiply the results
	for range regions {
		result *= int64(<-results)
	}

	return result
}

func main() {
	regions := readInput("input.txt")

	solvePart1(regions)
	solvePart2(regions)
}
