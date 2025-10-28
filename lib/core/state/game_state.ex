defmodule State.GameState do
  @moduledoc """
  GenServer that manages the global game state including player character,
  current scene, and game status.
  """

  use GenServer
  # Client API

  @doc """
  Starts the GameState GenServer and links it to the current process.
  """
  def start_link(options \\ []) do
    GenServer.start_link(__MODULE__, :ok, options ++ [name: __MODULE__])
  end

  @doc """
  Initializes a new game with the given player name.
  """
  def new_game(player_name) do
    GenServer.call(__MODULE__, {:new_game, player_name})
  end

  @doc """
  Gets the current game state.
  """
  def get_state do
    GenServer.call(__MODULE__, :get_state)
  end

  @doc """
  Updates the current scene.
  """
  def set_scene(scene) do
    GenServer.call(__MODULE__, {:set_scene, scene})
  end

  @doc """
  Updates the game status.
  """
  def set_status(status) do
    GenServer.call(__MODULE__, {:set_status, status})
  end

  @doc """
  Get the current player character.
  """
  def get_player do
    GenServer.call(__MODULE__, :get_player)
  end

  @doc """
  Updates the player character.
  """
  def update_player(player) do
    GenServer.call(__MODULE__, {:update_player, player})
  end

  @doc """
  Modifies the player character using a provided function.
  """
  def modify_player(func) when is_function(func, 1) do
    GenServer.call(__MODULE__, {:modify_player, func})
  end

  @doc """
  Add an item to the player's inventory.
  """
  def add_item(item) do
    GenServer.call(__MODULE__, {:add_item, item})
  end

  @doc """
  Remove an item from the player's inventory.
  """
  def remove_item(item) do
    GenServer.call(__MODULE__, {:remove_item, item})
  end

  @doc """
  Gets the player's inventory.
  """
  def get_inventory do
    GenServer.call(__MODULE__, :get_inventory)
  end

  @doc """
  Resets the game state to initial values.
  """
  def reset do
    GenServer.cast(__MODULE__, :reset)
  end

  @doc """
  Saves the current game state.
  """
  def save_game do
    GenServer.call(__MODULE__, :save_game)
  end

  # Server Callbacks

  @impl true
  def init(:ok) do
    initial_state = %Structs.GameStateStruct{
      player: nil,
      current_scene: :main_menu,
      status: :main_menu,
      scenes_visited: []
    }

    {:ok, initial_state}
  end

  @impl true
  def handle_call({:new_game, player_name}, _from, _state) do
    new_player = %Structs.Character{
      name: player_name,
      health: 100,
      max_health: 100,
      strength: 15,
      max_strength: 15,
      defense: 10,
      max_defense: 10,
      gold: 0,
      max_gold: 1000
    }

    new_state = %{
      player: new_player,
      current_scene: :game_start,
      status: :in_game,
      scenes_visited: [:game_start]
    }

    {:reply, {:ok, new_player}, new_state}
  end

  @impl true
  def handle_call(:get_state, _from, state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call({:set_scene, scene}, _from, state) do
    new_state = %{
      state
      | current_scene: scene,
        scenes_visited: [scene | state.scenes_visited]
    }

    {:reply, :ok, new_state}
  end

  @impl true
  def handle_call({:set_status, status}, _from, state) do
    new_state = %{state | status: status}
    {:reply, :ok, new_state}
  end

  @impl true
  def handle_call(:get_player, _from, state) do
    {:reply, state.player, state}
  end

  @impl true
  def handle_call({:update_player, player}, _from, state) do
    new_state = %{state | player: player}
    {:reply, :ok, new_state}
  end

  @impl true
  def handle_call({:modify_player, func}, _from, state) do
    updated_player = func.(state.player)
    new_state = %{state | player: updated_player}
    {:reply, {:ok, updated_player}, new_state}
  end

  @impl true
  def handle_call({:add_item, item}, _from, state) do
    player = state.player
    inventory = player.inventory

    # Add items to inventory
    updated_items = [item | inventory.items]
    new_weight = inventory.current_weight + item.weight

    # Check capacity constraints
    cond do
      length(updated_items) > inventory.max_capacity ->
        {:reply, {:error, :max_capacity_reached}, state}

      new_weight > inventory.max_weight ->
        {:reply, {:error, :max_weight_exceeded}, state}

      true ->
        updated_inventory = %{inventory | items: updated_items, current_weight: new_weight}
        updated_player = %{player | inventory: updated_inventory}
        new_state = %{state | player: updated_player}
        {:reply, {:ok, item}, new_state}
    end
  end

  @impl true
  def handle_call({:remove_item, item_name}, _from, state) do
    player = state.player
    inventory = player.inventory

    case Enum.find(inventory.items, fn item -> item.name === item_name end) do
      nil ->
        {:reply, {:error, :item_not_found}, state}

      found_item ->
        updated_items = List.delete(inventory.items, found_item)
        new_weight = inventory.current_weight - found_item.weight

        updated_inventory = %{inventory | items: updated_items, current_weight: new_weight}
        updated_player = %{player | inventory: updated_inventory}
        new_state = %{state | player: updated_player}
        {:reply, {:ok, found_item}, new_state}
    end
  end

  @impl true
  def handle_call(:get_inventory, _from, state) do
    inventory = state.player.inventory
    {:reply, inventory, state}
  end

  @impl true
  def handle_call(:save_game, _from, state) do
    # TODO: Implement actual saving logic (e.g., to a file or database)
    {:reply, {:ok, state}, state}
  end

  @impl true
  def handle_cast(:reset, _state) do
    initial_state = %Structs.GameStateStruct{
      player: nil,
      current_scene: :main_menu,
      status: :main_menu,
      scenes_visited: []
    }

    {:noreply, initial_state}
  end
end
