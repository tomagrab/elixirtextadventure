defmodule Structs.InventoryItem do
  @moduledoc """
  Documentation for `InventoryItem`.
  """

  @doc """
  Represents an item in the inventory with its attributes.
  """

  defstruct name: "ITEM",
            description: "A useful item.",
            quantity: 1,
            weight: 1.0,
            value: 10
end
