defmodule Result do
  def get_result(input) do
    input = String.split(input, "\n", trim: true)
    ["Seed: " <> seed, "Password start: " <> target_start, "Password length: " <> target_length] = input
    target_start = String.to_integer(target_start)
    target_length = String.to_integer(target_length)
    seed = String.to_charlist(seed)
    IO.inspect {seed, target_length, target_start}
    get_password(seed, target_start, target_length) |> IO.inspect()
    get_password(seed, target_start + 100000000000000, target_length) |> IO.inspect()
  end

  defp find_character(step, seed_length, position) do
    lower = seed_length + div((step - 1) * step, 2)
    upper = seed_length + div((step + 1) * step, 2)
    if lower <= position and position < upper do
      step
    else
      find_character(step + 1, seed_length, position)
    end
  end

  defp get_char(seed, position, seed_length) do
    case seed_length > position do
      true -> Enum.at(seed, position)
      false ->
        step = 2 * (position - seed_length)
               |> :math.sqrt()
               |> trunc()
               |> Kernel.-(1)
               |> find_character(seed_length, position)
        idx = position - seed_length - div((step - 1) * step, 2)
        new_idx = step * 2 - 2 - idx
        get_char(seed, new_idx, seed_length)
    end
  end
  defp get_password(seed, target_start, target_length) do
    seed_length = length(seed)
    password = Enum.reduce(0..(target_length - 1), ~c"", fn n, password ->
      [get_char(seed, target_start + n - 1, seed_length) | password]
    end)
    |> Enum.reverse()
  end
end

{:ok, input} = File.read "input"
Result.get_result input
