defmodule Logic.GetChoice do
  @moduledoc """
  Documentation for `GetChoice`.
  """

  @doc """
  Gets and validates the user's choice.

  ## Examples

      iex> choices = [
      ...>   %Choice{numeric_value: 1, display_text: "Start Game", action: fn -> :start end},
      ...>   %Choice{numeric_value: 2, display_text: "Load Game", action: fn -> :load end}
      ...> ]
      iex> GetChoice.get_choice(choices, "1")
      :start

      iex> GetChoice.get_choice(choices, "3")
      "Invalid choice. Please enter a number between 1 and 2.\n"

  """
  def get_choice(choices) do
    # Display the choices to the user
    Enum.each(choices, fn %Structs.Choice{numeric_value: num, display_text: text} ->
      IO.puts("#{num}. #{text}")
    end)

    choice_limit = length(choices)

    choice = IO.gets("\nPlease enter a choice (1-#{choice_limit}):\n") |> String.trim()

    # Ensure the input is a number between 1 and 4
    case Integer.parse(choice) do
      {num, ""} when num >= 1 and num <= choice_limit ->
        selected_choice = Enum.find(choices, fn c -> c.numeric_value == num end)

        case selected_choice do
          %Structs.Choice{action: action} when is_function(action) ->
            action.()
            {:ok, num}

          %Structs.Choice{action: nil} ->
            {:ok, num}

          nil ->
            "Invalid choice. Please enter a number between 1 and #{choice_limit}.\n"
            retry_choice(choices)
        end

      _ ->
        "Invalid choice. Please enter a number between 1 and #{choice_limit}.\n"
        retry_choice(choices)
    end
  end

  defp retry_choice(choices) do
    get_choice(choices)
  end
end
