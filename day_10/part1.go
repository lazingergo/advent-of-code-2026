package day10

func bfs(matrix [][]rune, start Point) map[Point]int {
	queue := []Point{start}

	distances := make(map[Point]int)
	distances[start] = 0

	for (len(queue)) > 0 {
		current := queue[0]
		// drop
		queue = queue[1:]

		for _, direction := range directions {
			next := Point{
				current.Row + direction.Row,
				current.Col + direction.Col,
			}

			if (next.Row >= 0 && next.Row < len(matrix)) && (next.Col >= 0 && next.Col < len(matrix[0])) {
				_, visited := distances[next]

				if matrix[next.Row][next.Col] != '#' && !visited {
					distances[next] = distances[current] + 1
					queue = append(queue, next)
				}
			}
		}
	}

	return distances
}
