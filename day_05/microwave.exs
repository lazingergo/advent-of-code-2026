defmodule Microwave do
    # parse button instructions

    def parse_button("*" <> number) do
        {:multiply, String.to_integer(number)}
    end

    def parse_button("/" <> number) do
        {:divide, String.to_integer(number)}
    end

    def parse_button("oct"), do: :octal

    def parse_button("bksp"), do: :backspace

    def parse_button(button) do
        case String.split(button, "->") do
            [a, b] -> {:replace, a, b}
            [a] -> {:append, String.to_integer(a)}
        end
    end

    # execute button instructions

    def press_button(value, {:multiply, n}), do: value * n

    def press_button(value, {:divide, n}), do: div(value, n)

    def press_button(value, :backspace), do: div(value, 10)

    def press_button(value, {:append, n}) do
        (Integer.to_string(value) <> Integer.to_string(n))
        |> String.to_integer()
    end

    def press_button(value, {:replace, a, b}) do
        value
        |> Integer.to_string()
        |> String.replace(a, b)
        |> String.to_integer()
    end

    def press_button(value, :octal) do
        value
        |> Integer.to_string(8)
        |> String.to_integer()
    end

    # read and parse input

    def read_buttons(path) do
        File.read!(path)
        |> String.split()
        |> Enum.map(fn button ->
            button
            |> String.trim_leading("[")
            |> String.trim_trailing("]")
            |> parse_button()
        end)
    end
end
