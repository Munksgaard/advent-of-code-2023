defmodule Day2 do
# Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
# Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
# Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
# Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
# Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green

  def sample, do: """
  Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
  Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
  Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
  Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
  Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
  """


  defp char_to_int(c) when is_integer(c) and ?0 <= c and c <= ?9 do
    c - ?0
  end

  def maxes, do: %{"r" => 12, "g" => 13, "b" => 14}

  def solve1(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.reduce(0, fn line, acc ->
      Regex.scan(~r/([0-9]+) (r|g|b)/, line)
      |> Enum.reduce(true, fn [_, n, color], acc -> acc and String.to_integer(n) <= maxes()[color] end)
      |> if do
        [_, id] = Regex.run(~r/Game ([0-9]+)/, line)
        acc + String.to_integer(id)
      else
        acc
      end
    end)
  end

  def solve2(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(fn line ->
      Regex.scan(~r/([0-9]+) (r|g|b)/, line)
      |> Enum.reduce(%{"r" => 0, "g" => 0, "b" => 0}, fn [_, n, color], acc ->
        acc
        |> Map.put(color, max(String.to_integer(n), acc[color]))
      end)
      |> Map.values()
      |> Enum.product()
    end)
    |> Enum.sum()
  end


end
