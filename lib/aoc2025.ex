defmodule Aoc2025 do
  @moduledoc """
  Common functions for Advent of Code 2025.
  """

  def read_lines(file_path) do
    File.read!(file_path)
    |> String.replace("\r\n", "\n")
    |> String.split("\n", trim: true)
  end
end
