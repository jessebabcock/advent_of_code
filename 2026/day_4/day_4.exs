defmodule Results do
  def get_result(input) do
      input
      |> part_1()
      input
      |> part_2()
  end

  defp part_2(lines) do
    lines
    |> Enum.join()
    |> find_min()
    |> IO.inspect()
  end

  defp part_1(lines) do
    lines
    |> Enum.map(&find_min/1)
    |> Enum.sum()
    |> IO.inspect()
  end

  defp find_min(line) do
    line = String.to_charlist(line)
    len = length(line)
    Enum.find(1..len, fn period ->
      Enum.all?(0..(period - 1), fn start_pos ->
        line
        |> Enum.drop(start_pos)
        |> Enum.take_every(period)
        |> Enum.reject(&(&1 == ??))
        |> Enum.uniq()
        |> length() <= 1
      end)

    end)
  end
end

{:ok, input} = File.read("input")
input = String.split(input)
{:ok, test} = File.read("test")

Results.get_result(input)
