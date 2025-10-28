defmodule Structs.Choice do
  @moduledoc """
  Documentation for `Choice`.
  """

  @doc """
  Represents a choice in the game with its attributes.
  """
  defstruct numeric_value: 1,
            display_text: "Choice 1",
            action: nil

  @doc """
  Creates a new Choice struct.
  """
  def new(numeric_value, display_text, action) do
    %Structs.Choice{
      numeric_value: numeric_value,
      display_text: display_text,
      action: action
    }
  end
end
