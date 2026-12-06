defmodule Results do
  def get_results(input) do
    light_connections =
      input
      |> String.trim()
      |> String.split()
      |> map_connection_count()

    corners =
      light_connections
      |> Enum.sort_by(&length(elem(&1, 1) |> elem(1)))
      |> Enum.take(4)
      |> MapSet.new(&elem(&1, 0))
      |> IO.inspect()

    beginning_coords =
      light_connections
      |> Map.put("1", {{47, 30}, Map.get(light_connections, "1") |> elem(1)})
      |> Map.put("2", {{29, 59}, Map.get(light_connections, "2") |> elem(1)})
      |> Map.put("3", {{56, 35}, Map.get(light_connections, "3") |> elem(1)})

    test_coords =
      light_connections
      |> Map.put("1", {{11,20}, Map.get(light_connections, "1") |> elem(1)})
      |> Map.put("2", {{10,22}, Map.get(light_connections, "2") |> elem(1)})
      |> Map.put("3", {{12,20}, Map.get(light_connections, "3") |> elem(1)})

    initial_coords = all_possible_coords(beginning_coords, "2026")
    other_ids = Map.keys(beginning_coords) -- ["1","2","3","2026"]
    start_search(beginning_coords, "2026", initial_coords, other_ids)
    |> IO.inspect()
  end

  defp map_connection_count(input) do
    Enum.reduce(input, %{}, fn line, map ->
      [id, connections] = String.split(line, "-")

      connections =
        connections
        |> String.split(",")

      map =
        Enum.reduce(connections, map, fn connection, map ->
          Map.update(map, id, {nil, [connection]}, fn {coord, connections} ->
            {coord, [connection | connections]}
          end)
          |> Map.update(connection, {nil, [id]}, fn {coord, connections} ->
            {coord, [id | connections]}
          end)
        end)

      map
    end)
  end

  defp traverse_map_center(connection_map, curr_lights, seen \\ MapSet.new()) do
    new_lights =
      for id <- curr_lights, next_light <- elem(connection_map[id], 1), into: MapSet.new() do
        next_light
      end

    unseen = MapSet.difference(new_lights, seen)

    case MapSet.size(unseen) do
      0 ->
        Enum.find_value(connection_map, fn {id, {_coords, lights}} ->
          if MapSet.new(lights) == new_lights, do: id
        end)

      _ ->
        traverse_map_center(connection_map, unseen, MapSet.union(seen, unseen))
    end
  end

  defp traverse_to_point(connection_map, target_light, curr_lights, seen \\ MapSet.new(), distance \\ 0) do
    if MapSet.member?(curr_lights, target_light) do
      distance
    else
      seen = MapSet.union(seen, curr_lights)
        new_lights =
          for id <- curr_lights, next_light <- elem(connection_map[id], 1), not MapSet.member?(seen, next_light), into: MapSet.new() do
            next_light
          end
        traverse_to_point(connection_map, target_light, new_lights, seen, distance + 1)
    end
  end

  defp all_possible_coords(connection_map, target_light) do
    id_1_distance = traverse_to_point(connection_map, target_light, MapSet.new(["1"]))
    id_2_distance = traverse_to_point(connection_map, target_light, MapSet.new(["2"]))
    id_3_distance = traverse_to_point(connection_map, target_light, MapSet.new(["3"]))
    coords_1 = get_circle_coords(Map.get(connection_map, "1") |> elem(0), id_1_distance)
    coords_2 = get_circle_coords(Map.get(connection_map, "2") |> elem(0), id_2_distance)
    coords_3 = get_circle_coords(Map.get(connection_map, "3") |> elem(0), id_3_distance)
    MapSet.intersection(coords_1, coords_2)
    |> MapSet.intersection(coords_3)
  end

  defp start_search(_connection_map, _target, candidates, []), do: candidates
  defp start_search(connection_map, target, candidates, [id | rest]) do
    if MapSet.size(candidates) == 1 do
      candidates
    else
      lights = all_possible_coords(connection_map, id)

      {new_map, new_candidates} = 
        if MapSet.size(lights) == 1 do
          [coord] = MapSet.to_list(lights)
          connection_map = Map.put(connection_map, id, {coord, elem(connection_map[id], 1)})
          distance = traverse_to_point(connection_map, target, MapSet.new([id]))
          circle = get_circle_coords(coord, distance)
          {connection_map, MapSet.intersection(candidates, circle)}
        else
          {connection_map, candidates}
        end
      start_search(new_map, target, new_candidates, rest)
    end
  end

  defp get_circle_coords({cy, cx}, distance) do
    for dy <- -distance..distance,
        dx <- -distance..distance,
        abs(dy) + abs(dx) == distance,
        into: MapSet.new() do
      {cy + dy, cx + dx}
    end
  end
end

{:ok, input} = File.read("input")
Results.get_results(input)
