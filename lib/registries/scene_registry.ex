defmodule Registries.SceneRegistry do
  @moduledoc """
  Central registry for all game scenes.
  Maps scene atoms to their corresponding modules.
  """

  @scenes %{
    awakening: Scenes.AwakeningScene
  }

  @doc """
  Executes a scene by its atom identifier.
  Returns :ok on success, {:error, reason} on failure.
  """
  def execute_scene(scene_id) do
    case Map.get(@scenes, scene_id) do
      nil ->
        {:error, :scene_not_found}

      scene_module ->
        scene_module.start()
        :ok
    end
  end

  @doc """
  Checks if a scene exists in the registry.
  """
  def scene_exists?(scene_id) do
    Map.has_key?(@scenes, scene_id)
  end

  @doc """
  Gets all registered scene IDs.
  """
  def list_scenes do
    Map.keys(@scenes)
  end
end
