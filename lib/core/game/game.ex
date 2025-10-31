defmodule Game do
  @moduledoc """
  Documentation for `Game`.
  """

  @doc """
  Starts the game by displaying the main menu.
  """
  def start do
    IO.puts(
      "Hey! You! You're finally awake.\n\nYou've been out cold for days. We found you unconscious in the bottom of a crater, breathing very weakly.\n"
    )

    default_name = "Crater Maker"
    player_name = IO.gets("Tell me, #{default_name}, what is your name?\n") |> String.trim()

    # Initialize the game state with the player
    {:ok, player} = State.GameState.new_game(player_name)

    IO.puts("Welcome, #{player.name}!")

    State.GameState.set_status(:in_game)
    State.GameState.set_scene(:awakening)

    game_loop()
  end

  def game_loop do
    state = State.GameState.get_state()

    case state.status do
      :in_game ->
        process_current_scene(state.current_scene)
        game_loop()

      :game_over ->
        IO.puts("Game Over! Thanks for playing.")
        :ok

      :main_menu ->
        Menu.MainMenu.display_menu()

      _ ->
        IO.puts("Unknown game state.")
        :ok
    end
  end

  defp process_current_scene(scene) do
    # TODO: Implement scene processing logic
    IO.puts("Processing scene: #{scene}")
  end
end
