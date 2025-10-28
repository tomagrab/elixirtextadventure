defmodule Menu.MenuHeader do
  @moduledoc """
  The MenuHeader module provides functionality to display the header for various menus in the text adventure game
  """

  @doc """
  Displays a formatted menu header.
  """
  def display_header() do
    IO.puts("\n" <> String.duplicate("=", 50))
    IO.puts(String.pad_leading("Elixir Text Adventure", 32))
    IO.puts(String.duplicate("=", 50) <> "\n")
  end
end
