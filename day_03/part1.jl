
function solve_p1()
    lines = filter(!isempty, readlines("input.txt"))
    forest = stack(lines; dims=1)

    n,m = size(forest)

    squares = 0

    for i in 1:(n-1)
        for j in 1:(m-1)
            if (forest[i,j] == '#')
                
                ii = i+1
                jj = j+1

                while ii<=n && jj<=m
                    if (forest[ii,jj] == '#' && forest[i,jj] == '#' && forest[ii,j] == '#')
                        squares += 1
                    end
                    
                    ii += 1
                    jj += 1
                end
            end
        end 
    end 

    println(squares)

end 


solve_p1()