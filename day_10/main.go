package day10

import "fmt"

func main() {
	regions := readInput("input.txt")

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

	fmt.Println(result)
}
