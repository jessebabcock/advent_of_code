{:ok, item_file} = File.read("input")
item_file = String.split(item_file, "\n")
            |> Enum.frequencies()
            |> Enum.sort_by(fn {_item, count} -> count end, :desc)
res = Enum.take(item_file, 3)
      |> Enum.reduce(1, fn {item, _count}, acc -> String.to_integer(item) * acc end)
IO.inspect res
