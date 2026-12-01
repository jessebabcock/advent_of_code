{:ok, item_file} = File.read("input")
#Desc for part 1, asc for part 2
item_file = String.split(item_file)
            |> Enum.frequencies()
            |> Enum.sort_by(fn {_item, count} -> count end, :asc)
res = Enum.take(item_file, 3)
      |> Enum.reduce(1, fn {item, _count}, acc -> String.to_integer(item) * acc end)
IO.inspect res
