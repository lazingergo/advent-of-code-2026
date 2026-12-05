Code.require_file("microwave.exs", __DIR__)

defmodule Part2 do
    def part2_bfs(current, visited, buttons) do
        # stop when no new states are available
        if MapSet.size(current) == 0 do
            visited
        else
            # generate all reachable states
            results =
                for value <- current, button <- buttons do
                    Microwave.press_button(value, button)
                end

            # discard invalid and previously visited states
            next =
                results
                |> Enum.filter(&(&1 <= 9999))
                |> MapSet.new()
                |> MapSet.difference(visited)

            # update visited states
            visited = MapSet.union(visited, next)

            # process the next level
            part2_bfs(next, visited, buttons)
        end
    end
end

# read input
buttons = Microwave.read_buttons("input.txt")

# initialize search states
current = MapSet.new([0])
visited = MapSet.new([0])

# execute search
result = Part2.part2_bfs(current, visited, buttons)

IO.puts(Enum.sum(result))
