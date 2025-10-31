defmodule Scenes.AwakeningScene do
  @moduledoc """
  Documentation for `AwakeningScene`.
  """

  @doc """
  Presents the awakening scene to the player.

  ## Examples

      iex> AwakeningScene.start()
      "You awaken in a dark room..."

  """
  def start do
    IO.puts("You awaken in a dark room, the air thick with mystery.")
    IO.puts("As your eyes adjust, you notice a faint light coming from a doorway.")
    IO.puts("What will you do next?")
    # Further scene logic can be added here
  end
end
