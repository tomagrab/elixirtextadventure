defmodule GetChoice do
  @moduledoc """
  Documentation for `GetChoice`.
  """

  @doc """
  Gets and validates the user's choice.

  ## Examples

      iex> GetChoice.get_choice("1")
      {:ok, 1}

      iex> GetChoice.get_choice("5")
      "Invalid choice. Please enter a number between 1 and 4."

  """
  def get_choice(choices, choice, choice_limit) do
    # Display the choices to the user
    Enum.each(choices, fn %Choice{numeric_value: num, display_text: text} ->
      IO.puts("#{num}. #{text}")
    end)

    # Ensure the input is a number between 1 and 4
    case Integer.parse(choice) do
      {num, ""} when num in 1..choice_limit//4 ->
        selected_choice = Enum.find(choices, fn c -> c.numeric_value == num end)

        case selected_choice do
          %Choice{action: action} when is_function(action) ->
            action.()
            {:ok, num}

          %Choice{action: nil} ->
            {:ok, num}

          nil ->
            "Invalid choice. Please enter a number between 1 and #{choice_limit}.\n"
            retry_choice(choices, choice_limit)
        end

      _ ->
        "Invalid choice. Please enter a number between 1 and #{choice_limit}.\n"
        retry_choice(choices, choice_limit)
    end
  end

  defp retry_choice(choices, choice_limit) do
    new_choice = IO.gets("Please enter a valid choice:\n") |> String.trim()
    get_choice(choices, new_choice, choice_limit)
  end
end
