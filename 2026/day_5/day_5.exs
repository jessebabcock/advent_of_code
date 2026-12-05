defmodule Result do
  def get_result(input) do
    operations =
      String.trim(input)
      |> String.replace(["[", "]"], "")
      |> String.split(" ")

    beginning = MapSet.new([0])

    beginning
    |> keep_iterating(beginning, operations)
    |> Enum.sum()
    |> IO.inspect()
  end

  defp keep_iterating(frontier, seen, operations) do
    if MapSet.size(frontier) == 0 do
      seen
    else
      next_frontier =
        for num <- frontier, operation <- operations, into: MapSet.new() do
          do_operation(num, operation)
        end

      unseen = MapSet.difference(next_frontier, seen)
      keep_iterating(unseen, MapSet.union(seen, unseen), operations)
    end
  end

  defp do_operation(acc, operation) do
    new_val =
      case operation do
        "bksp" ->
          Kernel.div(acc, 10)

        "oct" ->
          Integer.to_string(acc, 8) |> String.to_integer()

        "/" <> num ->
          Kernel.div(acc, String.to_integer(num))

        "*" <> num ->
          acc * String.to_integer(num)

        "+" <> num ->
          acc + String.to_integer(num)

        other ->
          case String.split(other, "->") do
            [num1, num2] ->
              String.replace(to_string(acc), num1, num2) |> String.to_integer()

            _ ->
              (to_string(acc) <> operation) |> String.to_integer()
          end
      end

    if new_val > 9999, do: acc, else: new_val
  end
end

{:ok, input} = File.read("input")
Result.get_result(input)
