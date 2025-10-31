defmodule Structs.Scene do
  @moduledoc """
  Represents a scene in the game with its attributes and metadata.

  Scenes define:
  - Unique identifiers
  - Display information (name, description)
  - Available choices/actions
  - Optional callbacks for scene initialization
  """

  defstruct id: nil,
            name: "SCENE",
            description: "A mysterious place.",
            choices: [],
            on_enter: nil,
            on_exit: nil

  @type t :: %__MODULE__{
          id: atom(),
          name: String.t(),
          description: String.t(),
          choices: list(Structs.Choice.t()),
          on_enter: function() | nil,
          on_exit: function() | nil
        }

  @doc """
  Creates a new scene with the given attributes.

  ## Examples

      iex> Structs.Scene.new(:awakening, "The Awakening", "You wake up in a crater.")
      %Structs.Scene{id: :awakening, name: "The Awakening", description: "You wake up in a crater."}
  """
  def new(id, name, description, choices \\ [], opts \\ []) do
    %__MODULE__{
      id: id,
      name: name,
      description: description,
      choices: choices,
      on_enter: Keyword.get(opts, :on_enter, nil),
      on_exit: Keyword.get(opts, :on_exit, nil)
    }
  end

  @doc """
  Displays the scene to the player.
  """
  def display(%__MODULE__{name: name, description: description}) do
    IO.puts("\n" <> String.duplicate("=", 50))
    IO.puts("=== #{name} ===")
    IO.puts(String.duplicate("=", 50))
    IO.puts("\n#{description}\n")
  end

  @doc """
  Presents the scene's choices to the player and handles input.
  """
  def present_choices(%__MODULE__{choices: choices}) when length(choices) > 0 do
    Logic.GetChoice.get_choice(choices)
  end

  def present_choices(%__MODULE__{choices: []}) do
    IO.puts("There are no actions in this scene")
    {:ok, nil}
  end

  @doc """
  Executes the on_enter callback if defined.
  """
  def on_enter(%__MODULE__{on_enter: callback}) when is_function(callback) do
    callback.()
  end

  def on_enter(_scene), do: :ok

  @doc """
  Executes the on_exit callback if defined.
  """
  def on_exit(%__MODULE__{on_exit: callback}) when is_function(callback) do
    callback.()
  end

  def on_exit(_scene), do: :ok
end
