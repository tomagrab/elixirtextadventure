defmodule Structs.Inventory do
  @moduledoc """
  Documentation for `Inventory`.
  """

  @doc """
  Represents a player's inventory containing multiple items.
  """

  defstruct items: [%Structs.InventoryItem{}],
            max_capacity: 20,
            current_weight: 0.0,
            max_weight: 100.0
end
