function solve_p1()

    # read the forest
    lines = filter(!isempty, readlines("input.txt"))
    forest = stack(lines; dims=1)

    n, m = size(forest)

    squares = 0

    # examine each tree as a potential top-left corner
    for i in 1:(n-1)
        for j in 1:(m-1)
            if forest[i,j] == '#'

                ii = i + 1
                jj = j + 1

                # move diagonally to examine all possible square sizes
                while ii <= n && jj <= m

                    # check whether the other three corners contain trees
                    if forest[ii,jj] == '#' && forest[i,jj] == '#' && forest[ii,j] == '#'
                        squares += 1
                    end

                    # increase the side length by one
                    ii += 1
                    jj += 1
                end
            end
        end
    end

    # each square is counted exactly once from its top-left corner
    println(squares)

end

solve_p1()