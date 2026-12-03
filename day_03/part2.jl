function solve_p2()

    # read the forest
    lines = filter(!isempty, readlines("input.txt"))
    forest = stack(lines; dims=1)

    points = Tuple{Int, Int}[]

    n, m = size(forest)

    # collect the coordinates of all trees
    for i in 1:n
        for j in 1:m
            if forest[i,j] == '#'
                push!(points, (i,j))
            end
        end
    end

    squares = 0

    # use a set for average O(1) point lookup
    points_set = Set(points)

    k = length(points)

    # examine each distinct point pair exactly once
    for i in 1:k-1
        for j in i+1:k
            ax, ay = points[i]
            bx, by = points[j]

            # calculate the side vector
            vx = bx - ax
            vy = by - ay

            # rotate by 90 degrees and check the remaining corners
            C = (bx - vy, by + vx)
            D = (ax - vy, ay + vx)

            if C in points_set && D in points_set
                squares += 1
            end

            # rotate by -90 degrees and check the remaining corners
            C = (bx + vy, by - vx)
            D = (ax + vy, ay - vx)

            if C in points_set && D in points_set
                squares += 1
            end
        end
    end

    # each square is counted four times, once for each side
    println(div(squares, 4))
end

solve_p2()