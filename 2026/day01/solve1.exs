defmodule Main do
  def main() do
    "input-large.txt"
    |> parse_input()
    |> Enum.frequencies()
    |> Enum.map(fn {num, cnt} -> {cnt, num} end)
    |> Enum.sort(:desc)
    |> Enum.take(3)
    |> Enum.map(fn {_cnt, num} -> num end)
    |> Enum.product()
  end

  def parse_input(path) do
    path |> File.read!() |> String.split() |> Enum.map(&String.to_integer/1)
  end
end

Main.main() |> IO.puts()

# 392977760 - input-large.txt answer
