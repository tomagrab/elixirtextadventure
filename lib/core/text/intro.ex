defmodule Intro do
  @moduledoc """
  Documentation for `Intro`.
  """

  @doc """
  Presents the introductory text for the game.

  ## Examples

      iex> Intro.present_intro_text()
      "Welcome to the Elixir Text Adventure!\n\nWhat would you like to do?\n\n1. Start Game\n2. See Credits\n3. Help\n4. Exit"

  """
  def present_intro_text do
    intro_text = """
    Welcome to the Elixir Text Adventure!

    What would you like to do?

    1. Start Game
    2. See Credits
    3. Help
    4. Exit\n
    """

    intro_text
  end
end
