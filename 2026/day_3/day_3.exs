# i am fucking cooked on day 3 lmao, did part 1 by calculating distances of previous tree positions but rotation
# fucked everything up so i had to see what other people did
# need to add caching because of double counting but we take those i guess
defmodule Results do
  def get_result(input) do
    {_, points} =
      input
      |> Enum.reduce({0, []}, fn line, {row, points} ->
        line =
          line
          |> String.to_charlist()
          |> Enum.with_index()
          |> Enum.map(fn {char, idx} ->
            if <<char::utf8>> == "#" do
              {row, idx}
            end
          end)
          |> Enum.reject(&is_nil/1)

        {row + 1, line ++ points}
      end)

    get_squares(points) |> Kernel.div(2) |> IO.puts()
  end

  defp get_squares(points) do
    count =
      Enum.reduce(0..(length(points) - 2), 0, fn first_point, squares ->
        count =
          Enum.reduce((first_point + 1)..(length(points) - 1), 0, fn second_point, acc ->
            {first_y, first_x} = Enum.at(points, first_point)
            {second_y, second_x} = Enum.at(points, second_point)
            dx = first_x - second_x
            dy = first_y - second_y
            third_point = {second_y - dx, second_x + dy}
            fourth_point = {first_y - dx, first_x + dy}

            if third_point in points and
                 fourth_point in points do
              acc + 1
            else
              acc
            end
          end)

        squares + count
      end)

    count
  end
end

{:ok, input} = File.read("input")
input = String.split(input)

Results.get_result(input)
