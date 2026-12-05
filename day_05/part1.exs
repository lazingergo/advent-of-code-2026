Code.require_file("microwave.exs", __DIR__)

defmodule Part1 do
    # stop after the maximum number of button presses
    def part1_bfs(_current, visited, _buttons, 0) do
        visited
    end

    def part1_bfs(current, visited, buttons, remaining) do
        # generate all reachable states
        results =
            for value <- current, button <- buttons do
                Microwave.press_button(value, button)
            end

        # keep only previously unseen states
        next =
            results
            |> MapSet.new()
            |> MapSet.difference(visited)

        # update visited states
        visited = MapSet.union(visited, next)

        # process the next level
        part1_bfs(next, visited, buttons, remaining - 1)
    end
end

# read input
buttons = Microwave.read_buttons("input.txt")

# initialize search states
current = MapSet.new([0])
visited = MapSet.new([0])

# execute search
result = Part1.part1_bfs(current, visited, buttons, 3)

IO.puts(Enum.sum(result))
