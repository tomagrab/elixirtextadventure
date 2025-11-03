defmodule Scenes.AwakeningScene do
  @moduledoc """
  The awakening scene where the player first wakes up in the crater.
  This is typically the first scene after character creation.
  """

  @doc """
  Starts the awakening scene.
  """
  def start do
    scene = build_scene()

    # Execute on_enter callback
    Structs.Scene.on_enter(scene)

    # Display the scene
    Structs.Scene.display(scene)

    # Present choices and get player input
    Structs.Scene.present_choices(scene)

    # Execute on_exit callback
    Structs.Scene.on_exit(scene)
  end
end
