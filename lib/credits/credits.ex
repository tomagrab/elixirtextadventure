defmodule Credits.Credits do
  @moduledoc """
  This module handles the display of the game's credits.

  It provides functionality to present the credits information to the player,
  acknowledging the contributions of developers, designers, and other team members involved in the creation of the game.
  """

  @doc """
  Presents the credits for the game.

  ## Examples

      iex> Credits.Credits.display_credits()
      "Game developed by: Tommy Grabowski"

  """
  def display_credits do
    credits_text = """

    ================================
              CREDITS
    ================================

    Game developed by: Tommy Grabowski

    Thank you for playing!

    ================================

    """

    IO.puts(credits_text)

    choices = Choices.MainMenu.MainMenuChoices.choices()
    Logic.GetChoice.get_choice(choices)
  end
end
