defmodule Structs.Character do
  @moduledoc """
  Documentation for `Character`.
  """

  @doc """
  Represents a character in the game with basic attributes.
  """

  defstruct name: "ACTOR",
            health: 100,
            max_health: 100,
            strength: 10,
            max_strength: 10,
            defense: 5,
            max_defense: 5,
            gold: 0,
            max_gold: 1000,
            inventory: %Structs.Inventory{}
end
