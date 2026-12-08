defmodule Main do
  @next_color %{"r" => "o", "o" => "y", "y" => "g", "g" => "b", "b" => "v", "v" => "r"}

  def main do
    "input-large.txt" |> parse_input() |> walk("r")
  end

  def walk(program, colors, cnt \\ 0)

  def walk([], _colors, cnt), do: cnt

  def walk([p | program], c, cnt) do
    c = @next_color[c]

    if c == p do
      walk(program, c, cnt + 1)
    else
      walk([p | program], c, cnt + 1)
    end
  end

  def parse_input(path), do: path |> File.read!() |> String.trim() |> String.codepoints()
end

Main.main() |> IO.puts()

# 16 - input-small.txt answer
# 3840 - input-large.txt answer
