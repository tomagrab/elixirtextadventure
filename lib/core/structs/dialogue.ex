defmodule Structs.Dialogue do
  @moduledoc """
  Documentation for `Dialogue`.
  """

  @doc """
  Represents a dialogue in the game with its attributes.
  """
  defstruct id: 1,
            speaker: "NPC",
            line: "Hello, adventurer!",
            options: %{}
end
