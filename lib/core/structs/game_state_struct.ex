defmodule GameStateStruct do
  @moduledoc """
  Documentation for `GameState`.
  """

  @doc """
  Represents the overall state of the game including player stats, inventory, and current scene.
  """

  defstruct player: %Character{},
            current_scene: %Scene{},
            scenes_visited: [%Scene{}],
            status: %GameStateStatus{}
end
