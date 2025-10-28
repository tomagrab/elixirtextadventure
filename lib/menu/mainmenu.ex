defmodule MainMenu do
  @moduledoc """
  Documentation for `MainMenu`.
  """

  @doc """
  Displays the main menu options.

  ## Examples

      iex> MainMenu.display_menu()
      "1. Start Game\n2. Load Game\n3. Options\n4. Exit"

  """
  def display_menu do
    case GenServer.whereis(GameState) do
      nil -> GameState.start_link()
      _pid -> :ok
    end

    IO.puts(Intro.present_intro_text())

    choices = [
      %Choice{
        numeric_value: 1,
        display_text: "Start Game",
        action: fn ->
          GameState.set_status(:in_game)
          Game.start()
        end
      },
      %Choice{
        numeric_value: 2,
        display_text: "Load Game",
        action: fn -> IO.puts("Loading game...") end
      },
      %Choice{
        numeric_value: 3,
        display_text: "Options",
        action: fn -> IO.puts("Opening options...") end
      },
      %Choice{
        numeric_value: 4,
        display_text: "Exit",
        action: fn ->
          IO.puts("Exiting game. Goodbye!")
          System.stop(0)
        end
      }
    ]

    choice = IO.gets("Please enter a choice (1-4):\n") |> String.trim()

    GetChoice.get_choice(choices, choice, length(choices))
  end
end
