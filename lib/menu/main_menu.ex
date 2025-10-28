defmodule Menu.MainMenu do
  @moduledoc """
  The MainMenu module provides the entry point for the text adventure game.
  It displays the main menu, handles user input, and initializes the game state.
  """

  @doc """
  Displays the main menu options.

  ## Examples

      iex> Menu.MainMenu.display_menu()
      :ok

  """
  def display_menu do
    case GenServer.whereis(State.GameState) do
      nil -> State.GameState.start_link()
      _pid -> :ok
    end

    IO.puts("Hello and welcome to the Elixir Text Adventure CLI game!\n")

    start_or_exit()
  end

  def start_or_exit do
    start_game = IO.gets("Would you like to start the game?\n1 = Yes\n2 = No\n") |> String.trim()

    case Integer.parse(start_game) do
      {1, ""} ->
        Menu.MenuHeader.display_header()
        choices = Choices.MainMenu.MainMenuChoices.choices()
        Logic.GetChoice.get_choice(choices)

      {2, ""} ->
        IO.puts("Exiting game. Goodbye!\n")
        System.stop(0)

      _ ->
        IO.puts("Invalid choice. Please enter 1 for Yes or 2 for No.\n")
        start_or_exit()
    end
  end
end
