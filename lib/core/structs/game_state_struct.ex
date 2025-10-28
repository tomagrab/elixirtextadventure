defmodule Structs.GameStateStruct do
  @moduledoc """
  Documentation for `GameState`.
  """

  @doc """
  Represents the overall state of the game including player stats, inventory, and current scene.
  """

  defstruct player: %Structs.Character{},
            current_scene: %Structs.Scene{},
            scenes_visited: [%Structs.Scene{}],
            status: %Structs.GameStateStatus{}
end
