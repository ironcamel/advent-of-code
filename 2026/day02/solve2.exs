defmodule Main do
  @pattern "roygbv"

  def main do
    "input-large.txt"
    |> parse_input()
    |> walk(String.codepoints(@pattern), 0)
  end

  def dist(a, a), do: 6

  def dist(a, b) do
    (@pattern <> @pattern)
    |> String.codepoints()
    |> Enum.drop_while(fn c -> c != a end)
    |> Enum.find_index(fn c -> c == b end)
  end

  def max_distances(a) do
    max_distances(a, String.codepoints(@pattern))
  end

  def max_distances(a, [c | colors]) do
    if a == c do
      Enum.reverse(colors ++ [c])
    else
      max_distances(a, colors ++ [c])
    end
  end

  def walk([], _colors, cnt), do: cnt

  def walk(program, [c | _colors], cnt) do
    p = Enum.find(max_distances(c), fn x -> Enum.member?(program, x) end)
    colors = shift_colors(String.codepoints(@pattern), p)
    program = List.delete(program, p)
    walk(program, colors, cnt + dist(c, p))
  end

  def shift_colors([c | colors], c), do: [c | colors]
  def shift_colors([c | colors], d), do: shift_colors(colors ++ [c], d)

  def parse_input(path), do: path |> File.read!() |> String.trim() |> String.codepoints()
end

Main.main() |> IO.puts()

# 6493 - input-large.txt answer
