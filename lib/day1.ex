defmodule Day1 do
  def part1_answer(file_path) do
    Aoc2025.read_lines(file_path)
    |> Day1.Part1.count_zeros()
  end

  def part2_answer(file_path) do
    Aoc2025.read_lines(file_path)
    |> Day1.Part2.count_zeros()
  end
end

defmodule Day1.Part1 do
  def count_zeros(rotations) do
    {_final_position, zero_count} =
      Enum.reduce(rotations, {50, 0}, fn rotation, {position, count} ->
        new_position = rotate(position, rotation)
        new_count = if new_position == 0, do: count + 1, else: count
        {new_position, new_count}
      end)

    zero_count
  end

  defp rotate(position, rotation) do
    {direction, distance} = String.split_at(rotation, 1)

    Integer.mod(
      case(direction) do
        "R" -> position + String.to_integer(distance)
        "L" -> position - String.to_integer(distance)
      end,
      100
    )
  end
end

defmodule Day1.Part2 do
  def count_zeros(rotations) do
    {_final_position, zero_count} =
      Enum.reduce(rotations, {50, 0}, fn rotation, {position, count} ->
        {new_position, zero_hits} = rotate(position, rotation)
        {new_position, zero_hits + count}
      end)

    zero_count
  end

  defp rotate(position, rotation) do
    {direction, distance} = String.split_at(rotation, 1)

    case(direction) do
      "R" ->
        rotate_right(position, String.to_integer(distance), 0)

      "L" ->
        rotate_left(position, String.to_integer(distance), 0)
    end
  end

  defp rotate_right(position, remainder, acc) do
    case remainder do
      0 ->
        {position, acc}

      rem ->
        new_position = Integer.mod(position + 1, 100)

        if new_position == 0,
          do: rotate_right(new_position, rem - 1, acc + 1),
          else: rotate_right(new_position, rem - 1, acc)
    end
  end

  defp rotate_left(position, remainder, acc) do
    case remainder do
      0 ->
        {position, acc}

      rem ->
        new_position = Integer.mod(position - 1, 100)

        if new_position == 0,
          do: rotate_left(new_position, rem - 1, acc + 1),
          else: rotate_left(new_position, rem - 1, acc)
    end
  end
end
