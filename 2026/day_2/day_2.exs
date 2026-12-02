# did pretty bad on this but whatever, need to refactor this heavily lmao
#part 1
roy_map = %{r: 0, o: 1, y: 2, g: 3, b: 4, v: 5}
{:ok, instructions} = File.read("input")
instructions = String.trim(instructions)
               |> String.to_charlist()

{res, _x} = Enum.reduce(instructions, {0, ?r}, fn x, {acc, prev_char} ->
  if prev_char == x do
    {acc + 6, x}
  else
    move_count = (roy_map[String.to_atom(<<x :: utf8>>)] - roy_map[String.to_atom(<<prev_char :: utf8>>)])
    if move_count < 0 do
      {acc + move_count + 6, x} 
    else
      {acc + move_count, x} 
    end
  end
end)
IO.inspect res


#part 2 
roy_map = %{r: 6, o: 1, y: 2, g: 3, b: 4, v: 5}
instructions = Enum.sort_by(instructions, &(&1), fn x, y ->
  roy_map[String.to_atom(<<x::utf8>>)] > roy_map[String.to_atom(<<y::utf8>>)]
end)

{res, _x} = Enum.reduce(instructions, {0, ?r}, fn x, {acc, prev_char} ->
  if prev_char == x do
    {acc + 6, x}
  else
    move_count = (roy_map[String.to_atom(<<x :: utf8>>)] - roy_map[String.to_atom(<<prev_char :: utf8>>)])
    if move_count < 0 do
      {acc + move_count + 6, x} 
    else
      {acc + move_count, x} 
    end
  end
end)
IO.inspect res
