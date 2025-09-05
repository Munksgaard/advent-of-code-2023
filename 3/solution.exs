defmodule Day3 do
  def sample,
    do: """
    467..114..
    ...*......
    ..35..633.
    ......#...
    617*......
    .....+.58.
    ..592.....
    ......755.
    ...$.*....
    .664.598..
    """

  def foo({line, i}), do: foo(line, i, 0, <<>>, [])

  def foo(<<".", rest::binary>>, i, j, <<>>, acc), do: foo(rest, i, j + 1, <<>>, acc)

  def foo(<<".", rest::binary>>, i, j, current_string, acc) do
    foo(
      rest,
      i,
      j + 1,
      <<>>,
      [
        {:number, i, j - String.length(current_string), j - 1, String.to_integer(current_string)}
        | acc
      ]
    )
  end

  def foo(<<c, rest::binary>>, i, j, current_string, acc) when ?0 <= c and c <= ?9 do
    foo(rest, i, j + 1, <<current_string::binary, c>>, acc)
  end

  def foo(<<c, rest::binary>>, i, j, <<>>, acc) do
    foo(rest, i, j + 1, <<>>, [{:symbol, i, j} | acc])
  end

  def foo(<<c, rest::binary>>, i, j, current_string, acc) do
    foo(
      rest,
      i,
      j + 1,
      <<>>,
      [
        {:number, i, j - String.length(current_string), j - 1, String.to_integer(current_string)},
        {:symbol, i, j} | acc
      ]
    )
  end

  def foo(<<>>, i, j, <<>>, acc), do: acc

  def foo(<<>>, i, j, current_string, acc) do
    [
      {:number, i, j - String.length(current_string), j - 1, String.to_integer(current_string)}
      | acc
    ]
  end

  def adjacent({:number, i, j_start, j_end, n}, {:symbol, i_symbol, j_symbol}) do
    abs(i_symbol - i) <= 1 and j_start - 1 <= j_symbol and j_symbol <= j_end + 1
  end

  def solve1(input) do
    all =
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.with_index()
    |> Enum.flat_map(&foo/1)

    symbols = Enum.filter(all, &match?({:symbol, _, _}, &1))
    numbers = Enum.filter(all, &match?({:number, _, _, _, _}, &1))

    numbers
    # |> tap(&dbg(length(&1)))
    # |> Enum.filter(fn number -> Enum.any?(symbols, &adjacent(number, &1)) |> tap(fn x -> if(!x, do: dbg(number)) end) end)
    # |> tap(&dbg(length(&1)))
    |> Enum.map(fn {:number, _, _, _, n} -> n end)
    |> Enum.sum()
  end
end
