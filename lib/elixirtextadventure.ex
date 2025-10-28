defmodule Elixirtextadventure do
  @moduledoc """
  The main module for the Elixir Text Adventure game.
  """

  use Application

  @impl true
  def start(_start_type, _start_args) do
    children = [
      {GameState, []},
      {Task, fn -> main() end}
    ]

    options = [strategy: :one_for_one, name: Elixirtextadventure.Supervisor]
    Supervisor.start_link(children, options)
  end

  def main(_args \\ []) do
    MainMenu.display_menu()
  end
end
