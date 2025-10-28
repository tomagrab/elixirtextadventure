defmodule Structs.GameStateStatus do
  @moduledoc """
  Documentation for `GameStateStatus`.
  """

  @doc """
  Represents the status of the game including whether it's paused, over, or in a special mode.
  """

  defstruct status: [:main_menu, :in_game, :paused, :game_over]
end
