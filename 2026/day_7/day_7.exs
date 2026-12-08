#Only part 1 solved so far
defmodule Result do
  def get_result(input) do
    input = String.trim(input)
    instruction_map = String.split(input, "\n")
                      |> Map.new(fn instruction ->
                        instruction = instruction
                        |> String.split(" is ")
                        map_key = String.to_atom(Enum.at(instruction, 0))
                        assignment = Enum.at(instruction, 1)
                        assignment = case String.contains?(assignment, "at ") do
                          true -> 
                            "at " <> coords = assignment
                            [x, y] = String.split(coords, ",", trim: true)
                            [{String.to_integer(x), String.to_integer(y)}, assignment]
                          _ -> [nil, assignment]
                        end
                          {map_key, assignment}
                      end)
                   |> IO.inspect()
    |> IO.inspect()
    [map, part1] = find_coords instruction_map, :SHOVEL
    part1 |> IO.inspect()
    map |> Map.get(:PHVTJ) |> IO.inspect()
    [map, part2] = find_coords instruction_map, :BGV
    part2 |> IO.inspect()
    map |> Map.filter(fn {key, [coords, assignment]} ->
      is_nil(coords)
    end)
    |> IO.inspect()
  end


  defp find_coords(map, key) do
    [coords, instructions] = map[key]
    case coords do
      nil -> evaluate_instruction instructions, map
      _ -> [map, coords]
    end
  end

  defp evaluate_instruction(instruction, map) do
    case String.contains?(instruction, " from ") do
      true -> 
        [coords, key] = String.split(instruction, " from ")
        [x1, y1] = String.replace(coords, "+", "") |> String.split(",") 
        [map, {x2, y2}] = find_coords(map, String.to_atom(key))
        x = String.to_integer(x1) + x2
        y = String.to_integer(y1) + y2
        [Map.put(map, key, [{x, y}, [instruction]]), {x, y}]
      false -> 
        "between " <> instruction = instruction
        [key1, key2] = String.split(instruction, " and ")
        [map, {x1, y1}] = find_coords(map, String.to_atom(key1))
        [map, {x2, y2}] = find_coords(map, String.to_atom(key2))
        x = case x1 > x2 do
          true -> x1 - Kernel.div(abs(x1 - x2), 2)
          false -> x2 - Kernel.div(abs(x1 - x2), 2)
        end
        y = case y1 > y2 do
          true -> y1 - Kernel.div(abs(y1 - y2), 2)
          false -> y2 - Kernel.div(abs(y1 - y2), 2)
        end
        [Map.put(map, key1, [{x1, y1}, instruction]) |> Map.put(key2, [{x2, y2}, instruction]), {x, y}]
    end
  end
end

{:ok, input} = File.read "input"
Result.get_result input
