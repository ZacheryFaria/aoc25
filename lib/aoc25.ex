defmodule Aoc25 do
  @moduledoc """
  Documentation for `Aoc25`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Aoc25.hello()
      :world

  """
  def hello do
    :world
  end

  def data(file) do
    {:ok, data} = File.read(file)
    data
  end

  @doc """

  ## Examples

      iex> Aoc25.parse_row("L52")
      [:left 52]

  """

  def parse_row(val) do
    {key, value} = String.split_at(val, 1)

    direction =
      if key == "L" do
        :left
      else
        :right
      end

    {num, ""} = Integer.parse(value)

    {direction, num}
  end

  def load_day_1() do
    str_data = data("./inputs/day1.txt")

    str_data |> String.trim() |> String.split("\n") |> Enum.map(&parse_row/1)
  end

  def normalize_number(num) do
    # takes a result of applying a spin, if this numbe is greater than 99, we subtract 99 to truncate it
    # if smaller than 0, then we ADD 99 to put it back where it belongs
    # we do this recursively, to account for a case where the number might be something like 205

    cond do
      num > 99 ->
        normalize_number(num - 100)

      num < 0 ->
        normalize_number(num + 100)

      true ->
        num
    end
  end

  def apply_row(acc, row) do
    normalize_number(
      case row do
        {:left, value} -> acc - value
        {:right, value} -> acc + value
      end
    )
  end

  def solve_day_1() do
    day1_data = load_day_1()

    start_value = 50

    accumulated =
      Enum.reduce(day1_data, [start_value], fn value, acc ->
        [apply_row(List.first(acc), value) | acc]
      end)

    IO.inspect(Enum.reverse(accumulated))

    # sum all the zeros
    Enum.reduce(accumulated, 0, fn v, count ->
      if v == 0 do
        count + 1
      else
        count
      end
    end)

    # we will map over the input data, and return an array that accumulates the values over the day
  end

  def main(args) do
    IO.puts(args)
  end
end
